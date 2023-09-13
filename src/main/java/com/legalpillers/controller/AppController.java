package com.legalpillers.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.legalpillers.model.Services;
import com.legalpillers.repository.ServicesRepository;

@Controller
public class AppController {
	
	@Autowired
	private ServicesRepository serviceRepository; 

	/*@GetMapping("/test")
	public ResponseEntity<String> test(Model model) {
		// model.addAttribute("books", bookService.getBooks());
		return ResponseEntity.ok("index");
	}*/

	@GetMapping("/")
	public String viewIndex(Model model) {
		model.addAttribute("services", serviceRepository.findAll());
		return "index2";
	}

	@GetMapping("/serviceOptionContentEdit")
	public String serviceOptionContentEdit(Model model) {
		// model.addAttribute("books", bookService.getBooks());
		return "disable_edit";
	}

	@GetMapping("/serviceOptionContentEditNew")
	public String serviceOptionContentEditNew(Model model) {
		return "admin/iframeContent";
	}

	@GetMapping("/ckeditor")
	public String ckeditor() {
		return "admin/iframeContent2";
	}

	@GetMapping("/about-us")
	public String viewAboutUs(Model m) {
		Services service = new Services();
		service.setName("About Us");
		service.setDescription("About Us");
		m.addAttribute("service", service);
		return "aboutus";
	}
	
	@GetMapping("/terms-and-conditions")
	public String viewTermsAndCondtions() {
		return "terms-and-condition";
	}
	@GetMapping("/contact-us")
	public String viewContactUs(Model m) {
		Services service = new Services();
		service.setName("Contact Us");
		service.setDescription("Contact Us");
		m.addAttribute("service", service);
		return "contactus";
	}
	
	/*@Autowired
    private ResourceLoader resourceLoader;
	
	@RequestMapping("/robots.txt")
    @ResponseBody
    public String robots() throws IOException {
		return IOUtils.toString(resourceLoader.getResource("/WEB-INF/robots.txt").getInputStream());
    }
	
	@RequestMapping("/sitemap.xml")
    @ResponseBody
    public String sitemape() throws IOException {
		return IOUtils.toString(resourceLoader.getResource("/WEB-INF/sitemap.xml").getInputStream());
    }*/
}

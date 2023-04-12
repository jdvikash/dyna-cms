package com.legalpillers.controller;

import java.io.IOException;

import org.apache.commons.io.IOUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.io.ResourceLoader;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import com.legalpillers.repository.ServicesRepository;
import com.legalpillers.services.ServicesService;

@Controller
public class AppController {
	
	@Autowired
	private ServicesRepository serviceRepository; 

	@GetMapping("/test")
	public ResponseEntity<String> test(Model model) {
		// model.addAttribute("books", bookService.getBooks());
		return ResponseEntity.ok("index");
	}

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
	public String viewAboutUs() {
		return "aboutus";
	}
	
	@GetMapping("/terms-and-conditions")
	public String viewTermsAndCondtions() {
		return "terms-and-condition";
	}
	@GetMapping("/contact-us")
	public String viewContactUs() {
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

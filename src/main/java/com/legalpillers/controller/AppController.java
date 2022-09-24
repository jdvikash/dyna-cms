package com.legalpillers.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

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

	@GetMapping("/aboutus")
	public String viewAboutUs(Model model) {
		// model.addAttribute("books", bookService.getBooks());
		return "aboutus";
	}

	@GetMapping("/contactus")
	public String viewContactUs(Model model) {
		// model.addAttribute("books", bookService.getBooks());
		return "contactus";
	}
}

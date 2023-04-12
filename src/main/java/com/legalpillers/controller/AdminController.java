package com.legalpillers.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.legalpillers.model.Admin;
import com.legalpillers.model.ServiceOptions;
import com.legalpillers.model.Services;
import com.legalpillers.services.AdminService;
import com.legalpillers.services.ServiceOptionsService;
import com.legalpillers.services.ServicesService;

@Controller
@RequestMapping("/admin")
public class AdminController {

	@Autowired
	private ServicesService servicesService;

	@Autowired
	private ServiceOptionsService serviceOptionsService;

	@Autowired
	private AdminService adminService;

	@GetMapping("/")
	public String viewIndex(HttpServletRequest request, Model model) {
		return "admin/login";
	}

	@GetMapping("/services")
	public String viewServices(Model model) {
		// model.addAttribute("books", bookService.getBooks());
		return "admin/services";
	}

	@GetMapping(value = "/{name}")
	public String getById(@PathVariable(value = "name") String name, Model m) {

		try {
			Services service = servicesService.findByName(name.toLowerCase());
			if (service != null) {
				List<ServiceOptions> serviceOptions = serviceOptionsService.findByServiceName(name.toLowerCase());
				if (serviceOptions != null) {
					m.addAttribute("serviceOptions", serviceOptions);
				}
			}
			m.addAttribute("service", service);
		} catch (Exception e) {
			e.printStackTrace();
		}

		return "service";
	}

	@PostMapping(value = "/login")
	public String login(HttpServletRequest request, HttpServletResponse response, Model m) {

		String message = "";
		try {

			String userName = request.getParameter("username");
			String password = request.getParameter("password");
			Admin user = adminService.loginAdmin(userName, password);

			if (user != null) {
				System.out.println(user.getUsername()+" Authenticated successfully");
				request.setAttribute("username", user.getUsername());
				request.setAttribute("role_type", user.getAdminType());
				return "admin/login";
			} else {
				System.out.print(userName+" Authentication failed");
				request.setAttribute("username", "");
				request.setAttribute("role_type", -1);
				message = "Invalid Username or Password Provided.";
			}	
		} catch (Exception e) {
			e.printStackTrace();
			message = e.getMessage();
		}

		m.addAttribute("error", message);
		return "admin/login";
	}

	@RequestMapping(value = "/logout")
	public String logoutUser(HttpServletRequest request, HttpServletResponse response,
			RedirectAttributes redirectAttributes) {

		request.getSession().invalidate();
		redirectAttributes.addFlashAttribute("message", "");
		redirectAttributes.addFlashAttribute("error", "");

		return "admin/login";
	}
	
	@GetMapping("/serviceRequests")
	public String viewServiceRequests(Model model) {
		return "admin/serviceRequests";
	}
	
	@GetMapping("/homePageQueries")
	public String homePageMessages() {
		return "admin/homePageMessages";
	}
	
	@GetMapping("/contactUsQueries")
	public String contactUsMessages() {
		return "admin/contactUsMessages";
	}

}
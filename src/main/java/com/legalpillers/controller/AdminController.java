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
		try {
			if ("GET".equalsIgnoreCase(request.getMethod())) {
				if (!hasLoggedIn(request)) {
					return "admin/login";
				} else {
					return "redirect:/admin/services";
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
			model.addAttribute("message", e.getMessage());
		}
		return "admin/login";
	}

	@GetMapping("/services")
	public String viewServices(HttpServletRequest request,Model model) {
		// model.addAttribute("books", bookService.getBooks());
		if(!hasLoggedIn(request)) {
			return "redirect:/admin/";
		}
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

//		if (!configurationService.licenseActivated()) {
//			return "index";
//		}

			if ("GET".equalsIgnoreCase(request.getMethod())) {
				if (!hasLoggedIn(request))
					return "admin/login";
				else {
					return "redirect:/admin/services";
				}
			}

			String userName = request.getParameter("username");
			String password = request.getParameter("password");
//			password = DigestUtils.md5Hex(password);

			Admin user = adminService.loginAdmin(userName, password);

			if (user != null) {
//			request.getSession().setAttribute("admin", user.getId() == 1 ? "admin" : "");
				request.getSession().setAttribute("USERNAME", user.getUsername());
				System.out.println("USERNAME: "+user.getUsername()+" getAdminType:"+user.getAdminType());
				if(user.getAdminType()==0)
					request.getSession().setAttribute("OWNER", "YES");
				else
					request.getSession().setAttribute("OWNER", "NO");
				// request.getSession().setAttribute("USERID", user.getId());

//			if (user.getModules() != null) {
//				String[] modules = new String[user.getModules().size()];
//
//				int index = 0;
//				for (Modules module : user.getModules()) {
//					modules[index] = String.valueOf(module.getId());
//					index++;
//				}
//
//				request.getSession().setAttribute("modules", modules);
//			}

//			if (user.getModules() != null) {
//
//				List<String> modules = new ArrayList<String>(user.getModules().size());
//				for (Modules module : user.getModules()) {
//					modules.add(String.valueOf(module.getId()));
//				}
//				request.getSession().setAttribute("modules", modules);
//			}

				return "redirect:/admin/services";
			} else
				message = "Invalid Username or Password Provided.";

		} catch (Exception e) {
			e.printStackTrace();
			message = e.getMessage();
		}

		m.addAttribute("error", message);
		return "admin/login";
	}

	public static boolean hasLoggedIn(HttpServletRequest request) {
		System.out.println("session username is  "+request.getSession().getAttribute("USERNAME"));
		//if (request.getSession(false) != null && (request.getSession(false).getAttribute("USERID")) != null) {
		if (request.getSession() != null && (request.getSession().getAttribute("USERNAME")) != null) {
			return true;
		}
		return false;
	}

	@RequestMapping(value = "/logout")
	public String logoutUser(HttpServletRequest request, HttpServletResponse response,
			RedirectAttributes redirectAttributes) {

		request.getSession().invalidate();
		request.getSession().setAttribute("USERNAME", null);
		request.getSession().removeAttribute("USERNAME");
		redirectAttributes.addFlashAttribute("message", "");
		redirectAttributes.addFlashAttribute("error", "");

		return "admin/login";
	}
	
	@GetMapping("/serviceRequests")
	public String viewServiceRequests(HttpServletRequest request,Model model) {
		if(!hasLoggedIn(request)) {
			return "redirect:/admin/";
		}
		return "admin/serviceRequests";
	}
	
	@GetMapping("/homePageQueries")
	public String homePageMessages(HttpServletRequest request,Model model) {
		if(!hasLoggedIn(request)) {
			return "redirect:/admin/";
		}
		return "admin/homePageMessages";
	}
	
	@GetMapping("/contactUsQueries")
	public String contactUsMessages(HttpServletRequest request,Model model) {
		if(!hasLoggedIn(request)) {
			return "redirect:/admin/";
		}
		return "admin/contactUsMessages";
	}

}
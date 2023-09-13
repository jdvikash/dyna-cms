package com.legalpillers.controller;

import java.io.IOException;
import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.legalpillers.model.Admin;
import com.legalpillers.model.ServiceOptions;
import com.legalpillers.model.ServiceRequestData;
import com.legalpillers.model.ServiceRequests;
import com.legalpillers.model.Services;
import com.legalpillers.repository.ServiceRequestsRepository;
import com.legalpillers.repository.ServicesRepository;
import com.legalpillers.services.AdminService;
import com.legalpillers.services.ServiceOptionsService;
import com.legalpillers.services.ServiceRequestsService;
import com.legalpillers.services.ServicesService;

@Controller
@RequestMapping("/admin")
public class AdminController {
	
	final Logger logger = LoggerFactory.getLogger(AdminController.class);
	
	@Autowired
	private ServiceRequestsRepository serviceRequestsRepository;
	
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
	
	@GetMapping("/downloadExcel")
	public void downloadExcel(HttpServletResponse response) throws IOException {

        DateFormat dateFormat = new SimpleDateFormat("YYYY-MM-DD:HH:MM:SS");
        String fileType = "attachment; filename=all service_request " + dateFormat.format(new Date()) + ".xlsx";
        response.setHeader("Content-Disposition", fileType);
        response.setContentType(MediaType.APPLICATION_OCTET_STREAM.getType());

        logger.info("Request for all the service request records to download as excel ");
		List<ServiceRequests> records = serviceRequestsRepository.findAll();
		logger.info("record sharing records with size:"+records.size());
		
        ExcelGeneratorUtility.serviceRequestReport(response, records);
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
	
	@GetMapping("/document-media")
	public String documentAndMedia(Model m) {
		m.addAttribute("message", "");
		m.addAttribute("errorMessage", "");
		return "admin/document-media";
	}
	
	@GetMapping("/addservices")
	public String addNewServices(Model model) {
		return "admin/serviceAdd";
	}
	
	
	@GetMapping("/deleteServiceRequest/{entryId}")
	public String deleteServiceRequest(@PathVariable(value = "entryId") long entryId) {
		logger.info("Deleting record "+entryId);
		serviceRequestsRepository.deleteById(entryId);
		logger.info("Record ["+entryId+"] deleted successfully");
		return "admin/serviceRequests";
	}
	
	@Autowired
	private ServicesRepository serviceRepository;
	
	//TODO: NOT IN USE,NEED TO DELETE ENTRY FROM SERVICE OPTION FIRST
	@GetMapping("/deletePage/{entryId}")
	public String deletePage(@PathVariable(value = "entryId") long entryId) {
		logger.info("Deleting page record "+entryId);
		serviceRepository.deleteById(entryId);
		logger.info("Record page ["+entryId+"] deleted successfully");
		return "admin/services";
	}
	
}


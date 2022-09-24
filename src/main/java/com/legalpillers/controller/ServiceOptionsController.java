package com.legalpillers.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.legalpillers.model.ServiceOptions;
import com.legalpillers.pagination.Page;
import com.legalpillers.pagination.TableRequest;
import com.legalpillers.services.ServiceOptionsService;

@Controller
@RequestMapping("/serviceOptions")
public class ServiceOptionsController {

	@Autowired
	private ServiceOptionsService serviceOptionsService;

	@PostMapping(value = "/getAllOptionsByServicePagination")
	public ResponseEntity<Page<ServiceOptions>> getAllMessageBodys(@RequestBody TableRequest pagingRequest) {
		try {
			Page<ServiceOptions> resposne = serviceOptionsService.getAllOptionsByServicePagination(pagingRequest);
			return ResponseEntity.ok(resposne);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ResponseEntity.ok(null);
	}
	
	@GetMapping(value = "/add/{serviceId}")
	public String add(@PathVariable("serviceId") Long serviceId, Model m) {
		m.addAttribute("id", serviceId);
		return "admin/serviceOptionAdd";
	}

	@PostMapping("/save")
	public String save(ServiceOptions request, Model m, final RedirectAttributes redirectAttributes) {

		try {
			ServiceOptions option = serviceOptionsService.save(request);
			if (option != null) {
				redirectAttributes.addFlashAttribute("message", "Saved Successfully!");
				return "redirect:/services/edit/" + option.getService().getId();
			}

		} catch (Exception e) {
			e.printStackTrace();
			m.addAttribute("message", "Save Failed!");
		}

		return "admin/serviceOptions";
	}

	@GetMapping(value = "/edit/{id}")
	public String editById(@PathVariable(value = "id") Long id, Model m) {

		try {
			ServiceOptions service = serviceOptionsService.findById(id);
			if (service != null) {
				m.addAttribute("option", service);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}

		return "admin/serviceOptionsContent";
	}
	
	@PostMapping("/update")
	public String update(ServiceOptions request, Model m, final RedirectAttributes redirectAttributes) {

		try {
			ServiceOptions option = serviceOptionsService.update(request);
			if (option != null) {
				redirectAttributes.addFlashAttribute("message", "Updated Successfully!");
				return "redirect:/services/edit/" + option.getService().getId();
			}

		} catch (Exception e) {
			e.printStackTrace();
			m.addAttribute("message", "Update Failed!");
		}

		return "admin/serviceOptions";
	}
}
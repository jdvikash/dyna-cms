package com.legalpillers.controller;

import java.io.IOException;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;

import org.apache.commons.io.IOUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.io.ResourceLoader;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import com.legalpillers.model.ServiceOptions;
import com.legalpillers.model.Services;
import com.legalpillers.repository.ServicesRepository;
import com.legalpillers.services.ServiceOptionsService;
import com.legalpillers.services.ServicesService;

@Controller
public class DynamicPageContoller {
	final Logger logger = LoggerFactory.getLogger(DynamicPageContoller.class);

	@Autowired
	private ServicesService servicesService;

	@Autowired
	private ServicesRepository serviceRepository;

	@Autowired
	private ServiceOptionsService serviceOptionsService;

	@Autowired
	private ResourceLoader resourceLoader;
	
	@SuppressWarnings("deprecation")
	@RequestMapping(value="/robots.txt",produces="application/json;charset=UTF-8")
    @ResponseBody
    public String robots() throws IOException {
		return IOUtils.toString(resourceLoader.getResource("/WEB-INF/robots.txt").getInputStream());
    }
	
	@SuppressWarnings("deprecation")
	@RequestMapping(value="/sitemap.xml",produces="application/xml")
    @ResponseBody
    public String sitemape() throws IOException {
		return IOUtils.toString(resourceLoader.getResource("/WEB-INF/sitemap.xml").getInputStream());
    }
	
	@GetMapping(value = "/{category}")
	public String getServicesByCategory(@PathVariable(value = "category") String category, Model m,HttpServletRequest req) {
		
//		if(category.equalsIgnoreCase("sitemap.xml")) {
//			return "sitemap.xml";
//		}
		logger.info("getting list of services under category:"+category);
		String responsePage = "";
		try {
			List<Services> listOfServices = serviceRepository.findByBreadcrumb(category.replace("%20", " "));
			logger.info("list:"+listOfServices);
			if(listOfServices.size()==0) {
				logger.info("lets check if given url is a service page");
				Services service = servicesService.findByName(category);
				if(service != null) {
					logger.info("category is page");
					responsePage = "services/dynamic_service_template";
					m.addAttribute("service", service);
					String stLeftItems = service.getLeftItems();
					List<String> leftItems =  Arrays.asList(stLeftItems.split(";"));
					String stRightItems = service.getRight_items();
					List<String> rightItems =  Arrays.asList(stRightItems.split(";"));				
					m.addAttribute("leftItems", leftItems);
					m.addAttribute("rightItems", rightItems);
					List<ServiceOptions> serviceOptions = serviceOptionsService.findByServiceName(category.toLowerCase());
					if (serviceOptions != null) {
						m.addAttribute("serviceOptions", serviceOptions);
					}
					m.addAttribute("service", service);
					
					
				}else {
					responsePage = "services/error";
				}
			}else {
				responsePage = "services/all-services-by-category";
				m.addAttribute("listOfServices", listOfServices);
			}
		}catch(Exception e){
			responsePage = "services/error";
			e.printStackTrace();
		}
		List<String> listCategory = serviceRepository.findAllBreadcrumb();
		Collections.sort(listCategory);
		logger.info("listCategory:"+listCategory);
		m.addAttribute("listCategory", listCategory);
		
		Map<String,List> map = new HashMap<>();
		for (int i = 0; i < listCategory.size(); i++) {
			category = listCategory.get(i);
			List<Services> services = serviceRepository.findAllServiceName(category);
			logger.info("listServicesUnderCategory "+category+":"+services);
			map.put(category, services);
		}
		m.addAttribute("map", map);
		return responsePage;
	}

	@GetMapping(value = "/*/{service}")
	public String getServicePage(@PathVariable(value = "service") String name, Model m, HttpServletRequest req) {
		logger.info("rendering service name:"+name);
		String responsePage = "service/service";
		logger.info("name: "+name);
		
		try {
			Services service = servicesService.findByName(req.getRequestURI().replaceFirst("/", ""));
			logger.info("service :"+service);
			if(service != null && service.getTypeOfPage().equalsIgnoreCase("dynamic")) {
				logger.info("Page is dynamic");
				responsePage = "services/dynamic_service_template";
				m.addAttribute("service", service);
				String stLeftItems = service.getLeftItems();
				List<String> leftItems =  Arrays.asList(stLeftItems.split(";"));
				String stRightItems = service.getRight_items();
				List<String> rightItems =  Arrays.asList(stRightItems.split(";"));				
				m.addAttribute("leftItems", leftItems);
				m.addAttribute("rightItems", rightItems);
				List<ServiceOptions> serviceOptions = serviceOptionsService.findByServiceName(name.toLowerCase());
				if (serviceOptions != null) {
					m.addAttribute("serviceOptions", serviceOptions);
				}
				
			}else {
				responsePage = "services/error";
			}
			m.addAttribute("service", service);
		} catch (Exception e) {
			responsePage = "services/error";
			e.printStackTrace();
		}
		
		List<String> listCategory = serviceRepository.findAllBreadcrumb();
		Collections.sort(listCategory);
		logger.info("listCategory:"+listCategory);
		m.addAttribute("listCategory", listCategory);
		
		Map<String,List> map = new HashMap<>();
		for (int i = 0; i < listCategory.size(); i++) {
			String category = listCategory.get(i);
			List<Services> services = serviceRepository.findAllServiceName(category);
			logger.info("listServicesUnderCategory "+category+":"+services);
			map.put(category, services);
		}
		m.addAttribute("map", map);
		return responsePage;
	}
}

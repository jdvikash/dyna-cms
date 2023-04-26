package com.legalpillers.controller;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.util.LinkedMultiValueMap;
import org.springframework.util.MultiValueMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.client.RestTemplate;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.legalpillers.model.ContactUsPageQuery;
import com.legalpillers.model.HomePageQuery;
import com.legalpillers.model.ServiceOptions;
import com.legalpillers.model.ServiceRequests;
import com.legalpillers.model.Services;
import com.legalpillers.pagination.Page;
import com.legalpillers.pagination.TableRequest;
import com.legalpillers.services.ContactUsPageQueryService;
import com.legalpillers.services.HomePageQueryService;
import com.legalpillers.services.ServiceOptionsService;
import com.legalpillers.services.ServiceRequestsService;
import com.legalpillers.services.ServicesService;

@Controller
@RequestMapping("/services")
public class ServicesController {
	private final String CMS_SERVICE_URL = "https://www.legalpillers.in/new-lead.php";
	
	final Logger logger = LoggerFactory.getLogger(ServicesController.class);
	
	@Autowired
	HomePageQueryService homePageQueryService;
	
	@Autowired
	ContactUsPageQueryService contactUsPageQueryService;

	@Autowired
	private ServicesService servicesService;

	@Autowired
	private ServiceRequestsService serviceRequestsService;

	@Autowired
	private ServiceOptionsService serviceOptionsService;

	@GetMapping(value = "/{name}")
	public String getByServiceName(@PathVariable(value = "name") String name, Model m) {

		String responsePage = "service/service";
		logger.info("name: "+name);
		
		try {
			Services service = servicesService.findByName(name.toLowerCase());
			if (service != null) {
				List<ServiceOptions> serviceOptions = serviceOptionsService.findByServiceName(name.toLowerCase());
				if (serviceOptions != null) {
					m.addAttribute("serviceOptions", serviceOptions);
				}

				if (service.getName().equals("ca-online-services")) {
					responsePage = "services/ca_online_services";
				}
				if (service.getName().equals("online-company-registration")) {
					responsePage = "services/online-company-registration";
				}
				if (service.getName().equals("private-limited-company-registration")) {
					responsePage = "services/private-limited-company-registration";
				}
				if (service.getName().equals("section-8-company-registration")) {
					responsePage = "services/section-8-company-registration";
				}
				if (service.getName().equals("partnership-registration")) {
					responsePage = "services/partnership-registration";
				}
				if (service.getName().equals("one-person-company-registration")) {
					responsePage = "services/one-person-company-registration";
				}
				if (service.getName().equals("limited-liability-registration")) {
					responsePage = "services/limited-liability-registration";
				}
				if (service.getName().equals("trade-license")) {
					responsePage = "services/trade-license";
				}
				if (service.getName().equals("drug-licence")) {
					responsePage = "services/drug-licence";
				}
				if (service.getName().equals("trademark-registration")) {
					responsePage = "services/trademark-registration";
				}
				if (service.getName().equals("employees-provident-fund")) {
					responsePage = "services/employees-provident-fund";
				}
				if (service.getName().equals("fssai-license-registration")) {
					responsePage = "services/fssai-license-registration";
				}
				if (service.getName().equals("gst-registration")) {
					responsePage = "services/gst-registration";
				}
				if (service.getName().equals("gst-returns")) {
					responsePage = "services/gst-returns";
				}
				if (service.getName().equals("import-export-code")) {
					responsePage = "services/import-export-code";
				}
				if (service.getName().equals("msme-registration-online")) {
					responsePage = "services/msme-registration-online";
				}
				if (service.getName().equals("bookkeeping-and-accounting-services")) {
					responsePage = "services/bookkeeping-and-accounting-services";
				}
				if (service.getName().equals("professional-tax-registration")) {
					responsePage = "services/professional-tax-registration";
				}
				if (service.getName().equals("fcra-registration")) {
					responsePage = "services/fcra-registration";
				}
				if (service.getName().equals("niti-aayog-registration-ngo-darpan-registration")) {
					responsePage = "services/niti-aayog-registration-ngo-darpan-registration";
				}
				if (service.getName().equals("csr-1-registration")) {
					responsePage = "services/csr-1-registration";
				}
				if (service.getName().equals("roc-compliance-of-llp")) {
					responsePage = "services/roc-compliance-of-llp";
				}
				if (service.getName().equals("income-tax-return")) {
					responsePage = "services/income-tax-return";
				}
				if (service.getName().equals("nbfc-registration")) {
					responsePage = "services/nbfc-registration";
				}
				if (service.getName().equals("online-iso-certification")) {
					responsePage = "services/online-iso-certification";
				}
				if (service.getName().equals("80g-and-12a-registration")) {
					responsePage = "services/80g-and-12a-registration";
				}
				if (service.getName().equals("roc-compliances-of-pvt-ltd-opc")) {
					responsePage = "services/roc-compliances-of-pvt-ltd-opc";
				}
				if (service.getName().equals("xbrl-filing-online")) {
					responsePage = "services/xbrl-filing-online";
				}
				if (service.getName().equals("dir-3-kyc")) {
					responsePage = "services/dir-3-kyc";
				}
				if (service.getName().equals("audit-services")) {
					responsePage = "services/audit-services";
				}
				if (service.getName().equals("TDS-return-efiling-portal")) {
					responsePage = "services/tds-return-efiling-portal";
				}

				if (responsePage.equalsIgnoreCase("service/service")) {
					responsePage = "services/" + name;
				}
			}
			m.addAttribute("service", service);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return responsePage;
	}

	@PostMapping(value = "/getAllPagination")
	public ResponseEntity<Page<Services>> getAllMessageBodys(@RequestBody TableRequest pagingRequest) {
		try {
			Page<Services> resposne = servicesService.getAllServicesPagination(pagingRequest);
			return ResponseEntity.ok(resposne);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ResponseEntity.ok(null);
	}
	
	@PostMapping(value = "/getAllContactUsMessages")
	public ResponseEntity<Page<ContactUsPageQuery>> getAllContactUsMessages(@RequestBody TableRequest pagingRequest) {
		logger.info("getAllContactUsMessages ...");
		try {
			Page<ContactUsPageQuery> resposne = contactUsPageQueryService.getAllServicesPagination(pagingRequest);
			return ResponseEntity.ok(resposne);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ResponseEntity.ok(null);
	}


	@PostMapping(value = "/getAllhomeMessages")
	public ResponseEntity<Page<HomePageQuery>> getAllHomePageMessageBodys(@RequestBody TableRequest pagingRequest) {
		logger.info("getAllhomeMessages ...");
		try {
			Page<HomePageQuery> resposne = homePageQueryService.getAllServicesPagination(pagingRequest);
			return ResponseEntity.ok(resposne);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ResponseEntity.ok(null);
	}

	
	@GetMapping(value = "/add")
	public String add() {
		return "admin/serviceAdd";
	}

	@PostMapping("/save")
	public String save(ServiceOptions request, Model m) {
		try {

			Services savedService = servicesService.save(request);
			if (savedService != null) {
				m.addAttribute("message", "Saved Successfully!");
				return "admin/services";
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		m.addAttribute("message", "Save Failed!");
		return "admin/serviceAdd";
	}

	@GetMapping(value = "/edit/{id}")
	public String editById(@PathVariable(value = "id") Long id, Model m) {

		try {
			Services service = servicesService.findById(id);
			if (service != null) {
				m.addAttribute("service", service);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}

		return "admin/serviceOptions";
	}

	@PostMapping("/submitServiceRequest")
	public String save(ServiceRequests request, Model m, final RedirectAttributes redirectAttributes) {

		try {
			if (request.getName() != null && !request.getName().isBlank() && request.getMobile() != null
					&& !request.getMobile().isBlank() && request.getMobile() != null
					&& !request.getMobile().isBlank()) {
				ServiceRequests savedRequest = serviceRequestsService.save(request);
				if (savedRequest != null) {
					redirectAttributes.addFlashAttribute("message", "Saved Successfully!");
					saveServiceRequestToCMS(savedRequest);
					return "services/service-request-success";
				}
			} else {
				m.addAttribute("message", "Please Provide All Details!");
			}

		} catch (Exception e) {
			e.printStackTrace();
			m.addAttribute("message", "Save Failed, Please Try Again!");
		}

		return "services/service-request-failed";
	}
	
	//Posting service request to PHP API
	public void saveServiceRequestToCMS(ServiceRequests request) {

	    HttpHeaders headers = new HttpHeaders();
	    headers.setContentType(MediaType.MULTIPART_FORM_DATA);

	    MultiValueMap<String, Object> formData = new LinkedMultiValueMap<>();
	   
	    formData.add("name", request.getName());
	    formData.add("email", request.getEmail());
	    formData.add("mobile", request.getMobile());
	    formData.add("service", request.getService().getName());
	    logger.info("saveServiceRequestToCMS form data: "+formData);

	    HttpEntity<MultiValueMap<String, Object>> requestEntity= new HttpEntity<>(formData, headers);

	    RestTemplate restTemplate = new RestTemplate();
	    String result = restTemplate.postForEntity(CMS_SERVICE_URL, requestEntity,
	        String.class).getBody().toString();

	    logger.info("saveServiceRequestToCMS response: "+result);
	}
	
	@PostMapping("/homePageQuery")
	public String saveHomePageQuery(@ModelAttribute("homePageQuery") HomePageQuery homePageQuery,
			Model m, final RedirectAttributes redirectAttributes) {

		logger.info("saveHomePageQuery homePageQuery name "+homePageQuery.getName());
		try {
			if (homePageQuery.getName() != null && !homePageQuery.getName().isBlank() 
					&& homePageQuery.getEmail() != null && !homePageQuery.getEmail().isBlank() 
					&& homePageQuery.getMessage() != null && !homePageQuery.getMessage().isBlank()) {
				
				DateTimeFormatter dtf = DateTimeFormatter.ofPattern("dd MMM yyyy HH:mm:ss");
				LocalDateTime now = LocalDateTime.now();
				homePageQuery.setCreatedOn(dtf.format(now));
				HomePageQuery _homePageQuery = homePageQueryService.save(homePageQuery);
				
				if (_homePageQuery != null) {
					redirectAttributes.addFlashAttribute("message", "Message Saved Successfully!");
					return "services/service-request-success";
				}
			} else {
				m.addAttribute("message", "Please Provide All Details!");
			}

		} catch (Exception e) {
			e.printStackTrace();
			m.addAttribute("message", "Save Failed, Please Try Again!");
		}

		return "services/service-request-failed";
	}
	
	@PostMapping("/contactUsPageQuery")
	public String saveContactUsPageQuery(@ModelAttribute("contactUsPageQuery") ContactUsPageQuery contactUsPageQuery,
			Model m, final RedirectAttributes redirectAttributes) {

		logger.info("saveContactUsPageQuery contactUsPageQuery "+contactUsPageQuery.toString());
		try {
			if (contactUsPageQuery.getFirstName() != null && !contactUsPageQuery.getFirstName().isBlank() 
					&& contactUsPageQuery.getLastName() != null && !contactUsPageQuery.getLastName().isBlank() 
					&& contactUsPageQuery.getEmail() != null && !contactUsPageQuery.getEmail().isBlank()
					&& contactUsPageQuery.getDepartment() != null && !contactUsPageQuery.getDepartment().isBlank()
					&& contactUsPageQuery.getMessage() != null && !contactUsPageQuery.getMessage().isBlank()) {
				
				DateTimeFormatter dtf = DateTimeFormatter.ofPattern("dd MMM yyyy HH:mm:ss");
				LocalDateTime now = LocalDateTime.now();
				contactUsPageQuery.setCreatedOn(dtf.format(now));
				ContactUsPageQuery _homePageQuery = contactUsPageQueryService.save(contactUsPageQuery);
				
				if (_homePageQuery != null) {
					redirectAttributes.addFlashAttribute("message", "Message Saved Successfully!");
					return "services/service-request-success";
				}
			} else {
				m.addAttribute("message", "Please Provide All Details!");
			}

		} catch (Exception e) {
			e.printStackTrace();
			m.addAttribute("message", "Save Failed, Please Try Again!");
		}

		return "services/service-request-failed";
	}

}
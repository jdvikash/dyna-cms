package com.legalpillers.controller;

import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.Arrays;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import javax.servlet.http.HttpServletRequest;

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
import com.legalpillers.repository.ServiceOptionsRepository;
import com.legalpillers.repository.ServicesRepository;
import com.legalpillers.services.ContactUsPageQueryService;
import com.legalpillers.services.HomePageQueryService;
import com.legalpillers.services.ServiceOptionsService;
import com.legalpillers.services.ServiceRequestsService;
import com.legalpillers.services.ServicesService;

@Controller
//@RequestMapping({"/services","/consultation","/business-registrations","/taxation","/gst","/compliances","/licenses","/ipr"})
@RequestMapping("/services")
public class ServicesController {
	private final String CMS_SERVICE_URL = "https://www.legalpillers.in/new-lead.php";
	
	final Logger logger = LoggerFactory.getLogger(ServicesController.class);
	
	@Autowired
	CaptchaService captchaService;
	
	@Autowired
	HomePageQueryService homePageQueryService;
	
	@Autowired
	ContactUsPageQueryService contactUsPageQueryService;
	
	@Autowired
	private ServicesRepository serviceRepository;

	@Autowired
	private ServicesService servicesService;

	@Autowired
	private ServiceRequestsService serviceRequestsService;

	@Autowired
	private ServiceOptionsService serviceOptionsService;
	
	public boolean isNameValid = false;
	public boolean isEmailValid = false;
	public boolean isPhoneNumberValid = false;
	public boolean isValid = false;
	public boolean isCpatchaValid = false;
	
	public String regex_name = "^[a-zA-Z ]+$";
	public String regex_email = "^([_\\-\\.0-9a-zA-Z]+)@([_\\-\\.0-9a-zA-Z]+)\\.([a-zA-Z]){2,7}$";
	public String regex_phone = "^(\\+91[\\-\\s]?)?[0]?(91)?[6789]\\d{9}$";
		
	@GetMapping(value = "/all-services")
	public String allService(Model m) {
		String responsePage = "";
		logger.info("Service URL all-services");
		try {
			List<Services> listOfServices = serviceRepository.findAll();
			responsePage = "services/all-services";
			m.addAttribute("listOfServices", listOfServices);
		}catch(Exception e){
			e.printStackTrace();
		}
		return responsePage;
	}
	
	@GetMapping(value = "/{name}")
	public String getByServiceName(@PathVariable(value = "name") String name, Model m, HttpServletRequest req) {

		String responsePage = "service/service";
		logger.info("name: "+name);
		
		try {
			Services service = servicesService.findByName(name.toLowerCase());
			logger.info("service :"+service);
			if(service == null) {
				String uri = req.getRequestURI();
				uri = uri.replaceFirst("/","");
				service = servicesService.findByName(uri);		
			}
			if(service != null && service.getTypeOfPage().equalsIgnoreCase("dynamic")) {
				logger.info("Page is dynamic");
				responsePage = "services/dynamic_service_template";
				m.addAttribute("service", service);
				
				//listOf LeftItems
				String stLeftItems = service.getLeftItems();
				List<String> leftItems =  Arrays.asList(stLeftItems.split(";"));
				
				//listOf RightItems
				String stRightItems = service.getRight_items();
				List<String> rightItems =  Arrays.asList(stRightItems.split(";"));				
				
				m.addAttribute("leftItems", leftItems);
				m.addAttribute("rightItems", rightItems);
				
				List<ServiceOptions> serviceOptions = serviceOptionsService.findByServiceName(name.toLowerCase());
				if (serviceOptions != null) {
					m.addAttribute("serviceOptions", serviceOptions);
				}
				
				
			}else if (service != null) {
				List<ServiceOptions> serviceOptions = serviceOptionsService.findByServiceName(name.toLowerCase());
				if (serviceOptions != null) {
					m.addAttribute("serviceOptions", serviceOptions);
				}
				if (service.getName().equals("itr-filing")) {
					responsePage = "services/itr-filing";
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
			}else {
				responsePage = "services/error";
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
	public String save(ServiceOptions req,HttpServletRequest request, Model m) {
		logger.info("save new service or page method called");
		try {

			Services savedService = servicesService.save(req,request);
			if (savedService.getId() != null) {
				m.addAttribute("message", "Saved Successfully!");
				m.addAttribute("savedService", savedService);
				
				List<ServiceOptions> serviceOptions = serviceOptionsService.findByServiceName(savedService.getName().toLowerCase());
				if (serviceOptions != null) {
					m.addAttribute("serviceOptions", serviceOptions);
				}
				
				return "admin/serviceAdd";
			}else {
				m.addAttribute("message", "Save Failed!");
				m.addAttribute("reason", savedService.getName());
				return "admin/serviceAdd";
			}

		} catch (Exception e) {
			m.addAttribute("reason",e.getMessage());
			logger.warn(e.getMessage());
		}

		m.addAttribute("message", "Save Failed!");
		return "admin/serviceAdd";
	}
	
	@PostMapping("/updateServiceOption")
	public String updateServiceOption(HttpServletRequest request, Model m) {
		logger.info("updating service option with serviceOptionId "+request.getParameter("serviceOptionId"));
		try {
			long id = Long.parseLong(request.getParameter("serviceOptionId"));
			String serviceOptionName = request.getParameter("serviceOptionName");
			String serviceOptionContentTitle = request.getParameter("serviceOptionContentTitle");
			String serviceOptionContent = request.getParameter("serviceOptionContent");
			
			ServiceOptions serviceOption = serviceOptionsRepository.getById(id);
			
			Timestamp currentDT = new Timestamp(System.currentTimeMillis());
			serviceOption.setActive(true);
			serviceOption.setCreationDate(currentDT);
			serviceOption.setUpdationDate(currentDT);
			serviceOption.setName(serviceOptionName);
			serviceOption.setServiceOptionContent(serviceOptionContent);
			serviceOption.setServiceOptionContentTitle(serviceOptionContentTitle);
			
			serviceOptionsRepository.save(serviceOption);
			logger.info("Successfully updated service option with serviceOptionId "+request.getParameter("serviceOptionId"));
			m.addAttribute("message", "Saved Successfully!");
			m.addAttribute("serviceOtionId", serviceOption.getId());
			m.addAttribute("savedService", serviceOption.getService());
			
			List<ServiceOptions> serviceOptions = serviceOptionsService.findByServiceName(serviceOption.getService().getName().toLowerCase());
			if (serviceOptions != null) {
				m.addAttribute("serviceOptions", serviceOptions);
			}
			return "admin/editServiceOptions";

		} catch (Exception e) {
			e.printStackTrace();
		}

		m.addAttribute("message", "Save Failed!");
		return "admin/editServiceOptions";
	}
	
	@PostMapping("/updateEdit")
	public String updateEdit(HttpServletRequest request, Model m) {
		logger.info("updating page with name "+request.getParameter("serviceName"));
		try {
			Services savedService = servicesService.update(null,request);
			logger.info("Successfully page updated with name "+request.getParameter("serviceName"));
			if (savedService != null) {
				m.addAttribute("message", "Saved Successfully!");
				m.addAttribute("savedService", savedService);
				return "admin/serviceEdit";
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		m.addAttribute("message", "Save Failed!");
		return "admin/serviceEdit";
	}

	
	@Autowired
	ServiceOptionsRepository serviceOptionsRepository;
	
	@PostMapping("/addServiceOptions")
	public String addServiceOptions(HttpServletRequest request, Model m) {
		logger.info("addServiceOptions method called");
		try {
			Long serviceId = Long.parseLong(request.getParameter("serviceId"));
			Services savedService = servicesService.findById(serviceId);
			
			String serviceOptionName = request.getParameter("serviceOptionName");
			String serviceOptionContentTitle = request.getParameter("serviceOptionContentTitle");
			String serviceOptionContent = request.getParameter("serviceOptionContent");
			
			ServiceOptions serviceOptions = new ServiceOptions();
			Timestamp currentDT = new Timestamp(System.currentTimeMillis());
			serviceOptions.setActive(true);
			serviceOptions.setCreationDate(currentDT);
			serviceOptions.setUpdationDate(currentDT);
			serviceOptions.setName(serviceOptionName);
			serviceOptions.setService(savedService);
			serviceOptions.setDescription("");
			serviceOptions.setServiceOptionContent(serviceOptionContent);
			serviceOptions.setServiceOptionContentTitle(serviceOptionContentTitle);
			
			serviceOptionsRepository.save(serviceOptions);
			
			List<ServiceOptions> saveServiceOptions = serviceOptionsService.findByServiceName(savedService.getName().toLowerCase());
			if (saveServiceOptions != null) {
				m.addAttribute("saveServiceOptions", saveServiceOptions);
			}
			m.addAttribute("message", "Service option added successfully!");
			m.addAttribute("savedService", savedService);
			logger.info("serviceOption added successfully :"+serviceOptions);

		} catch (Exception e) {
			m.addAttribute("message", "Failed");
			e.printStackTrace();
		}
		return "admin/serviceAdd";
	}
	
	@PostMapping("/addAnotherServiceOption")
	public String addAnotherServiceOption(HttpServletRequest request, Model m) {
		logger.info("addAnotherServiceOption method called");
		try {
			Long serviceId = Long.parseLong(request.getParameter("serviceId"));
			Services savedService = servicesService.findById(serviceId);
			
			String serviceOptionName = request.getParameter("serviceOptionName");
			String serviceOptionContentTitle = request.getParameter("serviceOptionContentTitle");
			String serviceOptionContent = request.getParameter("serviceOptionContent");
			
			ServiceOptions serviceOptions = new ServiceOptions();
			Timestamp currentDT = new Timestamp(System.currentTimeMillis());
			serviceOptions.setActive(true);
			serviceOptions.setCreationDate(currentDT);
			serviceOptions.setUpdationDate(currentDT);
			serviceOptions.setName(serviceOptionName);
			serviceOptions.setService(savedService);
			serviceOptions.setDescription("");
			serviceOptions.setServiceOptionContent(serviceOptionContent);
			serviceOptions.setServiceOptionContentTitle(serviceOptionContentTitle);
			
			serviceOptionsRepository.save(serviceOptions);
			
			List<ServiceOptions> saveServiceOptions = serviceOptionsService.findByServiceName(savedService.getName().toLowerCase());
			if (saveServiceOptions != null) {
				m.addAttribute("saveServiceOptions", saveServiceOptions);
			}
			m.addAttribute("message", "Service option added successfully!");
			m.addAttribute("savedService", savedService);
			logger.info("addAnotherServiceOption added successfully :"+serviceOptions);

		} catch (Exception e) {
			m.addAttribute("message", "Failed");
			e.printStackTrace();
		}
		return "admin/editServiceOptions";
	}

	
	@GetMapping(value = "/deleteServiceOption/{id}")
	public String deleteServiceOption(@PathVariable(value = "id") Long id, Model m) {
		logger.info("deleteServiceOption for id:"+id);

		try {
			List<ServiceOptions> saveServiceOptions = serviceOptionsService.findByServiceName(serviceOptionsRepository.getById(id).getService().getName().toLowerCase());
			logger.info("After deleteing: "+saveServiceOptions);
			if (saveServiceOptions != null) {
				m.addAttribute("saveServiceOptions", saveServiceOptions);
			}
			m.addAttribute("message", "Service option added successfully!");
			m.addAttribute("savedService", serviceOptionsRepository.getById(id).getService());
			
			serviceOptionsRepository.deleteById(id);
			logger.info("Success deleteServiceOption for id:"+id);
		} catch (Exception e) {
			e.printStackTrace();
		}

		return "admin/serviceAdd";
	}
	
	@GetMapping(value = "/edit/{id}")
	public String editPageById(@PathVariable(value = "id") Long id, Model m) {
		logger.info("Request for edit service id:"+id);

		try {
			Services savedService = servicesService.findById(id);
			if (savedService != null) {
				m.addAttribute("savedService", savedService);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}

		return "admin/serviceEdit";
	}
	
	@GetMapping(value = "/editServiceOption/{id}")
	public String editServiceOptionId(@PathVariable(value = "id") Long id, Model m) {
		logger.info("Redireting to editServiceOptions page");
		try {
			Services service = servicesService.findById(id);
			List<ServiceOptions> serviceOptions = serviceOptionsService.findByServiceName(service.getName().toLowerCase());
			if (serviceOptions != null) {
				m.addAttribute("serviceOptions", serviceOptions);
			}
			m.addAttribute("savedService", service);
			
		} catch (Exception e) {
			e.printStackTrace();
		}

		return "admin/editServiceOptions";
	}

	@PostMapping("/submitServiceRequest")
	public String save(HttpServletRequest req, ServiceRequests request, Model m, final RedirectAttributes redirectAttributes) {

		try {
			
			String name = request.getName();
			String email = request.getEmail();
			String phone = request.getMobile();
			
			
			Pattern name_pattern = Pattern.compile(regex_name);
			Matcher name_matcher = name_pattern.matcher(name);
			isNameValid = name_matcher.matches();
			
			Pattern email_pattern = Pattern.compile(regex_email);
			Matcher email_matcher = email_pattern.matcher(email);
			isEmailValid = email_matcher.matches();

			Pattern phone_pattern = Pattern.compile(regex_phone);
			Matcher phone_matcher = phone_pattern.matcher(phone);
			isPhoneNumberValid = phone_matcher.matches();
			
			String recaptchaResponse = req.getParameter("g-recaptcha-response");
			logger.info("recaptchaResponse:"+recaptchaResponse);
			isCpatchaValid = captchaService.validate(recaptchaResponse,request.getUserIp());
			logger.info("isCpatchaValid:"+isCpatchaValid);
			
			if(isCpatchaValid && isNameValid && isEmailValid && isPhoneNumberValid)
				isValid = true;
			
			logger.info("isNameValid:"+isNameValid+",isEmailValid:"+isEmailValid+",isPhoneNumberValid:"+isPhoneNumberValid+",isValid:"+isValid);
			
			if (isValid && request.getName() != null && !request.getName().isBlank() 
					&& request.getMobile() != null && !request.getMobile().isBlank() 
					&& request.getMobile() != null && !request.getMobile().isBlank()
					&& request.getUserIp() != null && !request.getUserIp().isBlank()) {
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
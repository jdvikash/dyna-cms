package com.legalpillers.services;

import java.sql.Timestamp;

import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;

import com.legalpillers.model.ServiceOptions;
import com.legalpillers.model.Services;
import com.legalpillers.pagination.Direction;
import com.legalpillers.pagination.Page;
import com.legalpillers.pagination.TableRequest;
import com.legalpillers.repository.ServicesRepository;

@Service
public class ServicesService {

	@Autowired
	private ServicesRepository serviceRepository;

	public Services findById(Long id) {
		return serviceRepository.findById(id).orElse(null);
	}

	public Services findByName(String name) {
		return serviceRepository.findByName(name);
	}

	public Page<Services> getAllServicesPagination(TableRequest pagingRequest) {

		String sortColumn = "creationDate";

		if (pagingRequest.getOrder().get(0).getColumn() == 1)
			sortColumn = "name";
		if (pagingRequest.getOrder().get(0).getColumn() == 2)
			sortColumn = "creationDate";
//		if (pagingRequest.getOrder().get(0).getColumn() == 3)
//			sortColumn = "circle.name";
//		if (pagingRequest.getOrder().get(0).getColumn() == 4)
//			sortColumn = "creationDate";

		Sort sort;

		if (pagingRequest.getOrder().get(0).getDir() == Direction.asc)
			sort = Sort.by(sortColumn).ascending();
		else
			sort = Sort.by(sortColumn).descending();

		Pageable paging = PageRequest.of(pagingRequest.getStart() / pagingRequest.getLength(),
				pagingRequest.getLength(), sort);

		org.springframework.data.domain.Page<Services> filtered;

		long count = 0;

		if (pagingRequest.getSearch().getValue().equals("")) {
			filtered = serviceRepository.findAll(paging);
			count = serviceRepository.count();
		} else {
			String searchStr = pagingRequest.getSearch().getValue();
			filtered = serviceRepository.findByNameContains(searchStr, paging);
			count = filtered.getSize();// serviceRepository.countByNameContains(searchStr);
		}

		Page<Services> page = new Page<>(filtered.getContent());
		page.setRecordsFiltered((int) count);
		page.setRecordsTotal((int) count);
		page.setDraw(pagingRequest.getDraw());

		page.getData().stream().filter(t->t.getTypeOfPage().equalsIgnoreCase("static"));
		return page;
	}

	public Services save(ServiceOptions req,HttpServletRequest request) {
		String name = request.getParameter("name");
		String url = request.getParameter("url");
		String breadcrumb = request.getParameter("breadcrumb");
		String pageTitle = request.getParameter("pageTitle");
		String pageDescription = request.getParameter("pageDescription");
		String pageSchema = request.getParameter("pageSchema");
		String active = request.getParameter("active");
		String leadHeading = request.getParameter("leadHeading");
		String boldHeading = request.getParameter("boldHeading");
		String subHeading = request.getParameter("subHeading");
		String leftItems = request.getParameter("leftItems");
		String rightItems = request.getParameter("rightItems");
		
		String youtubeId = request.getParameter("youtubeId");
		String chooseYourCityTitle = request.getParameter("chooseYourCityTitle");
		String selectCity = request.getParameter("selectCity");
		String selectCityMore = request.getParameter("selectCityMore");
		String chooseYourStateTitle = request.getParameter("chooseYourStateTitle");
		String selectState = request.getParameter("selectState");
		String selectStateMore = request.getParameter("selectStateMore");
		String popService = request.getParameter("popService");
		String polServiceMore = request.getParameter("polServiceMore");
		String blogs = request.getParameter("blogs");
		String blogsMore = request.getParameter("blogsMore");
		
		try {
			Services service = new Services();
			service.setActive(true);
			Timestamp currentDT = new Timestamp(System.currentTimeMillis());
						
			service.setCreationDate(currentDT);
			service.setDescription(name);
			service.setName(url);
			service.setBreadcrumb(breadcrumb);
			service.setUpdationDate(currentDT);
			service.setTypeOfPage("dynamic");
			service.setPageTitle(pageTitle);
			service.setPageDescription(pageDescription);
			service.setPageSchema(pageSchema);
			service.setLeadHeading(leadHeading);
			service.setBoldHeading(boldHeading);
			service.setSubHeading(subHeading);
			service.setLeftItems(leftItems);
			service.setRight_items(rightItems);
			
			service.setYouTubeLinkId(youtubeId);
			service.setChooseYourCityTitle(chooseYourCityTitle);
			service.setSelectCity(selectCity);
			service.setSelectCityMore(selectCityMore);
			service.setChooseYourStateTitle(chooseYourStateTitle);
			service.setSelectState(selectState);
			service.setSelectStateMore(selectStateMore);
			service.setPopService(popService);
			service.setPolServiceMore(polServiceMore);
			service.setBlogs(blogs);
			service.setBlogsMore(blogsMore);
			if(active.equalsIgnoreCase("true")) {
				service.setActive(true);
			}else {
				service.setActive(false);
			}
			
			return serviceRepository.save(service);

		} catch (Exception e) {
			System.out.println(e.getMessage());
			if(e.getMessage().contains("org.hibernate.exception.ConstraintViolationException")) {
				Services service = new Services();
				service.setName("Service URL already found with Name: "+name+" and URL: "+url);
				return service;
			}
		}

		return null;
	}
	
	public Services update(ServiceOptions req,HttpServletRequest request) {
		
		String serviceName = request.getParameter("serviceName");
		Services service = serviceRepository.findByName(serviceName);
		String active = request.getParameter("active");
		String pageTitle = request.getParameter("pageTitle");
		String pageDescription = request.getParameter("pageDescription");
		String pageSchema = request.getParameter("pageSchema");
		String breadcrumb = request.getParameter("breadcrumb");
		
		String leadHeading = request.getParameter("leadHeading");
		String boldHeading = request.getParameter("boldHeading");
		String subHeading = request.getParameter("subHeading");
		String leftItems = request.getParameter("leftItems");
		String rightItems = request.getParameter("rightItems");
		
		String youtubeId = request.getParameter("youtubeId");
		String chooseYourCityTitle = request.getParameter("chooseYourCityTitle");
		String selectCity = request.getParameter("selectCity");
		String selectCityMore = request.getParameter("selectCityMore");
		String chooseYourStateTitle = request.getParameter("chooseYourStateTitle");
		String selectState = request.getParameter("selectState");
		String selectStateMore = request.getParameter("selectStateMore");
		String popService = request.getParameter("popService");
		String polServiceMore = request.getParameter("polServiceMore");
		String blogs = request.getParameter("blogs");
		String blogsMore = request.getParameter("blogsMore");
		
		try {
			Timestamp currentDT = new Timestamp(System.currentTimeMillis());
			
			service.setCreationDate(currentDT);
			service.setUpdationDate(currentDT);
			service.setPageTitle(pageTitle);
			service.setPageDescription(pageDescription);
			service.setPageSchema(pageSchema);
			service.setBreadcrumb(breadcrumb);
			service.setLeadHeading(leadHeading);
			service.setBoldHeading(boldHeading);
			service.setSubHeading(subHeading);
			service.setLeftItems(leftItems);
			service.setRight_items(rightItems);
			
			service.setYouTubeLinkId(youtubeId);
			service.setChooseYourCityTitle(chooseYourCityTitle);
			service.setSelectCity(selectCity);
			service.setSelectCityMore(selectCityMore);
			service.setChooseYourStateTitle(chooseYourStateTitle);
			service.setSelectState(selectState);
			service.setSelectStateMore(selectStateMore);
			service.setPopService(popService);
			service.setPolServiceMore(polServiceMore);
			service.setBlogs(blogs);
			service.setBlogsMore(blogsMore);
			if(active.equalsIgnoreCase("true")) {
				service.setActive(true);
			}else {
				service.setActive(false);
			}
			
			return serviceRepository.save(service);

		} catch (Exception e) {
			e.printStackTrace();
			return null;
		}
		
	}
}
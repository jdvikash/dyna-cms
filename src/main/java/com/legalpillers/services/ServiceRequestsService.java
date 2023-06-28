package com.legalpillers.services;

import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;

import com.legalpillers.model.ServiceRequestData;
import com.legalpillers.model.ServiceRequests;
import com.legalpillers.model.Services;
import com.legalpillers.pagination.Direction;
import com.legalpillers.pagination.Page;
import com.legalpillers.pagination.TableRequest;
import com.legalpillers.repository.ServiceRequestsRepository;
import com.legalpillers.repository.ServicesRepository;

@Service
public class ServiceRequestsService {
	final Logger logger = LoggerFactory.getLogger(ServiceRequestsService.class);
	@Autowired
	private ServiceRequestsRepository serviceRequestsRepository;

	@Autowired
	private ServicesRepository servicesRepository;

	public ServiceRequests findById(Long id) {
		return serviceRequestsRepository.findById(id).orElse(null);
	}

	public ServiceRequests findByName(String name) {
		return serviceRequestsRepository.findByName(name);
	}

	public List<ServiceRequestData> getAllServiceRequest(){
		logger.info("getAllServiceRequest called");
		long i = 1;
		List<ServiceRequestData> listOfRecords = new ArrayList<>();
		List<ServiceRequests> listOfServiceRequests = serviceRequestsRepository.findAll();

		for (Iterator iterator = listOfServiceRequests.iterator(); iterator.hasNext();) {
			ServiceRequests serviceRequests = (ServiceRequests) iterator.next();
			logger.info(serviceRequests.getEntryId()+" "+serviceRequests.getActive());
			
			ServiceRequestData serviceRequestData = new ServiceRequestData();
			serviceRequestData.setId(i);
			serviceRequestData.setName(serviceRequests.getName());
			serviceRequestData.setEmail(serviceRequests.getEmail());
			serviceRequestData.setMobile(serviceRequests.getMobile());
			serviceRequestData.setServiceName(serviceRequests.getService().getName());
			serviceRequestData.setCreationDate(serviceRequests.getCreationDate());
			serviceRequestData.setUpdationDate(serviceRequests.getUpdationDate());
			listOfRecords.add(serviceRequestData);
		}
		return listOfRecords;
	}
	public Page<ServiceRequests> getAllServicesPagination(TableRequest pagingRequest) {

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

		org.springframework.data.domain.Page<ServiceRequests> filtered;

		long count = 0;

		if (pagingRequest.getSearch().getValue().equals("")) {
			filtered = serviceRequestsRepository.findAll(paging);
			count = serviceRequestsRepository.count();
		} else {
			String searchStr = pagingRequest.getSearch().getValue();

			System.out.println(searchStr);

			filtered = serviceRequestsRepository.findByNameContains(searchStr, paging);

			count = serviceRequestsRepository.countByNameContains(searchStr);
		}

//		for(Admin admin : filtered.getContent())
//			System.out.println(admin.getCreationDate());

		Page<ServiceRequests> page = new Page<>(filtered.getContent());
		page.setRecordsFiltered((int) count);
		page.setRecordsTotal((int) count);
		page.setDraw(pagingRequest.getDraw());

		return page;
	}

	public ServiceRequests save(ServiceRequests request) {
		try {
			ServiceRequests option = new ServiceRequests();
			option.setActive(true);
			Timestamp currentDT = new Timestamp(System.currentTimeMillis());
			option.setCreationDate(currentDT);
			option.setUpdationDate(currentDT);

			option.setName(request.getName());
			option.setMobile(request.getMobile());
			option.setEmail(request.getEmail());

			ServiceRequests lastEntry = serviceRequestsRepository.findFirstByOrderByIdDesc();
			if (lastEntry != null) {
				option.setEntryId(lastEntry.getEntryId() + 1);
			} else
				option.setEntryId(1);

			try {
				Services service = servicesRepository.findById(request.getService().getId()).orElse(null);
				if (service != null) {
					option.setService(service);
				} else
					option.setService(null);
			} catch (Exception e) {
				e.printStackTrace();
			}

			option.setSourceUrl(request.getUrl());
			option.setUserIp(request.getUserIp());
			option.setUrl(request.getUrl());

			return serviceRequestsRepository.save(option);

		} catch (Exception e) {
			e.printStackTrace();
		}

		return null;
	}
}
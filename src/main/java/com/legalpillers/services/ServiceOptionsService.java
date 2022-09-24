package com.legalpillers.services;

import java.sql.Timestamp;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;

import com.legalpillers.model.ServiceOptions;
import com.legalpillers.pagination.Direction;
import com.legalpillers.pagination.Page;
import com.legalpillers.pagination.TableRequest;
import com.legalpillers.repository.ServiceOptionsRepository;

@Service
public class ServiceOptionsService {

	@Autowired
	private ServiceOptionsRepository serviceOptionsRepository;

	public ServiceOptions findById(Long id) {
		return serviceOptionsRepository.findById(id).orElse(null);
	}

	public List<ServiceOptions> findByServiceName(String name) {
		return serviceOptionsRepository.findByServiceName(name);
	}

	public Page<ServiceOptions> getAllOptionsByServicePagination(TableRequest pagingRequest) {

		String sortColumn = "creationDate";

		if (pagingRequest.getOrder().get(0).getColumn() == 1)
			sortColumn = "name";
		if (pagingRequest.getOrder().get(0).getColumn() == 2)
			sortColumn = "creationDate";

		Sort sort;

		if (pagingRequest.getOrder().get(0).getDir() == Direction.asc)
			sort = Sort.by(sortColumn).ascending();
		else
			sort = Sort.by(sortColumn).descending();

		Pageable paging = PageRequest.of(pagingRequest.getStart() / pagingRequest.getLength(),
				pagingRequest.getLength(), sort);

		org.springframework.data.domain.Page<ServiceOptions> filtered;

		long count = 0;

		if (pagingRequest.getSearch().getValue().equals("")) {
			filtered = serviceOptionsRepository.findByServiceId(Long.parseLong(pagingRequest.getService()), paging);
			count = serviceOptionsRepository.countByServiceId(Long.parseLong(pagingRequest.getService()));
		} else {
			String searchStr = pagingRequest.getSearch().getValue();

			filtered = serviceOptionsRepository.findByNameContainsAndServiceId(searchStr,
					Long.parseLong(pagingRequest.getService()), paging);

			count = serviceOptionsRepository.countByNameContainsAndServiceId(searchStr,
					Long.parseLong(pagingRequest.getService()));
		}

//		for(Admin admin : filtered.getContent())
//			System.out.println(admin.getCreationDate());

		Page<ServiceOptions> page = new Page<>(filtered.getContent());
		page.setRecordsFiltered((int) count);
		page.setRecordsTotal((int) count);
		page.setDraw(pagingRequest.getDraw());

		return page;
	}

	public ServiceOptions save(ServiceOptions request) {
		try {
			ServiceOptions option = new ServiceOptions();
			option.setActive(true);
			Timestamp currentDT = new Timestamp(System.currentTimeMillis());

			option.setCreationDate(currentDT);
			option.setDescription("");
			option.setName(request.getName());
			option.setService(request.getService());
			option.setUpdationDate(currentDT);

			return serviceOptionsRepository.save(option);

		} catch (Exception e) {
			e.printStackTrace();
		}

		return null;
	}
	
	public ServiceOptions update(ServiceOptions request) {
		try {
			ServiceOptions option = serviceOptionsRepository.findById(request.getId()).orElse(null);
			
			if(option != null) {
				Timestamp currentDT = new Timestamp(System.currentTimeMillis());

				option.setName(request.getName());
				option.setUpdationDate(currentDT);

				return serviceOptionsRepository.save(option);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}

		return null;
	}
}
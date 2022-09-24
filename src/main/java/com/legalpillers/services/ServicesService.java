package com.legalpillers.services;

import java.sql.Timestamp;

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
			
			System.out.println(searchStr);

			filtered = serviceRepository.findByNameContains(searchStr, paging);

			count = serviceRepository.countByNameContains(searchStr);
		}

//		for(Admin admin : filtered.getContent())
//			System.out.println(admin.getCreationDate());

		Page<Services> page = new Page<>(filtered.getContent());
		page.setRecordsFiltered((int) count);
		page.setRecordsTotal((int) count);
		page.setDraw(pagingRequest.getDraw());

		return page;
	}

	public Services save(ServiceOptions request) {
		try {
			Services option = new Services();
			option.setActive(true);
			Timestamp currentDT = new Timestamp(System.currentTimeMillis());

			option.setCreationDate(currentDT);
			option.setDescription("");
			option.setName(request.getName());
			option.setUpdationDate(currentDT);

			return serviceRepository.save(option);

		} catch (Exception e) {
			e.printStackTrace();
		}

		return null;
	}
}
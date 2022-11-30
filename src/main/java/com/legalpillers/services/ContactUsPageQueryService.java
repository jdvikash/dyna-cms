package com.legalpillers.services;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;

import com.legalpillers.model.ContactUsPageQuery;
import com.legalpillers.pagination.Direction;
import com.legalpillers.pagination.Page;
import com.legalpillers.pagination.TableRequest;
import com.legalpillers.repository.ContactUsPageQueryRepository;

@Service
public class ContactUsPageQueryService {
	final Logger logger = LoggerFactory.getLogger(ContactUsPageQueryService.class);
	
	@Autowired
	ContactUsPageQueryRepository repo;
	
	public ContactUsPageQuery findById(Long id) {
		return repo.findById(id).orElse(null);
	}

	public ContactUsPageQuery findByFirstName(String firstName) {
		return repo.findByFirstName(firstName);
	}
	
	public Page<ContactUsPageQuery> getAllServicesPagination(TableRequest pagingRequest) {

		String sortColumn = "createdOn";

		if (pagingRequest.getOrder().get(0).getColumn() == 1)
			sortColumn = "firstName";
		if (pagingRequest.getOrder().get(0).getColumn() == 2)
			sortColumn = "createdOn";

		Sort sort;

		if (pagingRequest.getOrder().get(0).getDir() == Direction.asc)
			sort = Sort.by(sortColumn).ascending();
		else
			sort = Sort.by(sortColumn).descending();

		Pageable paging = PageRequest.of(pagingRequest.getStart() / pagingRequest.getLength(),
				pagingRequest.getLength(), sort);

		org.springframework.data.domain.Page<ContactUsPageQuery> filtered;

		long count = 0;

		if (pagingRequest.getSearch().getValue().equals("")) {
			filtered = repo.findAll(paging);
			count = repo.count();
		} else {
			String searchStr = pagingRequest.getSearch().getValue();
			
			System.out.println(searchStr);

			filtered = repo.findByFirstNameContains(searchStr, paging);

			count = repo.countByFirstNameContains(searchStr);
		}


		Page<ContactUsPageQuery> page = new Page<>(filtered.getContent());
		page.setRecordsFiltered((int) count);
		page.setRecordsTotal((int) count);
		page.setDraw(pagingRequest.getDraw());

		return page;
	}

	
	public ContactUsPageQuery save(ContactUsPageQuery contactUsPageQuery) {
		logger.info(contactUsPageQuery.toString());
		try {
			return repo.save(contactUsPageQuery);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return null;
	}
}

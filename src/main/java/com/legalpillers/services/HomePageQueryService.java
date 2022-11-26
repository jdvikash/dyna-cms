package com.legalpillers.services;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;

import com.legalpillers.model.HomePageQuery;
import com.legalpillers.pagination.Direction;
import com.legalpillers.pagination.Page;
import com.legalpillers.pagination.TableRequest;
import com.legalpillers.repository.HomePageQueryRepository;

@Service
public class HomePageQueryService {
	final Logger logger = LoggerFactory.getLogger(HomePageQueryService.class);
	
	@Autowired
	HomePageQueryRepository repo;
	
	public HomePageQuery findById(Long id) {
		return repo.findById(id).orElse(null);
	}

	public HomePageQuery findByName(String name) {
		return repo.findByName(name);
	}
	
	public HomePageQuery save(HomePageQuery homePageQuery) {
		logger.info(homePageQuery.toString());
		try {
			return repo.save(homePageQuery);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return null;
	}
	
	public Page<HomePageQuery> getAllServicesPagination(TableRequest pagingRequest) {

		String sortColumn = "createdOn";

		if (pagingRequest.getOrder().get(0).getColumn() == 1)
			sortColumn = "name";
		if (pagingRequest.getOrder().get(0).getColumn() == 2)
			sortColumn = "createdOn";

		Sort sort;

		if (pagingRequest.getOrder().get(0).getDir() == Direction.asc)
			sort = Sort.by(sortColumn).ascending();
		else
			sort = Sort.by(sortColumn).descending();

		Pageable paging = PageRequest.of(pagingRequest.getStart() / pagingRequest.getLength(),
				pagingRequest.getLength(), sort);

		org.springframework.data.domain.Page<HomePageQuery> filtered;

		long count = 0;

		if (pagingRequest.getSearch().getValue().equals("")) {
			filtered = repo.findAll(paging);
			count = repo.count();
		} else {
			String searchStr = pagingRequest.getSearch().getValue();
			
			System.out.println(searchStr);

			filtered = repo.findByNameContains(searchStr, paging);

			count = repo.countByNameContains(searchStr);
		}


		Page<HomePageQuery> page = new Page<>(filtered.getContent());
		page.setRecordsFiltered((int) count);
		page.setRecordsTotal((int) count);
		page.setDraw(pagingRequest.getDraw());

		return page;
	}

}

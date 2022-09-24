package com.legalpillers.services;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;

import com.legalpillers.model.Admin;
import com.legalpillers.pagination.Direction;
import com.legalpillers.pagination.Page;
import com.legalpillers.pagination.TableRequest;
import com.legalpillers.repository.AdminRepository;

@Service
public class AdminService {

	@Autowired
	private AdminRepository adminRepository;
	
	public Admin loginAdmin(String username, String password) {
		return adminRepository.findByUsernameAndPassword(username, password);
	}


	public Admin findById(Long id) {
		return adminRepository.findById(id).orElse(null);
	}


	public Page<Admin> getAllAdminsPagination(TableRequest pagingRequest) {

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

		org.springframework.data.domain.Page<Admin> filtered;

		long count = 0;

		if (pagingRequest.getSearch().getValue().equals("")) {
			filtered = adminRepository.findAll(paging);
			count = adminRepository.count();
		} else {
			String searchStr = pagingRequest.getSearch().getValue();

			filtered = adminRepository.findByNameContains(searchStr, paging);

			count = adminRepository.countByNameContains(searchStr);
		}

//		for(Admin admin : filtered.getContent())
//			System.out.println(admin.getCreationDate());

		Page<Admin> page = new Page<>(filtered.getContent());
		page.setRecordsFiltered((int) count);
		page.setRecordsTotal((int) count);
		page.setDraw(pagingRequest.getDraw());

		return page;
	}
}
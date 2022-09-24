package com.legalpillers.repository;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;

import com.legalpillers.model.Admin;

public interface AdminRepository extends JpaRepository<Admin, Long> {

	Admin findByUsernameAndPassword(String username, String password);

	Page<Admin> findByNameContains(String searchStr, Pageable paging);

	long countByNameContains(String searchStr);


}
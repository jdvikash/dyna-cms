package com.legalpillers.repository;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;

import com.legalpillers.model.Services;

public interface ServicesRepository extends JpaRepository<Services, Long> {

	Services findByName(String name);

	Long countByNameContains(String searchStr);

	Page<Services> findByNameContains(String searchStr, Pageable paging);

}
package com.legalpillers.repository;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;

import com.legalpillers.model.ServiceRequests;

public interface ServiceRequestsRepository extends JpaRepository<ServiceRequests, Long> {

	ServiceRequests findByName(String name);

	Long countByNameContains(String searchStr);

	Page<ServiceRequests> findByNameContains(String searchStr, Pageable paging);

	ServiceRequests findFirstByOrderByIdDesc();
}
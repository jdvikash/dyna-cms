package com.legalpillers.repository;

import java.util.List;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;

import com.legalpillers.model.ServiceOptions;

public interface ServiceOptionsRepository extends JpaRepository<ServiceOptions, Long> {

	List<ServiceOptions> findByServiceName(String name);

	Page<ServiceOptions> findByServiceId(Long parseLong, Pageable paging);

	Long countByServiceId(Long parseLong);

	Page<ServiceOptions> findByNameContainsAndServiceId(String searchStr, Long parseLong, Pageable paging);

	long countByNameContainsAndServiceId(String searchStr, Long parseLong);

}
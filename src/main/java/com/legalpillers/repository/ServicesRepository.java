package com.legalpillers.repository;

import java.util.List;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.legalpillers.model.Services;

public interface ServicesRepository extends JpaRepository<Services, Long> {

	Services findByName(String name);
	
	List<Services> findByBreadcrumb(String name);

	Long countByNameContains(String searchStr);

	Page<Services> findByNameContains(String searchStr, Pageable paging);
	
	/*
	 * @Query("SELECT DISTINCT breadcrumb FROM services where breadcrumb != ''")
	 * public List<String> findAllBreadCrumb();
	 */
	
	@Query("SELECT DISTINCT breadcrumb FROM com.legalpillers.model.Services where breadcrumb != ''")
	public List<String> findAllBreadcrumb();
	
	@Query("FROM com.legalpillers.model.Services s where s.breadcrumb=?1")
	public List<Services> findAllServiceName(String category);
	
}
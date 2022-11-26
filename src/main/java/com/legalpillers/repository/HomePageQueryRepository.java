package com.legalpillers.repository;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;

import com.legalpillers.model.HomePageQuery;

public interface HomePageQueryRepository extends JpaRepository<HomePageQuery, Long> {
	HomePageQuery findByName(String name);
	Long countByNameContains(String searchStr);
	Page<HomePageQuery> findByNameContains(String searchStr, Pageable paging);
}

package com.legalpillers.repository;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;

import com.legalpillers.model.ContactUsPageQuery;

public interface ContactUsPageQueryRepository extends JpaRepository<ContactUsPageQuery, Long> {
	ContactUsPageQuery findByFirstName(String firstName);
	Long countByFirstNameContains(String searchStr);
	Page<ContactUsPageQuery> findByFirstNameContains(String searchStr, Pageable paging);
}

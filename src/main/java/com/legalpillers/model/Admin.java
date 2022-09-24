package com.legalpillers.model;

import java.sql.Timestamp;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;

import lombok.Getter;
import lombok.Setter;

@Setter
@Getter
@Entity
@Table(name = "admin")
public class Admin {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	@Column(name = "id")
	private Long id;

	@Column(name = "name", columnDefinition = "varchar(100) default ''")
	private String name;

	@Column(name = "email", columnDefinition = "varchar(100) default ''")
	private String email;

	@Column(name = "mobileNumber", columnDefinition = "varchar(100) default ''")
	private String mobileNumber;

	@Column(name = "username", nullable = false, unique = true, columnDefinition = "varchar(100)")
	private String username;

	@Column(name = "password", nullable = false, columnDefinition = "varchar(100)")
	private String password;

	@Column(name = "admin_type", columnDefinition = "integer default 1")
	private Integer adminType;

	@Column(name = "creation_date", columnDefinition = "TIMESTAMP DEFAULT CURRENT_TIMESTAMP")
	private Timestamp creationDate;

	@Column(name = "updation_date", columnDefinition = "TIMESTAMP DEFAULT CURRENT_TIMESTAMP")
	private Timestamp updationDate;

	@Column(name = "active", columnDefinition = "boolean default true")
	private Boolean active;

}
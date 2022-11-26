package com.legalpillers.model;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;

@Entity
@Table(name = "Home_Page_Query")
public class HomePageQuery {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	@Column(name = "id")
	private Long id;

	@Column(name = "name", columnDefinition = "varchar(200) default ''")
	private String name;

	@Column(name = "email", columnDefinition = "varchar(200) default ''")
	private String email;

	@Column(name = "message", columnDefinition = "varchar(600) default ''")
	private String message;
	
	@Column(name = "createdOn", columnDefinition = "varchar(20) default ''")
	private String createdOn;

	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getMessage() {
		return message;
	}

	public void setMessage(String message) {
		this.message = message;
	}

	public String getCreatedOn() {
		return createdOn;
	}

	public void setCreatedOn(String createdOn) {
		this.createdOn = createdOn;
	}

	@Override
	public String toString() {
		return "HomePageQuery [id=" + id + ", name=" + name + ", email=" + email + ", message=" + message
				+ ", createdOn=" + createdOn + "]";
	}
	
}
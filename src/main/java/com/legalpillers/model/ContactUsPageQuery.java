package com.legalpillers.model;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;

@Entity
@Table(name = "ContactUs_Page_Query")
public class ContactUsPageQuery {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	@Column(name = "id")
	private Long id;

	@Column(name = "firstName", columnDefinition = "varchar(200) default ''")
	private String firstName;

	@Column(name = "lastName", columnDefinition = "varchar(200) default ''")
	private String lastName;

	@Column(name = "email", columnDefinition = "varchar(100) default ''")
	private String email;
	
	@Column(name = "department", columnDefinition = "varchar(50) default ''")
	private String department;
	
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

	public String getFirstName() {
		return firstName;
	}

	public void setFirstName(String firstName) {
		this.firstName = firstName;
	}

	public String getLastName() {
		return lastName;
	}

	public void setLastName(String lastName) {
		this.lastName = lastName;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getDepartment() {
		return department;
	}

	public void setDepartment(String department) {
		this.department = department;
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
		return "ContactUsPageQuery [id=" + id + ", firstName=" + firstName + ", lastName=" + lastName + ", email="
				+ email + ", department=" + department + ", message=" + message + ", createdOn=" + createdOn + "]";
	}
	
}
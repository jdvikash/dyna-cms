package com.legalpillers.model;

import java.sql.Timestamp;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.Table;

@Entity
@Table(name = "service_options")
public class ServiceOptions {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	@Column(name = "id")
	private Long id;

	@Column(name = "name", columnDefinition = "varchar(200) default ''")
	private String name;

	@Column(name = "description", columnDefinition = "TEXT")
	private String description;

	@Column(name = "creation_date", columnDefinition = "TIMESTAMP DEFAULT CURRENT_TIMESTAMP")
	private Timestamp creationDate;

	@Column(name = "updation_date", columnDefinition = "TIMESTAMP DEFAULT CURRENT_TIMESTAMP")
	private Timestamp updationDate;

	@Column(name = "active", columnDefinition = "boolean default true")
	private Boolean active;
	
	@Column(name = "service_option_name", columnDefinition = "varchar(200) default ''")
	private String serviceOptionContentTitle;
	
	@Column(name = "service_option_content", columnDefinition = "TEXT")
	private String serviceOptionContent;
	
	@ManyToOne
	@JoinColumn(name = "service_id")
	private Services service;

	public String getServiceOptionContentTitle() {
		return serviceOptionContentTitle;
	}

	public void setServiceOptionContentTitle(String serviceOptionContentTitle) {
		this.serviceOptionContentTitle = serviceOptionContentTitle;
	}

	public String getServiceOptionContent() {
		return serviceOptionContent;
	}

	public void setServiceOptionContent(String serviceOptionContent) {
		this.serviceOptionContent = serviceOptionContent;
	}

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

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public Timestamp getCreationDate() {
		return creationDate;
	}

	public void setCreationDate(Timestamp creationDate) {
		this.creationDate = creationDate;
	}

	public Timestamp getUpdationDate() {
		return updationDate;
	}

	public void setUpdationDate(Timestamp updationDate) {
		this.updationDate = updationDate;
	}

	public Boolean getActive() {
		return active;
	}

	public void setActive(Boolean active) {
		this.active = active;
	}

	public Services getService() {
		return service;
	}

	public void setService(Services service) {
		this.service = service;
	}

	@Override
	public String toString() {
		return "ServicesOptions [id=" + id + ", name=" + name + ", description=" + description + ", creationDate="
				+ creationDate + ", updationDate=" + updationDate + ", active=" + active + ", service=" + service + "]";
	}

}
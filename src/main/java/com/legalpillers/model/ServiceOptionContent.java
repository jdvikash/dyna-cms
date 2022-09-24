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
@Table(name = "service_option_content")
public class ServiceOptionContent {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	@Column(name = "id")
	private Long id;

	@Column(name = "name", unique = true, columnDefinition = "varchar(200) default ''")
	private String name;

	@Column(name = "content", columnDefinition = "TEXT")
	private String content;

	@Column(name = "creation_date", columnDefinition = "TIMESTAMP DEFAULT CURRENT_TIMESTAMP")
	private Timestamp creationDate;

	@Column(name = "updation_date", columnDefinition = "TIMESTAMP DEFAULT CURRENT_TIMESTAMP")
	private Timestamp updationDate;

	@Column(name = "active", columnDefinition = "boolean default true")
	private Boolean active;

	@ManyToOne
	@JoinColumn(name = "service_option_id")
	private ServiceOptions serviceOption;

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

	public ServiceOptions getServiceOption() {
		return serviceOption;
	}

	public void setServicesOption(ServiceOptions serviceOption) {
		this.serviceOption = serviceOption;
	}

	public String getContent() {
		return content;
	}

	public void setContent(String content) {
		this.content = content;
	}

	@Override
	public String toString() {
		return "ServiceOptionContent [id=" + id + ", name=" + name + ", content=" + content + ", creationDate="
				+ creationDate + ", updationDate=" + updationDate + ", active=" + active + ", serviceOption="
				+ serviceOption + "]";
	}

}
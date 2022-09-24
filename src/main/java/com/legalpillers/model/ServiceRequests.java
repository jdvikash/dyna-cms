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
@Table(name = "service_requests")
public class ServiceRequests {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	@Column(name = "id")
	private Long id;

	@Column(name = "name", columnDefinition = "varchar(200) default ''")
	private String name;

	@Column(name = "email", columnDefinition = "varchar(200) default ''")
	private String email;

	@Column(name = "mobile", columnDefinition = "varchar(200) default ''")
	private String mobile;

	@Column(name = "url", columnDefinition = "TEXT")
	private String url;

	@Column(name = "source_url", columnDefinition = "TEXT")
	private String sourceUrl;

	@Column(name = "user_ip", columnDefinition = "varchar(100) default ''")
	private String userIp;
	
	@Column(name = "user", columnDefinition = "varchar(100) default ''")
	private String user;

	@Column(name = "entry_id", columnDefinition = "int")
	private Integer entryId;

	@Column(name = "creation_date", columnDefinition = "TIMESTAMP DEFAULT CURRENT_TIMESTAMP")
	private Timestamp creationDate;

	@Column(name = "updation_date", columnDefinition = "TIMESTAMP DEFAULT CURRENT_TIMESTAMP")
	private Timestamp updationDate;

	@Column(name = "active", columnDefinition = "boolean default true")
	private Boolean active;

	@ManyToOne
	@JoinColumn(name = "service_id")
	private Services service;

	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}

	public String getName() {
		return name;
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

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getMobile() {
		return mobile;
	}

	public void setMobile(String mobile) {
		this.mobile = mobile;
	}

	public String getUrl() {
		return url;
	}

	public void setUrl(String url) {
		this.url = url;
	}

	public String getSourceUrl() {
		return sourceUrl;
	}

	public void setSourceUrl(String sourceUrl) {
		this.sourceUrl = sourceUrl;
	}

	public String getUserIp() {
		return userIp;
	}

	public void setUserIp(String userIp) {
		this.userIp = userIp;
	}
	
	public String getUser() {
		return user;
	}

	public void setUser(String user) {
		this.user = user;
	}

	public Integer getEntryId() {
		return entryId;
	}

	public void setEntryId(Integer entryId) {
		this.entryId = entryId;
	}

	public void setName(String name) {
		this.name = name;
	}

	@Override
	public String toString() {
		return "ServiceRequests [id=" + id + ", name=" + name + ", email=" + email + ", mobile=" + mobile + ", url="
				+ url + ", sourceUrl=" + sourceUrl + ", userIp=" + userIp + ", entryId=" + entryId + ", creationDate="
				+ creationDate + ", updationDate=" + updationDate + ", active=" + active + ", service=" + service + "]";
	}

}
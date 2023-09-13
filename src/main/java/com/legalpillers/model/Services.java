package com.legalpillers.model;

import java.sql.Timestamp;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;

@Entity
@Table(name = "services")
public class Services {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	@Column(name = "id")
	private Long id;

	@Column(name = "name", unique = true, columnDefinition = "varchar(100) default ''")
	private String name;
	
	@Column(name = "breadcrumb", columnDefinition = "varchar(100) default ''")
	private String breadcrumb;
	
	@Column(name = "type_of_page", columnDefinition = "varchar(10) default ''")
	private String typeOfPage;

	@Column(name = "description", columnDefinition = "TEXT")
	private String description;

	@Column(name = "creation_date", columnDefinition = "TIMESTAMP DEFAULT CURRENT_TIMESTAMP")
	private Timestamp creationDate;

	@Column(name = "updation_date", columnDefinition = "TIMESTAMP DEFAULT CURRENT_TIMESTAMP")
	private Timestamp updationDate;

	@Column(name = "active", columnDefinition = "boolean default true")
	private Boolean active;
	
	@Column(name = "page_title", columnDefinition = "varchar(200) default ''")
	private String pageTitle;
	
	@Column(name = "page_description", columnDefinition = "varchar(300) default ''")
	private String pageDescription;
	
	@Column(name = "page_schema", columnDefinition = "TEXT")
	private String pageSchema;
	
	@Column(name = "lead_heading", columnDefinition = "varchar(500) default ''")
	private String leadHeading;
	
	@Column(name = "bold_heading", columnDefinition = "varchar(500) default ''")
	private String boldHeading;
	
	@Column(name = "sub_heading", columnDefinition = "varchar(500) default ''")
	private String subHeading;
	
	@Column(name = "left_items", columnDefinition = "varchar(800) default ''")
	private String leftItems;
	
	@Column(name = "right_items", columnDefinition = "varchar(800) default ''")
	private String right_items;
	
	@Column(name = "youttube_link_id", columnDefinition = "varchar(30) default ''")
	private String youTubeLinkId;
	
	@Column(name = "select_city", columnDefinition = "TEXT")
	private String selectCity;

	@Column(name = "select_city_more", columnDefinition = "TEXT")
	private String selectCityMore;
	
	@Column(name = "select_state", columnDefinition = "TEXT")
	private String selectState;

	@Column(name = "select_state_more", columnDefinition = "TEXT")
	private String selectStateMore;
	
	@Column(name = "popular_service", columnDefinition = "TEXT")
	private String popService;
	
	@Column(name = "popular_service_more", columnDefinition = "TEXT")
	private String polServiceMore;
	
	@Column(name = "blogs", columnDefinition = "TEXT")
	private String blogs;
	
	@Column(name = "blogs_more", columnDefinition = "TEXT")
	private String blogsMore;
	
	@Column(name = "chooseYourCity", columnDefinition = "varchar(80) default ''")
	private String chooseYourCityTitle;
	
	@Column(name = "choose_your_state", columnDefinition = "varchar(80) default ''")
	private String chooseYourStateTitle;
	
	public String getBreadcrumb() {
		return breadcrumb;
	}

	public void setBreadcrumb(String breadcrumb) {
		this.breadcrumb = breadcrumb;
	}

	public String getChooseYourCityTitle() {
		return chooseYourCityTitle;
	}

	public void setChooseYourCityTitle(String chooseYourCityTitle) {
		this.chooseYourCityTitle = chooseYourCityTitle;
	}

	public String getChooseYourStateTitle() {
		return chooseYourStateTitle;
	}

	public void setChooseYourStateTitle(String chooseYourStateTitle) {
		this.chooseYourStateTitle = chooseYourStateTitle;
	}

	public String getYouTubeLinkId() {
		return youTubeLinkId;
	}

	public void setYouTubeLinkId(String youTubeLinkId) {
		this.youTubeLinkId = youTubeLinkId;
	}

	public String getSelectCity() {
		return selectCity;
	}

	public void setSelectCity(String selectCity) {
		this.selectCity = selectCity;
	}

	public String getSelectCityMore() {
		return selectCityMore;
	}

	public void setSelectCityMore(String selectCityMore) {
		this.selectCityMore = selectCityMore;
	}

	public String getSelectState() {
		return selectState;
	}

	public void setSelectState(String selectState) {
		this.selectState = selectState;
	}

	public String getSelectStateMore() {
		return selectStateMore;
	}

	public void setSelectStateMore(String selectStateMore) {
		this.selectStateMore = selectStateMore;
	}

	public String getPopService() {
		return popService;
	}

	public void setPopService(String popService) {
		this.popService = popService;
	}

	public String getPolServiceMore() {
		return polServiceMore;
	}

	public void setPolServiceMore(String polServiceMore) {
		this.polServiceMore = polServiceMore;
	}

	public String getBlogs() {
		return blogs;
	}

	public void setBlogs(String blogs) {
		this.blogs = blogs;
	}

	public String getBlogsMore() {
		return blogsMore;
	}

	public void setBlogsMore(String blogsMore) {
		this.blogsMore = blogsMore;
	}

	public String getLeadHeading() {
		return leadHeading;
	}

	public void setLeadHeading(String leadHeading) {
		this.leadHeading = leadHeading;
	}

	public String getBoldHeading() {
		return boldHeading;
	}

	public void setBoldHeading(String boldHeading) {
		this.boldHeading = boldHeading;
	}

	public String getSubHeading() {
		return subHeading;
	}

	public void setSubHeading(String subHeading) {
		this.subHeading = subHeading;
	}

	public String getLeftItems() {
		return leftItems;
	}

	public void setLeftItems(String leftItems) {
		this.leftItems = leftItems;
	}

	public String getRight_items() {
		return right_items;
	}

	public void setRight_items(String right_items) {
		this.right_items = right_items;
	}

	public String getPageTitle() {
		return pageTitle;
	}

	public void setPageTitle(String pageTitle) {
		this.pageTitle = pageTitle;
	}

	public String getPageDescription() {
		return pageDescription;
	}

	public void setPageDescription(String pageDescription) {
		this.pageDescription = pageDescription;
	}

	public String getPageSchema() {
		return pageSchema;
	}

	public void setPageSchema(String pageSchema) {
		this.pageSchema = pageSchema;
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

	public String getTypeOfPage() {
		return typeOfPage;
	}

	public void setTypeOfPage(String typeOfPage) {
		this.typeOfPage = typeOfPage;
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

	@Override
	public String toString() {
		return "Services [id=" + id + ", name=" + name + ", description=" + description + ", creationDate="
				+ creationDate + ", updationDate=" + updationDate + ", active=" + active + "]";
	}

}
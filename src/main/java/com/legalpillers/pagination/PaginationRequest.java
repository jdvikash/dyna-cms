package com.legalpillers.pagination;

import java.util.List;

import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Setter
@Getter
@NoArgsConstructor
public class PaginationRequest {

	private int start;
	private int length;
	private int draw;
	private List<Order> order;
	private List<Column> columns;
	private Search search;

	String startdate;
	String enddate;
	String dst;
	String src;
	String orgId;
	String username;
}
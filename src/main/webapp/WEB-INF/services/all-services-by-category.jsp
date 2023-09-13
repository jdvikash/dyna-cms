<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="ISO-8859-1">
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta name="description"
	content="Online Chartered Accountant services at Legal Pillers. Expert solutions for tax, auditing, accounting & more. Reliable assistance for your financial needs.">

<meta name="author" content="elemis">
<title>Online Chartered Accountant Services | Legal Pillers</title>

<jsp:include page="header-links.jsp" />
<link rel="stylesheet" href="/resources/assets/css/custom.css">
<link rel="canonical" href="/services/all-services" />
<style>
ul.list-unstyled {
	margin: 5px;
}

@media only screen and (max-width: 600px) {
	ul.list-unstyled {
		margin: 5px;
	}
	.col-lg-4 {
		margin: 0;
	}
	.mb-wrapper {
	    padding-top: 15pt;
	}
}
</style>

<script type="application/ld+json">
    {
    "@context":"http://schema.org",
    "@type":"Review",
    "itemReviewed":{"@type":"Organization","name":"legalpillers"},
    "author": {
          "@type": "Person",
          "name": "Users"
        },
    "ReviewRating":{"@type":"AggregateRating",
    "ratingValue":"4.5",
    "reviewCount":"117",
    "bestRating":"5",
    "worstRating":"0.5"}
    }
    </script>

</head>

<body data-bs-spy="scroll" data-bs-target="#sidebar-nav">
	<div class="content-wrapper">

		<jsp:include page="../menubar-dynamic.jsp" />
		<section class="wrapper bg-soft-primary bg-full mb-wrapper">
			<div class="container pt-8 pt-md-2">
				<div class="row gx-lg-0 gx-xl-8 gy-10 gy-md-13 gy-lg-0 mb-3 mb-md-5 mb-lg-8 align-items-center">
					<c:forEach var="item" items="${ listOfServices }" varStatus="status">
						<c:if test="${item.name != 'new-service' && item.name != 'demo-service-page' }">
							<c:if test="${item.active == true }">
								<div class="col-lg-4">
				               		<ul class="list-unstyled">
				               			<li class="col">
				               				<a class="dropdown-item" target="_blank" href="/${item.name}">${item.description }</a>
				               			</li>
				               		</ul>
				               	</div>
			               	</c:if>
		               	</c:if>
					</c:forEach>
				</div>
			</div>
		</section>
 	</div>
	
	<jsp:include page="../footer2.jsp" />
	<!-- /footer -->
	<div class="progress-wrap">
		<svg class="progress-circle svg-content" width="100%" height="100%" viewBox="-1 -1 102 102">
	        <path d="M50,1 a49,49 0 0,1 0,98 a49,49 0 0,1 0,-98" />
	    </svg>
	</div>
	<jsp:include page="footerJs.jsp" />
</body>
</html>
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
<meta name="description" content="${service.pageDescription}">
<meta name="author" content="elemis">
<title>${service.pageTitle}</title>
<jsp:include page="header-links.jsp" />
<link rel="stylesheet" href="/resources/assets/css/custom.css">
<link rel="canonical" href="/services/${service.name}" />
<script src="/resources/admin/assets/libs/jquery/dist/jquery.min.js"></script>
<script
	src="/resources/admin/assets/libs/youtube-plugin/grt-youtube-popup.js"></script>
<link rel="stylesheet"
	href="/resources/admin/assets/libs/youtube-plugin/grt-youtube-popup.css">

<style>
body {
	font-family: Arial, Helvetica, sans-serif;
}

.table .thead-dark th {
	color: #fff;
	background-color: #212529;
	border-color: #32383e;
}

.card {
	/* box-shadow: 8px 10px 14px 0px
		rgba(84.99999999999999, 84.99999999999999, 84.99999999999999, 0.23); */
	border: 0.1px solid #f3f0f0;
	border-radius: 5px;
}

.btn {
	border-radius: 2px;
	border-right: 2px solid #ccc;
	border-bottom: 2px solid #ccc;
}

.sidebar nav .nav-link.active {
	background: #3f78e0 !important;
}

.choose-service {
    font-size: 15pt;
    text-align: center;
    padding-top: 18pt;
    font-weight: bolder;
}

.show-cities,.show-states,.show-blogs,.show-services{
	display:none;
}

.show-more-states-btn,.show-more-cities-btn,.show-more-services-btn,.show-more-blogs-btn{
	cursor: pointer;
	margin-left: 83%;
	margin-bottom: 15pt;
}

.btn.btn-expand span {
    position: relative;
    z-index: 2;
    padding-left: 2.95rem;
    font-size: 1.1rem;
    font-weight: initial;
}

.btn.btn-expand {
    background: none;
    border: 0;
    padding-left: 0;
    padding-top: 5pt;
    padding-bottom: 0;
    max-height: 2.5rem;
}

.banner-number{
	margin-top: 0 !important;
	margin-bottom: 0 !important; 
	padding-top: 5pt;
	padding-left: 10pt;
}
</style>

${service.pageSchema}

<script>
  	$(document).ready(function(){
  		/* $(".service-option-content").hide();
  		$("#snippet-1").show();
  		$(".item-1").addClass("active"); */
  		
  		$(".show-more-states-btn").click(function(){
  			if($(".show-states").is(":hidden")){
  				$(".show-states").toggle(500);
      			$(".show-more-states-btn").text("<< show less");
      		}else{
      			$(".show-states").toggle(500);
      			$(".show-more-states-btn").text("show more >>");
      		}
      	})
      	
      	$(".show-more-cities-btn").click(function(){
  			if($(".show-cities").is(":hidden")){
  				$(".show-cities").toggle(500);
      			$(".show-more-cities-btn").text("<< show less");
      		}else{
      			$(".show-cities").toggle(500);
      			$(".show-more-cities-btn").text("show more >>");
      		}
      	})
      	
      	$(".show-more-services-btn").click(function(){
  			if($(".show-services").is(":hidden")){
  				$(".show-services").toggle(500);
      			$(".show-more-services-btn").text("<< show less");
      		}else{
      			$(".show-services").toggle(500);
      			$(".show-more-services-btn").text("show more >>");
      		}
      	})
      	
      	$(".show-more-blogs-btn").click(function(){
  			if($(".show-blogs").is(":hidden")){
  				$(".show-blogs").toggle(500);
      			$(".show-more-blogs-btn").text("<< show less");
      		}else{
      			$(".show-blogs").toggle(500);
      			$(".show-more-blogs-btn").text("show more >>");
      		}
      	})
  	});
  	
  	/* function manageServiceOptionCOntent(id){
  		$(".service-option-content").hide();
  		$("#snippet-"+id+"").show();
  		$(".items").removeClass("active");
  		$(".item-"+id+"").addClass("active");
  	} */
  </script>

</head>

<body data-bs-spy="scroll" data-bs-target="#sidebar-nav">
	<div class="content-wrapper">
		<jsp:include page="../menubar-dynamic.jsp" />
		<section
			class="wrapper bg-soft-primary image-wrapper bg-image bg-full"
			data-image-src="/resources/assets/img/Slider_BG.jpg">
			<div class="container pt-8 pt-md-14">
				<div class="row gx-lg-0 gx-xl-8 gy-10 gy-md-13 gy-lg-0 mb-3 mb-md-5 mb-lg-8 align-items-center">
					<div class="col-lg-7 mt-lg-n10 text-center text-lg-start"
						data-cues="slideInDown" data-group="page-title" data-delay="600">
						<p class="lead fs-25 lh-sm mb-2 px-md-10 px-lg-0">${service.leadHeading}</p>
						<h1 class="display-2 mb-2">${service.boldHeading}</h1>
						<p class="lead fs-25 lh-sm mb-8 px-md-10 px-lg-0">${service.subHeading}</p>
						<div class="row">
							<div class="col-6">
								<ul class="icon-list bullet-primary">
									<c:forEach var="item" items="${leftItems }">
										<c:if test="${not empty item }">
											<%-- <li><span><i class="uil uil-arrow-right"></i></span><span>${item}</span></li> --%>
											<li><span>${item}</span></li>
										</c:if>
									</c:forEach>
								</ul>
							</div>
							<div class="col-6">
								<ul class="icon-list bullet-primary">
									<c:forEach var="item" items="${rightItems }">
										<c:if test="${not empty item }">
											<%-- <li><span><i class="uil uil-arrow-right"></i></span><span>${item}</span></li> --%>
											<li><span>${item}</span></li>
										</c:if>
									</c:forEach>
								</ul>
							</div>
						</div>
						
						<table>
							<tr>
								<td>
									<c:if test="${not empty service.youTubeLinkId }">
										<%-- <a href="#" class="btn btn-expand btn-primary rounded-pill youtube-link-dark" youtubeid="${service.youTubeLinkId}">
											<i class="fa fa-play" style="color: #3f78e0"></i> 
											<span class="yt-title">Click to watch video</span>
										</a> --%>
										<a href="#" class="btn btn-expand btn-primary rounded-pill youtube-link-dark" youtubeid="${service.youTubeLinkId}">
											<i class="icn-caret-right"></i>
											<span>Watch video</span>
										</a>
									</c:if>
									
									<script>
										$(".youtube-link-dark").grtyoutube({
											autoPlay:true,
											theme: "light"
										});
									</script>
									<!-- Youtube video ends -->
								</td>
								<td><jsp:include page="bannerNumber.jsp" /></td>	
							</tr>	
						</table>
					</div>

					<div class="col-md-5 offset-md-1 col-lg-4 offset-lg-1 position-relative order-lg-2" data-cue="zoomIn">
						<div class="card shadow-lg card-border-top border-primary">
							<div class="card-body">
								<h2 class="fs-20 text-uppercase text-navy">Get Instant Quote Free</h2>
								<jsp:include page="serviceForm.jsp" />
							</div>
						</div>
					</div>
				</div>
			</div>
		</section>

		<jsp:include page="../serviceSection2_2.jsp" />
		<div class="container" style="margin-top: 30pt">
			<c:if test="${not empty serviceOptions }">
			<div class="row">
				<!-- <aside style="overflow-y: auto;" class="card col-xl-3 sidebar doc-sidebar sticky-sidebar mt-md-0 d-none d-xl-block"> -->
				<aside class="col-xl-3 sidebar doc-sidebar sticky-sidebar mt-md-0 d-none d-xl-block py-15">
					<div class="widget" style="margin-top: 15pt; height: 245pt;">
						<nav class="ps-xl-1" id="sidebar-nav">
							<ul class="list-unstyled fs-sm lh-sm text-reset text-capitalize text-left">
								<c:forEach var="item" items="${ serviceOptions }"
									varStatus="status">
									<%-- <li onclick="manageServiceOptionCOntent(${status.count});" class="mb-1"><a
										class="items item-${status.count} bg-soft-primary nav-link btn btn-soft-ash p-2"
										style="display: block; text-align: left; white-space: normal;">${item.name }</a>
									</li> --%>
									<li class="mb-1">
				                		<a class="nav-link scroll btn btn-soft-ash rounded p-2" href="#snippet-${status.count}" 
				                		style="display: block; text-align: left; white-space: normal;">${item.name }</a>
				                	</li>
								</c:forEach>
							</ul>
						</nav>
					</div>
				</aside>

				<%-- <div class="col-xl-9 order-xl-2" style="color: black;">
					<c:forEach var="item" items="${ serviceOptions }" varStatus="status">
						<section id="snippet-${status.count}" class="service-option-content wrapper pb-4" style="text-align: justify;">
						<c:if test="${status.count eq 1}">
						<section id="snippet-${status.count}" class="wrapper pt-15 pb-8" style="text-align: justify;">
							<div class="card">
								<div class="card-body" style="padding: 1rem 1rem;">
									<h2 class="mb-5 underline-2 blue unserline-custom">${item.serviceOptionContentTitle}</h2>
									${item.serviceOptionContent}
								</div>
							</div>
						</section>
						</c:if>
						<c:if test="${status.count != 1}">
						<section id="snippet-${status.count}" class="wrapper pb-8" style="text-align: justify;">
							<div class="card">
								<div class="card-body" style="padding: 1rem 1rem;">
									<h2 class="mb-5 underline-2 blue unserline-custom">${item.serviceOptionContentTitle}</h2>
									${item.serviceOptionContent}
								</div>
							</div>
						</section>
						</c:if>
					</c:forEach>
				</div> --%>
				<div class="col-xl-9 order-xl-2" style="color: black;">
					<c:forEach var="item" items="${ serviceOptions }" varStatus="status">
						<section id="snippet-${status.count}" class="wrapper pt-15 pb-8" style="text-align: justify;">
							<div class="card">
								<div class="card-body" style="padding: 1rem 1rem;">
									<h2 class="mb-5 underline-2 blue unserline-custom">${item.serviceOptionContentTitle}</h2>
									${item.serviceOptionContent}
								</div>
							</div>
						</section>
					</c:forEach>
				</div>
			</div>
			</c:if>
		</div>
		<div id="services">
		</div>
		<!-- STATES -->
		<div class="container pt-9 pt-md-9">
			  <c:if test="${not empty service.selectState}">
			      <div class="row gy-6 gy-lg-0">
			     	<h4 class="choose-service">${service.chooseYourStateTitle }</h4>
			     	${service.selectState }
			     	${service.selectStateMore }
					<span class="show-more-states-btn">show more >></span>
			      </div>
		      </c:if>
		      
		      <c:if test="${not empty service.selectCity}">
			      <div class="row gy-6 gy-lg-0">
			      	<h4 class="choose-service">${service.chooseYourCityTitle }</h4>
			     	${service.selectCity }
			     	${service.selectCityMore }
					<span class="show-more-cities-btn">show more >></span>
			      </div>
		      </c:if>
		      
		      <c:if test="${not empty service.blogs}">
			     <div class="row gy-6 gy-lg-0">
			     	<h4 class="choose-service">Please read our popular blogs</h4>
			     	${service.blogs }
			     	${service.blogsMore }
			     	<span class="show-more-blogs-btn" >show more >></span>
			     </div>
		      </c:if>
		      
		      <c:if test="${not empty service.popService}">
			     <div class="row gy-6 gy-lg-0">
			     	<h4 class="choose-service">Our other popular services</h4>
			     	${service.popService }
			     	${service.polServiceMore }
			     	<span class="show-more-services-btn" >show more >></span>
			     </div>
		      </c:if>
		      
		</div>      

	</div>

	<jsp:include page="../footer2.jsp" />

	<div class="progress-wrap">
		<svg class="progress-circle svg-content" width="100%" height="100%"
			viewBox="-1 -1 102 102">
	    <path d="M50,1 a49,49 0 0,1 0,98 a49,49 0 0,1 0,-98" />
	  </svg>
	</div>

	<jsp:include page="footerJs.jsp" />
</body>

</html>
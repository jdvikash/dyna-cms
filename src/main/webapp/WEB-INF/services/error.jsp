<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="ISO-8859-1">
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css">
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.2.1/jquery.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>
<meta name="author" content="elemis">
<title>404 | Page Not Found</title>
<jsp:include page="header-links.jsp" />
<link rel="stylesheet" href="/resources/assets/css/custom.css">
</head>

<body data-bs-spy="scroll" data-bs-target="#sidebar-nav">
	<div class="content-wrapper">
		<jsp:include page="../menubar3.jsp" />
		<section style="min-height:300px" class="wrapper bg-soft-primary image-wrapper bg-image bg-full"
			data-image-src="/resources/assets/img/Slider_BG.jpg">
			<div>
	            <div class="col-12 d-flex flex-column justify-content-center align-items-center">
	               <h1 style="font-size:100pt;font-weight:800" class="main-heading">404</h1>
	               <h2>We couldn't find this page.</h2>
	               <div class="text-center mt-4 mb-5">
	                  <i style="color:#008ac1;" class="fa fa-home"></i>
	                  <a style="color:#008ac1;padding-right: 15pt; font-weight: 600;font-size: 15pt;" href="https://www.legalpillers.com/"> Home</a>
	                  
	                  <i style="color:#008ac1;" class="glyphicon glyphicon-phone-alt"></i>
	                  <a style="color:#008ac1;font-weight: 600;font-size: 15pt;" href="https://www.legalpillers.com/contact-us"> Contact Us</a>
	               </div>
	            </div>
	         </div>
		</section>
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
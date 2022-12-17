<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib uri = "http://java.sun.com/jsp/jstl/core" prefix = "c" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="ISO-8859-1">
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="description" content="An impressive and flawless site template that includes various UI elements and countless features, attractive ready-made blocks and rich pages, basically everything you need to create a unique and professional website.">
  <meta name="keywords" content="bootstrap 5, business, corporate, creative, gulp, marketing, minimal, modern, multipurpose, one page, responsive, saas, sass, seo, startup">
  <meta name="author" content="elemis">
  <title>Home</title>
  <link rel="shortcut icon" href="/resources/assets/img/favicon.ico">
  <link rel="stylesheet" href="/resources/assets/css/plugins.css">
  <link rel="stylesheet" href="/resources/assets/css/style.css">
  <link rel="preload" href="/resources/assets/css/fonts/dm.css" as="style" onload="this.rel='stylesheet'">
  <script defer src="/resources/assets/fontawesome-free-5.15.4-web/js/all.js"></script> <!--load all styles -->
  
	<style>
		body {
		  font-family: Arial, Helvetica, sans-serif;
		}
		
		.sidebar nav .nav-link.active {
		    color: #3f78e0 !important;
		    /* background-color: azure; */
		    background-color: white;
		    border-left: #110c6a;
    		border-left-style: solid;
    		font-weight: 600;
    		border-left-width: 8px;
			
			/* box-shadow: rgba(0, 0, 0, 0.24) 0px 5px 10px; */    		
    		box-shadow: 4px 4px 5px rgb(198 200 167), -3px -3px 3px rgb(195 197 170);
		}
		
		.unserline-custom {
			border-radius: 5px;
			width: 25%;
		}
		
		.uil-check-custom {
			background-color: #ff7e00 !important;
			color: #0089c2 !important;
		}
		
		.table .thead-dark th {
		    color: #fff;
		    background-color: #212529;
		    border-color: #32383e;
		}
	</style>  
</head>

<body data-bs-spy="scroll" data-bs-target="#sidebar-nav">
  <div class="content-wrapper">
  
    <jsp:include page="menubar3.jsp" />
    <!-- /header -->
    
    <!-- <div class="container">
		<div class="row">
		    <nav aria-label="breadcrumb">
			  <ol class="breadcrumb text-black bg-light my-2">
			    <li class="breadcrumb-item"><a href="#">Home</a></li>
			    <li class="breadcrumb-item"><a href="#">Library</a></li>
			    <li class="breadcrumb-item active" aria-current="page">Data</li>
			  </ol>
			</nav>
		</div>
	</div> -->
    
    <jsp:include page="serviceSection1.jsp" />
    
    <jsp:include page="serviceSection2_2.jsp" />
    
    <c:if test = "${serviceName == 'ca-online-services'}">
    	<jsp:include page="services/ca_online_services.jsp" />
    </c:if>
    
    <c:if test = "${serviceName == 'online-company-registration'}">
    	<jsp:include page="services/online-company-registration.jsp" />
    </c:if>
    
    <c:if test = "${serviceName == 'private-limited-company-registration'}">
    	<jsp:include page="services/private-limited-company-registration.jsp" />
    </c:if>
    
    <c:if test = "${serviceName == 'section-8-company-registration'}">
    	<jsp:include page="services/section-8-company-registration.jsp" />
    </c:if>
    
    <c:if test = "${serviceName == 'partnership-registration'}">
    	<jsp:include page="services/partnership-registration.jsp" />
    </c:if>
    
    <c:if test = "${serviceName == 'one-person-company-registration'}">
    	<jsp:include page="services/one-person-company-registration.jsp" />
    </c:if>
    
	<jsp:include page="serviceSection4.jsp" />
    
    <section class="wrapper bg-white wrapper-border">
	  <div class="container py-14 py-md-16">
	    <h4 class="text-center mb-8 display-4">Our Trusted Partners</h4>
	    <div class="carousel owl-carousel mb-0" data-margin="30" data-loop="true" data-dots="true" data-autoplay="false" data-nav="true" data-autoplay-timeout="3000" data-responsive='{"0":{"items": "1"}, "768":{"items": "7"}}'>
	      <div class="item px-5" style="text-align: center;"><a href="#" class="hover"><img src="/resources/assets/img/Clients/Mumbai.png" alt="" class="w-16"/> Mumbai</a></div>
	      <div class="item px-5" style="text-align: center;"><a href="#" class="hover"><img src="/resources/assets/img/Clients/Mumbai.png" alt="" class="w-16"/> Noida</a></div>
	      <div class="item px-5" style="text-align: center;"><a href="#" class="hover"><img src="/resources/assets/img/Clients/Mumbai.png" alt="" class="w-15"/> Kolkata</a></div>
	      <div class="item px-5" style="text-align: center;"><a href="#" class="hover"><img src="/resources/assets/img/Clients/Mumbai.png" alt="" class="w-15"/> Chennai</a></div>
	      <div class="item px-5" style="text-align: center;"><a href="#" class="hover"><img src="/resources/assets/img/Clients/Mumbai.png" alt="" class="w-15"/> Indore</a></div>
	      <div class="item px-5" style="text-align: center;"><a href="#" class="hover"><img src="/resources/assets/img/Clients/Mumbai.png" alt="" class="w-15"/> Banglore</a></div>
	      <div class="item px-5" style="text-align: center;"><a href="#" class="hover"><img src="/resources/assets/img/Clients/Mumbai.png" alt="" class="w-15"/> Nagpur</a></div>
	      <div class="item px-5" style="text-align: center;"><a href="#" class="hover"><img src="/resources/assets/img/Clients/Mumbai.png" alt="" class="w-15"/> Lucknow</a></div>
	      <div class="item px-5" style="text-align: center;"><a href="#" class="hover"><img src="/resources/assets/img/Clients/Mumbai.png" alt="" class="w-15"/> Patna</a></div>
	      <div class="item px-5" style="text-align: center;"><a href="#" class="hover"><img src="/resources/assets/img/Clients/Mumbai.png" alt="" class="w-15"/> Surat</a></div>
	    </div>
	    <!-- /.owl-carousel -->
	    
	    <%-- <hr>
	    
	    <div class="carousel owl-carousel" data-margin="30" data-nav="true" data-dots="true" data-autoplay="false" data-nav="true"  data-autoplay-timeout="5000" data-responsive='{"0":{"items": "1"}, "768":{"items": "2"}, "992":{"items": "2"}, "1200":{"items": "3"}}'>
		  <div class="item">
		  	<img src="/resources/assets/img/Clients/Mumbai.png" alt="" class="w-15"/>
		  </div>
		  <!-- /.item -->
		  <div class="item">
		  	<img src="/resources/assets/img/Clients/Mumbai.png" alt="" class="w-15"/>
		  </div>
		  <!-- /.item -->
		  <div class="item">
		  	<img src="/resources/assets/img/Clients/Mumbai.png" alt="" class="w-15"/>
		  </div>
		  <!-- /.item -->
		  <div class="item">
		  	<img src="/resources/assets/img/Clients/Mumbai.png" alt="" class="w-15"/>
		  </div>
		  <!-- /.item -->
		  <div class="item">
		  	<img src="/resources/assets/img/Clients/Mumbai.png" alt="" class="w-15"/>
		  </div>
		  <!-- /.item -->
		  <div class="item">
		  	<img src="/resources/assets/img/Clients/Mumbai.png" alt="" class="w-15"/>
		  </div>
		  <!-- /.item -->
		</div> --%>
		<!-- /.owl-carousel -->
	  </div>
	  <!-- /.container -->
	</section>
	<!-- /section -->
    
    <!-- <hr>
    <div class="row justify-content-center">
    	<div class="col-lg-10">
    		Embed the HTMEditor <textarea id="htmeditor"></textarea> <script src="https://htmeditor.com/js/htmeditor.min.js"   htmeditor_textarea="htmeditor" full_screen="no" editor_height="480" run_local="no"> </script>
    	</div>
    </div> -->
   
    
  </div>
  <!-- /.content-wrapper -->
  
	<jsp:include page="footer2.jsp" />
	<!-- /footer -->
  
  <div class="progress-wrap">
    <svg class="progress-circle svg-content" width="100%" height="100%" viewBox="-1 -1 102 102">
      <path d="M50,1 a49,49 0 0,1 0,98 a49,49 0 0,1 0,-98" />
    </svg>
  </div>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-ka7Sk0Gln4gmtz2MlQnikT1wXgYsOg+OMhuP+IlRH9sENBO0LRn5q+8nbTov4+1p" crossorigin="anonymous"></script>
  <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.6.0/jquery.min.js" integrity="sha512-894YE6QWD5I59HgZOGReFYm4dnWc1Qt5NtvYSaNcOP+u1T9qYdvdihz0PPSiiqn/+/3e7Jo4EaG7TubfWGUrMQ==" crossorigin="anonymous"></script>
  <script src="/resources/assets/js/plugins.js"></script>
  <script src="/resources/assets/js/theme.js"></script>
  <!-- <script>
  	$('.flip-card').on('click', 
		  function(){
		    $(this).toggleClass('flipped')
		  }
		)
  </script> -->
</body>

</html>
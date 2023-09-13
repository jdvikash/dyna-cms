<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib uri = "http://java.sun.com/jsp/jstl/core" prefix = "c" %>
<!DOCTYPE html>
<html dir="ltr" lang="en">

<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <!-- Tell the browser to be responsive to screen width -->
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>LegalPillers - Edit service page</title>
    <link rel="icon" type="image/png" sizes="16x16" href="/resources/admin/assets/images/favicon.png">
    
    <link href="/resources/admin/dist/css/style.min.css" rel="stylesheet">
    <!-- <script src="//cdn.jsdelivr.net/npm/sweetalert2@11"></script>
	<link rel="stylesheet" href="sweetalert2.min.css"> -->
	<style>
		.service-input{
			width:40%;
		}
	</style>
</head>

<body>
    <jsp:include page="preloader.jsp" />
    <div id="main-wrapper" data-layout="vertical" data-navbarbg="skin5" data-sidebartype="full"
        data-sidebar-position="absolute" data-header-position="absolute" data-boxed-layout="full">
        
        <jsp:include page="header.jsp" />
        
        <jsp:include page="sidebar.jsp" />
        <div class="page-wrapper">
            <div class="page-breadcrumb">
                <div class="row">
                    <div class="col-12 d-flex no-block align-items-center">
                        <h4 class="page-title">Legalpillers</h4>
                        <div class="ms-auto text-end">
                            <nav aria-label="breadcrumb">
                                <ol class="breadcrumb">
                                    <li class="breadcrumb-item"><a href="#">Services</a></li>
                                    <li class="breadcrumb-item active" aria-current="page">Edit Service Page</li>
                                </ol>
                            </nav>
                        </div>
                    </div>
                </div>
            </div>
            <div class="container-fluid">
                <div class="row">
                    <div class="col-12">
                        <div class="card">
                        	<c:if test="${not empty message}">
                        		<h4 class="card-title alert alert-success">${message }</h4>
                        	</c:if>
                        	<c:if test="${not empty savedService.name}">
	                        	<form class="form-horizontal" method="post" action="/services/updateEdit">
	                        		<input type="hidden" name="serviceName" value="${savedService.name }" />
	                        		<div class="card-body">
	                        			<h4 class="card-title">${savedService.description}</h4>
	                                    <hr>
	                                    
	                                    <h4 class="card-title">Update meta data of service page</h4>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Service category</label>
	                                        <input type="text" class="form-control page-title" id="breadcrumb" name="breadcrumb" 
	                                        value="${savedService.breadcrumb}"/>
	                                    </div>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label" title="It will render on breadcrumb path of the page">Active</label>
	                                        <div>
											    <select name="active" id="page-active" class="form-control">
												  <option value="true">Visible in category pages</option>
												  <option value="false">Hide in category pages</option>
												</select>
	                                    	</div>
	                                    </div>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Page Title</label>
	                                        <input type="text" class="form-control page-title" id="pageTitle" name="pageTitle" 
	                                        value="${savedService.pageTitle}"/>
	                                    </div>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Page Description</label>
	                                        <input type="text" class="form-control page-description" id="pageDescription" name="pageDescription" 
	                                        value="${savedService.pageDescription}">
	                                    </div>
	                                    <div class="form-group mt-2 service-input">
	                                    	<label for="fname" class="text-end control-label col-form-label">Page Schema</label>
	                                    	<textarea id="page-schema" name="pageSchema" rows="10" cols="100">${savedService.pageSchema}</textarea>
	                                    </div>
	                                    
	                                    <hr>
	                                    <h4 class="card-title">Update page welcome title/message</h4>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Lead Heading</label>
	                                        <input type="text" class="form-control page-title" id="leadHeading" name="leadHeading" 
	                                        value="${savedService.leadHeading}"/>
	                                    </div>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Bold Heading</label>
	                                        <input type="text" class="form-control page-description" id="boldHeading" name="boldHeading" 
	                                        value="${savedService.boldHeading}">
	                                    </div>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Sub Heading</label>
	                                        <input type="text" class="form-control page-title" id="subHeading" name="subHeading" 
	                                        value="${savedService.subHeading}"/>
	                                    </div>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Header left items</label>
	                                        <input type="text" class="form-control page-description" id="leftItems" name="leftItems" 
	                                        value="${savedService.leftItems}">
	                                    </div>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Header right items</label>
	                                        <input type="text" class="form-control page-description" id="rightItems" name="rightItems" 
	                                        value="${savedService.right_items}">
	                                    </div>
	                                    
	                                    <hr>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Youtube link id</label>
	                                        <input type="text" class="form-control page-description" id="youtubeId" name="youtubeId" 
	                                        value="${savedService.youTubeLinkId}">
	                                    </div>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Choose your city service title</label>
	                                        <input type="text" class="form-control page-description" id="chooseYourCityTitle" name="chooseYourCityTitle" 
	                                        value="${savedService.chooseYourCityTitle}">
	                                    </div>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Enter cities</label>
	                                    	<textarea id="selectCity" name="selectCity" rows="10" cols="100"> ${savedService.selectCity}</textarea>
	                                    </div>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Enter more cities</label>
	                                    	<textarea id="selectCityMore" name="selectCityMore" rows="10" cols="100">${savedService.selectCityMore}</textarea>
	                                    </div>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Choose your state service title</label>
	                                        <input type="text" class="form-control page-description" id="chooseYourStateTitle" name="chooseYourStateTitle" 
	                                        value="${savedService.chooseYourStateTitle}">
	                                    </div>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Enter states</label>
	                                    	<textarea id="selectState" name="selectState" rows="10" cols="100">${savedService.selectState}</textarea>
	                                    </div>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Enter more states</label>
	                                    	<textarea id="selectStateMore" name="selectStateMore" rows="10" cols="100">${savedService.selectStateMore}</textarea>
	                                    </div>
	                                   
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Enter popular services</label>
	                                    	<textarea id="popService" name="popService" rows="10" cols="100">${savedService.popService}</textarea>
	                                    </div>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Enter more popular services</label>
	                                    	<textarea id="polServiceMore" name="polServiceMore" rows="10" cols="100">${savedService.polServiceMore}</textarea>
	                                    </div>
	                                    
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Enter popular blogs</label>
	                                    	<textarea id="blogs" name="blogs" rows="10" cols="100">${savedService.blogs}</textarea>
	                                    </div>
	                                    
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Enter more popular blogs</label>
	                                    	<textarea id="blogsMore" name="blogsMore" rows="10" cols="100">${savedService.blogsMore}</textarea>
	                                    </div>
	                                    
	                        		</div>
	                        		<div class="border-top">
	                        			<div class="card-body">
	                        				<button type="submit" class="btn btn-primary">Update Page</button>
	                        			</div>
	                        		</div>
	                        	</form>
                        	</c:if>
                        </div>
                    </div>
                </div>
            </div>
            <footer class="footer text-center">
                All Rights Reserved by Legalpillers. Designed and Developed by <a href="https://www.legalpillers.com/">Legalpillers</a>.
            </footer>
        </div>
    </div>
    <script src="/resources/admin/assets/libs/jquery/dist/jquery.min.js"></script>
    <script src="/resources/admin/assets/libs/bootstrap/dist/js/bootstrap.bundle.min.js"></script>
    <script src="/resources/admin/assets/libs/perfect-scrollbar/dist/perfect-scrollbar.jquery.min.js"></script>
    <script src="/resources/admin/assets/extra-libs/sparkline/sparkline.js"></script>
    <script src="/resources/admin/dist/js/waves.js"></script>
    <script src="/resources/admin/dist/js/sidebarmenu.js"></script>
    <script src="/resources/admin/dist/js/custom.min.js"></script>
    <script>
    	$( document ).ready(function() {
    		$(".service-name").keyup(function(){
    			var name = $(".service-name").val();
    			var url = name.replace(/\s+/g, '-').toLowerCase();
    			$(".service-url").val(url);
    		})
    		
    		$("#breadcrumb").keyup(function(){
    			var name = $("#breadcrumb").val();
    			var url = name.replace(/^\s+|\s+$|\s+(?=\s)/g, "");
    			$("#breadcrumb").val(url);
    		})
    	})
    </script>
</body>

</html>
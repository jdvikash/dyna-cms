<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib uri = "http://java.sun.com/jsp/jstl/core" prefix = "c" %>
<!DOCTYPE html>
<html dir="ltr" lang="en">

<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <!-- Tell the browser to be responsive to screen width -->
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>LegalPillers - New Service</title>
    <link rel="icon" type="image/png" sizes="16x16" href="/resources/admin/assets/images/favicon.png">
    
    <link href="/resources/admin/dist/css/style.min.css" rel="stylesheet">
    <script src="//cdn.jsdelivr.net/npm/sweetalert2@11"></script>
	<link rel="stylesheet" href="sweetalert2.min.css">
	<style>
		.service-input{
			width:40%;
		}
		.contents{
			background: #fffbfb;
		    padding: 15pt;
		    border: 1px solid #ddd;
		    border-radius: 5pt;
		    box-shadow: 5px 5px 12px #ccc;
		    margin-bottom: 10pt;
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
                                    <li class="breadcrumb-item active" aria-current="page">Add New Service</li>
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
                        	<c:if test="${empty savedService.name}">
	                        	<form class="form-horizontal" method="post" action="/services/save">
	                        		<input type="hidden" name="service" value="${id }" />
	                        		<div class="card-body">
	                        			<c:if test="${not empty message}">
	                        				<p class="card-title alert alert-danger">
		                        				<span style="font-size: 15pt;font-weight: bold;">Failed to create service page, Please try again.</span>
		                        				<br/>
		                        				<span style="font-size: 10pt;font-style: italic;">${reason}</span>
	                        				</p>
	                        			</c:if>
	                        			<h4 class="card-title">Add new page/service</h4>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Name</label>
	                                        <input type="text" class="form-control service-name" id="name" name="name" placeholder="Please enter name" autofocus required/>
	                                    </div>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label" title="can start with services/,consultation/,business-registrations/,taxation/,gst/,compliances/,licenses/,ipr/">URL </label>
	                                        <input type="text" class="form-control service-url" id="name" name="url" placeholder="Please enter URL without whitespace" autofocus required>
	                                    </div>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label" title="It will render on breadcrumb path of the page">Service category</label>
	                                        <input type="text" class="form-control" id="name" name="breadcrumb" placeholder="Please enter category of the service">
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
	                                    <hr>
	                                    
	                                    <h4 class="card-title">Add meta data of service page</h4>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Page Title</label>
	                                        <input type="text" class="form-control page-title" id="pageTitle" name="pageTitle" placeholder="Please enter title of the page/service"/>
	                                    </div>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Page Description</label>
	                                        <input type="text" class="form-control page-description" id="pageDescription" name="pageDescription" placeholder="Please enter description of the page">
	                                    </div>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Page Schema</label>
	                                    	<textarea id="page-schema" name="pageSchema" rows="10" cols="100"></textarea>
	                                    </div>
	                                    
	                                    <hr>
	                                    <h4 class="card-title">Add page welcome title/message</h4>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Lead Heading</label>
	                                        <input type="text" class="form-control page-title" id="leadHeading" name="leadHeading" placeholder="Please enter lead heading, it will available on page banner"/>
	                                    </div>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Bold Heading</label>
	                                        <input type="text" class="form-control page-description" id="boldHeading" name="boldHeading" placeholder="Please enter bold heading, it will available on page banner">
	                                    </div>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Sub Heading</label>
	                                        <input type="text" class="form-control page-title" id="subHeading" name="subHeading" placeholder="Please enter sub heading, it will available on page banner"/>
	                                    </div>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Header left items</label>
	                                        <input type="text" class="form-control page-description" id="leftItems" name="leftItems" placeholder="Please enter description of the page">
	                                    </div>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Header right items</label>
	                                        <input type="text" class="form-control page-description" id="rightItems" name="rightItems" placeholder="Please enter description of the page">
	                                    </div>
	                                    
	                                    <hr>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Youtube link id</label>
	                                        <input type="text" class="form-control page-description" id="youtubeId" name="youtubeId" placeholder="Please enter youtube video link id">
	                                    </div>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Choose your city service title</label>
	                                        <input type="text" class="form-control page-description" id="chooseYourCityTitle" name="chooseYourCityTitle" placeholder="Ex: Online Company Registration Customised by City">
	                                    </div>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Enter cities</label>
	                                    	<textarea id="selectCity" placeholder="Use HTML format to embed html content" name="selectCity" rows="10" cols="100"></textarea>
	                                    </div>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Enter more cities</label>
	                                    	<textarea id="selectCityMore" placeholder="Use HTML format to embed html content" name="selectCityMore" rows="10" cols="100"></textarea>
	                                    </div>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Choose your state service title</label>
	                                        <input type="text" class="form-control page-description" id="chooseYourStateTitle" name="chooseYourStateTitle" placeholder="Ex: Online Company Registration Customised by State">
	                                    </div>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Enter states</label>
	                                    	<textarea id="selectState" placeholder="Use HTML format to embed html content" name="selectState" rows="10" cols="100"></textarea>
	                                    </div>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Enter more states</label>
	                                    	<textarea id="selectStateMore" placeholder="Use HTML format to embed html content" name="selectStateMore" rows="10" cols="100"></textarea>
	                                    </div>
	                                   
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Enter popular services</label>
	                                    	<textarea id="popService" placeholder="Use HTML format to embed html content" name="popService" rows="10" cols="100"></textarea>
	                                    </div>
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Enter more popular services</label>
	                                    	<textarea id="polServiceMore" placeholder="Use HTML format to embed html content" name="polServiceMore" rows="10" cols="100"></textarea>
	                                    </div>
	                                    
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Enter popular blogs</label>
	                                    	<textarea id="blogs" placeholder="Use HTML format to embed html content" name="blogs" rows="10" cols="100"></textarea>
	                                    </div>
	                                    
	                                    <div class="form-group mt-2 service-input">
	                                        <label for="fname" class="text-end control-label col-form-label">Enter more popular blogs</label>
	                                    	<textarea id="blogsMore" placeholder="Use HTML format to embed html content" name="blogsMore" rows="10" cols="100"></textarea>
	                                    </div>
	                                    
	                        		</div>
	                        		<div class="border-top">
	                        			<div class="card-body">
	                        				<button type="submit" class="btn btn-primary">Create Page</button>
	                        			</div>
	                        		</div>
	                        	</form>
                        	</c:if>
                        	
                        	<c:if test="${not empty savedService.name}">
	                        	<h4 class="card-title alert alert-success">Service page created successfully</h4>
	                        	<table style="margin:15pt">
	                        		<tr style="border-bottom: 1px solid grey"><td>ID</td><td>Name</td><td>URL</td></tr>
	                        		<tr><td>${savedService.id} </td><td>${savedService.description}</td><td><a target="_blank" href="/${savedService.name}">${savedService.name}</a> </td></tr>
	                        	</table>
	                        	<hr>
	                        	
	                        	<table style="margin:15pt">
	                        		<tr style="border-bottom: 1px solid grey"><td>Action</td><td>Name</td><td>Title</td><td>Content</td></tr>
	                        		<c:forEach var="item" items="${ saveServiceOptions }" varStatus="status">
		                        		<tr class="${status.count}" style="border-bottom: 1px solid grey">
		                        			<td><span onclick="return showDeleteAlert(${item.id},${status.count});"><i class="fas fa-trash-alt w-30px mt-1"></i></span> </td>
			                        		<td>${item.name} </td>
			                        		<td>${item.serviceOptionContentTitle}</td>
			                        		<td><span title="${ item.serviceOptionContent}">Hover here to see content</span> </td>
		                        		</tr>
	                        		</c:forEach>
	                        	</table>
	                        	<div class="card">
	                        		<div class="card-body contents">
			                        	<h5 class="card-title">Add Service Option/Contents</h5>
			                        	<form class="form-horizontal" method="post" action="/services/addServiceOptions">
			                        		<input type="hidden" name="serviceId" value="${savedService.id}" />
			                        		<div class="card-body">
			                        			<div class="form-group mt-2 service-input">
			                                        <label for="fname" class="text-end control-label col-form-label">Service option name:</label>
			                                        <input type="text" class="form-control" id="service-option" name="serviceOptionName" placeholder="Please enter service option name" autofocus required/>
			                                    </div>
			                                    <div class="form-group mt-2 service-input">
			                                        <label for="fname" class="text-end control-label col-form-label">Service option name:</label>
			                                        <input type="text" class="form-control" id="service-option-content-title" name="serviceOptionContentTitle" placeholder="Please enter service option content title" autofocus required/>
			                                    </div>
			                                    <div class="form-group mt-2 service-input">
			                                        <label for="fname" class="text-end control-label col-form-label">Service option content</label>
			                                    	<textarea id="serviceOptionContent" placeholder="Use HTML format to embed html content" name="serviceOptionContent" rows="10" cols="100"></textarea>
			                                    </div>
			                        		</div>
			                        		<div class="border-top">
			                        			<div class="card-body">
			                        				<button type="submit" class="btn btn-primary">Save Service Option</button>
			                        			</div>
			                        		</div>
			                        	</form>
		                        	</div>
	                        	</div>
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
    		
    		$(".service-url").keyup(function(){
    			var name = $(".service-url").val();
    			var url = name.replace(/^\s+|\s+$|\s+(?=\s)/g, "");
    			$(".service-url").val(url);
    		})
    	})
    	function showDeleteAlert(id,rowId){
			Swal.fire({
				title:"Do you want to delete?",
				text: "You won't be able to revert this!",
				icon: 'warning',
	  		 	showCancelButton:!0,
	  		 	confirmButtonColor:"#3085d6",
	  		 	confirmButtonText:"Yes!!",
	  		}).then((result) => {
			  	if (result.isConfirmed) {
			  		$.ajax({url: "/services/deleteServiceOption/"+id, 
			  			success: function(result){
			  				$("."+rowId).remove();
			  			}
			  		});
			  		
			  	}
	  		});
			//$(this).closest('tr').remove();
		}
    </script>
</body>

</html>
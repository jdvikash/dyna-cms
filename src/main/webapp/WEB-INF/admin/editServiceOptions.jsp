<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib uri = "http://java.sun.com/jsp/jstl/core" prefix = "c" %>
<!DOCTYPE html>
<html dir="ltr" lang="en">

<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>LegalPillers - Edit Service Options/Contents</title>
    <link rel="icon" type="image/png" sizes="16x16" href="/resources/admin/assets/images/favicon.png">
    <link href="/resources/admin/assets/libs/datatables.net-bs4/css/dataTables.bootstrap4.css" rel="stylesheet">
    <link href="/resources/admin/dist/css/style.min.css" rel="stylesheet">
	<link href="/resources/admin/dist/css/style.min.css" rel="stylesheet">
    <script src="//cdn.jsdelivr.net/npm/sweetalert2@11"></script>
	<link rel="stylesheet" href="sweetalert2.min.css">
	<style>
		.contents{
			background: #fffbfb;
		    padding: 15pt;
		    border: 1px solid #ddd;
		    border-radius: 5pt;
		    box-shadow: 5px 5px 12px #ccc;
		    margin-bottom: 10pt;
	    }
	    .new-option,.edit-option{
	    	background: green;
	    	font-weight: bold;
	    	color: #fff;
	    	margin-bottom: 10pt;
	    }
	    .new-option:hover,.edit-option:hover{
	    	color: #fff;
	    }
	</style>
	<script src="/resources/admin/assets/libs/jquery/dist/jquery.min.js"></script>
    <script src="/resources/admin/assets/libs/bootstrap/dist/js/bootstrap.bundle.min.js"></script>
    <script src="/resources/admin/assets/libs/perfect-scrollbar/dist/perfect-scrollbar.jquery.min.js"></script>
    <script src="/resources/admin/assets/extra-libs/sparkline/sparkline.js"></script>
    <script src="/resources/admin/dist/js/waves.js"></script>
    <script src="/resources/admin/dist/js/sidebarmenu.js"></script>
    <script src="/resources/admin/dist/js/custom.min.js"></script>
    <script>
    	$( document ).ready(function() {
    		$(".new-option").click(function(){
    			$(".edit-option-card").hide();
    			$(".add-option-card").show();
    		})
    		$(".edit-option").click(function(){
    			$(".edit-option-card").show();
    			$(".add-option-card").hide();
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
			  				$(".contents-"+rowId).remove();
			  			}
			  		});
			  		
			  	}
	  		});
		}
    </script>
</head>

<body>
    <div id="main-wrapper" data-layout="vertical" data-navbarbg="skin5" data-sidebartype="full"
        data-sidebar-position="absolute" data-header-position="absolute" data-boxed-layout="full">
        <jsp:include page="header.jsp" />
        <jsp:include page="sidebar.jsp" />
        <div class="page-wrapper">
            <div class="page-breadcrumb">
                <div class="row">
                    <div class="col-12 d-flex no-block align-items-center">
                        <h4 class="page-title">LegalPillers</h4>
                    </div>
                </div>
            </div>
            <div class="container-fluid">
                <div class="row">
                    <div class="col-12">
                        <div class="card edit-option-card">
                            <div class="card-body">
                                <table><tr><td style="width: 88.9%;"><h5 class="card-title">Update Service Options/Contents</h5></td><td>
                                <button class="btn new-option">Add new option</button></td></tr></table>
								<c:forEach var="item" items="${ serviceOptions }" varStatus="status">
		                        	<div class="contents contents-${status.count}">
		                        	<c:if test="${not empty message && serviceOtionId eq item.id}">
		                        		<h4 class="card-title alert alert-success">${message }</h4>
		                        	</c:if>
		                        		<table>
			                        		<tr>
				                        		<td style="width: 98%"><h4 class="card-title">Service Option <b>(${item.name})</b> </h4></td>
				                        		<td>
				                        			<span title="Click here to delete this option" onclick="return showDeleteAlert(${item.id},${status.count});">
				                        			<i class="fas fa-trash-alt w-30px mt-1"></i></span>
				                        		</td>
			                        		</tr>
		                        		</table>
			                        	<form class="form-horizontal" method="post" action="/services/updateServiceOption">
		                        			<input type="hidden" name="serviceOptionId" value="${item.id }" />
			                        		<div class="form-group mt-2 service-input">
		                                        <label for="name" class="text-end control-label col-form-label">Option Name</label>
		                                        <input style="width:45%" type="text" class="form-control service-name" id="name" name="serviceOptionName" value="${item.name}" required/>
		                                    </div>
		                                    <div class="form-group mt-2 service-input">
		                                        <label for="serviceOptionContentTitle" class="text-end control-label col-form-label">Service Option Content Title</label>
		                                        <input style="width:45%" type="text" class="form-control service-name" 
		                                        id="serviceOptionContentTitle" name="serviceOptionContentTitle" value="${item.serviceOptionContentTitle}" required/>
		                                    </div>
		                                    
		                                    <div class="form-group mt-2 service-input">
		                                        <label for="serviceOptionContent${item.id }" class="text-end control-label col-form-label">Service Option Content</label><br/>
		                                    	<textarea id="serviceOptionContent${item.id }" name="serviceOptionContent" rows="10" cols="100">${ item.serviceOptionContent}</textarea>
		                                    </div>
		                                    
		                        			<div class="card-body">
		                        				<button type="submit" class="btn btn-primary">Update</button>
		                        			</div>
			                        	</form>
		                        	</div>
                        		</c:forEach>
                            </div>
                        </div>
                        <div class="card add-option-card" style="display:none">
                           	<div class="card-body">
                           		<table><tr><td style="width: 86.1%;"><h5 class="card-title">Add another Service Options/Contents</h5></td><td>
	                           		<button class="btn edit-option">Edit previous options</button></td></tr></table>
	                           		
                           		<div class="contents">
	                           		<form class="form-horizontal" method="post" action="/services/addServiceOptions">
		                        		<input type="hidden" name="serviceId" value="${savedService.id}" />
		                        		<input type="hidden" name="addNew" value="true" />
		                        		<div class="card-body">
		                        			<div class="form-group mt-2 service-input">
		                                        <label for="fname" class="text-end control-label col-form-label">Service option name:</label>
		                                        <input type="text" style="width:45%" class="form-control" id="service-option" name="serviceOptionName" placeholder="Please enter service option name" autofocus required/>
		                                    </div>
		                                    <div class="form-group mt-2 service-input">
		                                        <label for="fname" class="text-end control-label col-form-label">Service option name:</label>
		                                        <input type="text" style="width:45%" class="form-control" id="service-option-content-title" name="serviceOptionContentTitle" placeholder="Please enter service option content title" autofocus required/>
		                                    </div>
		                                    <div class="form-group mt-2 service-input">
		                                        <label for="fname" class="text-end control-label col-form-label">Service option content</label><br/>
		                                    	<textarea id="serviceOptionContent" placeholder="Use HTML format to embed html content" name="serviceOptionContent" rows="10" cols="100"></textarea>
		                                    </div>
		                        		</div>
		                        		<div class="border-top">
		                        			<div class="card-body">
		                        				<button type="submit" class="btn btn-primary">Add Service Options/Contents</button>
		                        			</div>
		                        		</div>
		                        	</form>
		                        </div>	
                              </div>
                           </div>
                    </div>
                </div>
            </div>
           <footer class="footer text-center">
                All Rights Reserved by Legalpillers. Designed and Developed by <a
                    href="https://www.legalpillers.com/">Legalpillers</a>.
            </footer>
        </div>
    </div>

</body>

</html>
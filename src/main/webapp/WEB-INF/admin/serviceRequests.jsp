<!DOCTYPE html>
<html dir="ltr" lang="en">

<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <!-- Tell the browser to be responsive to screen width -->
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="keywords" content="wrappixel, admin dashboard, html css dashboard, web dashboard, bootstrap 5 admin, bootstrap 5, css3 dashboard, bootstrap 5 dashboard, Matrix lite admin bootstrap 5 dashboard, frontend, responsive bootstrap 5 admin template, Matrix admin lite design, Matrix admin lite dashboard bootstrap 5 dashboard template">
    <meta name="description" content="Matrix Admin Lite Free Version is powerful and clean admin dashboard template, inpired from Bootstrap Framework">
    <meta name="robots" content="noindex,nofollow">
    <title>Legalpillers - Admin Panel</title>
    <!-- Favicon icon -->
    <link rel="icon" type="image/png" sizes="16x16" href="/resources/admin/assets/images/favicon.png">
    
    <!-- Custom CSS -->
    <link href="/resources/admin/assets/libs/datatables.net-bs4/css/dataTables.bootstrap4.css" rel="stylesheet">
    
    <!-- Custom CSS -->
    <link href="/resources/admin/dist/css/style.min.css" rel="stylesheet">

	<script src="//cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>

<body>
    <jsp:include page="preloader.jsp" />
    
    <!-- ============================================================== -->
    <!-- Main wrapper - style you can find in pages.scss -->
    <!-- ============================================================== -->
    <div id="main-wrapper" data-layout="vertical" data-navbarbg="skin5" data-sidebartype="full"
        data-sidebar-position="absolute" data-header-position="absolute" data-boxed-layout="full">
        
        <jsp:include page="header.jsp" />
        
        <jsp:include page="sidebar.jsp" />
        
        <!-- ============================================================== -->
        <!-- Page wrapper  -->
        <!-- ============================================================== -->
        <div class="page-wrapper">
            <!-- ============================================================== -->
            <!-- Bread crumb and right sidebar toggle -->
            <!-- ============================================================== -->
            <div class="page-breadcrumb">
                <div class="row">
                    <div class="col-12 d-flex no-block align-items-center">
                        <h4 class="page-title">Legalpillers</h4>
                        <div class="ms-auto text-end">
                            <nav aria-label="breadcrumb">
                                <ol class="breadcrumb">
                                    <li class="breadcrumb-item"><a href="#">Home</a></li>
                                    <li class="breadcrumb-item active" aria-current="page">Service Requests</li>
                                </ol>
                            </nav>
                        </div>
                    </div>
                </div>
            </div>
            <!-- ============================================================== -->
            <!-- End Bread crumb and right sidebar toggle -->
            <!-- ============================================================== -->
            <!-- ============================================================== -->
            <!-- Container fluid  -->
            <!-- ============================================================== -->
            <div class="container-fluid">
                <!-- ============================================================== -->
                <!-- Start Page Content -->
                <!-- ============================================================== -->
                <div class="row">
                    <div class="col-12">
                        
                        <div class="card">
                            <div class="card-body">
                                <h5 class="card-title">Export all Service Requests   
                                <a style="color:#3e5569;cursor: pointer;" onclick="return downloadExcel();"  title="Export As Excel">
                                	<i class="fas fa-file-excel" style="color: #15bc8a;"></i>
                                </a>
                                </h5>
                                 <% if ( request.getAttribute("message") != null && !request.getAttribute("message").toString().equalsIgnoreCase("")) { %>
									<div class="alert alert-warning alert-dismissible fade show">
                                    <button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>${message} </div> 
								<% } %>
								<% if ( request.getAttribute("error") != null) { %> 
									<div class="alert alert-warning alert-dismissible fade show">
                                    <button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button> ${error} </div> 
								<% } %>
                                
                                <%-- <a href="/services/add" class="btn btn-primary">Add</a> --%>
                                </div>
                                <hr>
                                
                                <div class="table-responsive">
                                    <table id="zero_config" class="table table-hover table-bordered">
                                        <thead class="thead-light">
                                            <tr>
                                                <th>#</th>
                                                <th>Action</th>
                                                <th>Name</th>
                                                <th>Email</th>
                                                <th>Mobile</th>
                                                <th>Service</th>
                                                <th>Entry Date</th>
                                                <th>URL</th>
                                                <th>Source URL</th>
                                                <th>User IP</th>
                                                <th>User</th>
                                                <th>Entry Id</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            
                                        </tbody>
                                        <tfoot>
                                            <tr>
                                                <th>#</th>
                                                <th>Action</th>
                                                <th>Name</th>
                                                <th>Email</th>
                                                <th>Mobile</th>
                                                <th>Service</th>
                                                <th>Entry Date</th>
                                                <th>URL</th>
                                                <th>Source URL</th>
                                                <th>User IP</th>
                                                <th>User</th>
                                                <th>Entry Id</th>
                                            </tr>
                                        </tfoot>
                                    </table>
                                </div>

                            
                        </div>
                    </div>
                </div>
                <!-- ============================================================== -->
                <!-- End PAge Content -->
                <!-- ============================================================== -->
                <!-- ============================================================== -->
                <!-- Right sidebar -->
                <!-- ============================================================== -->
                <!-- .right-sidebar -->
                <!-- ============================================================== -->
                <!-- End Right sidebar -->
                <!-- ============================================================== -->
            </div>
            <!-- ============================================================== -->
            <!-- End Container fluid  -->
            <!-- ============================================================== -->
            <!-- ============================================================== -->
            <!-- footer -->
            <!-- ============================================================== -->
            <footer class="footer text-center">
                All Rights Reserved by Legalpillers. Designed and Developed by <a
                    href="https://www.legalpillers.com/">Legalpillers</a>.
            </footer>
            <!-- ============================================================== -->
            <!-- End footer -->
            <!-- ============================================================== -->
        </div>
        <!-- ============================================================== -->
        <!-- End Page wrapper  -->
        <!-- ============================================================== -->
    </div>
    <!-- ============================================================== -->
    <!-- End Wrapper -->
    <!-- ============================================================== -->
    <!-- ============================================================== -->
    <!-- All Jquery -->
    <!-- ============================================================== -->
    <script src="/resources/admin/assets/libs/jquery/dist/jquery.min.js"></script>
    <!-- Bootstrap tether Core JavaScript -->
    <script src="/resources/admin/assets/libs/bootstrap/dist/js/bootstrap.bundle.min.js"></script>
    <!-- slimscrollbar scrollbar JavaScript -->
    <script src="/resources/admin/assets/libs/perfect-scrollbar/dist/perfect-scrollbar.jquery.min.js"></script>
    <script src="/resources/admin/assets/extra-libs/sparkline/sparkline.js"></script>
    <!-- Wave Effects -->
    <script src="/resources/admin/dist/js/waves.js"></script>
    <!--Menu sidebar -->
    <script src="/resources/admin/dist/js/sidebarmenu.js"></script>
    <!--Custom JavaScript -->
    <script src="/resources/admin/dist/js/custom.min.js"></script>
    <!-- this page js -->
    <script src="/resources/admin/assets/extra-libs/DataTables/datatables.min.js"></script>
    
    <script src="/resources/moment/moment.min.js"></script>
	<script src="/resources/moment/moment-timezone-with-data.min.js"></script>
    
    <script>
	    $( document ).ready(function() {
	    	if(localStorage.getItem('username') == null  || localStorage.getItem('username') == ""){
	    		$("#main-wrapper").hide();
	        	window.location.replace("/admin/");
	        }	
	    	if(localStorage.getItem('role') != 0){
	    		$(".service-req").hide();
	    		window.location.replace("/admin/services");
	        }
	    });
	    
		function showDeleteAlert(id){
			Swal.fire({
				title:"Do you want to delete?",
				text: "You won't be able to revert this!",
				icon: 'warning',
	  		 	showCancelButton:!0,
	  		 	confirmButtonColor:"#3085d6",
	  		 	confirmButtonText:"Yes!!",
	  		}).then((result) => {
			  	if (result.isConfirmed) {
			  		$.ajax({url: "/admin/deleteServiceRequest/"+id, 
			  			success: function(result){
			  				window.location = "/admin/serviceRequests";
			  			}
			  		});
			  	}
	  		});
			$(this).closest('tr').remove();
		}
		
		var timezone;
			
		$(function() {
			timezone = Intl.DateTimeFormat().resolvedOptions().timeZone;
			viewDataOnLoad();
			$('[data-toggle="tooltip"]').tooltip();
		});
		
	function viewDataOnLoad() {
		/****************************************
         *       Basic Table                   *
         ****************************************/
	    $('#zero_config').DataTable({
	        "processing": true,
	        "serverSide": true,
	        //"pagingType": "full_numbers",
	        "order": [[ 5, "desc" ]],
	        "ajax": {
	        	"url": "/serviceRequests/getAllPagination",
	            "type": "POST",
	            "dataType": "json",
	            "contentType": "application/json",
	            "data": function (d) {
	            	//d.orgId = orgId;
	                return JSON.stringify(d);
	            }
	        },
	        "columns": [
	        	{	
	        		sorting : false,
					"render": function ( data, type, full, meta ) {
						return meta.row + meta.settings._iDisplayStart + 1;
					}
	           	},
	           	{"data": "action", "sorting" : false,
	           		"render": function (data, type, full, meta) {
	           			return '<a style="color:#3e5569" onclick="return showDeleteAlert('+ full.id +');" data-toggle="tooltip" data-placement="top" title="Delete"><i class="fas fa-trash-alt w-30px mt-1"></i></a>';
	           		}
	           	},
	           	{"data": "name"},
	           	{"data": "email"},
	           	{"data": "mobile"},
	           	{"data": "service.name"},
	           	{"data": "creationDate",
	           		"render": function (data, type, full, meta) {
	        			return moment.tz(data, timezone).format("YYYY-MM-DD HH:mm:ss");
	           		}
	           	},
	        	{"data": "url"},
	        	{"data": "sourceUrl"},
	        	{"data": "userIp"},
	        	{"data": "user"},
	        	{"data": "entryId"}
	            
	            /*{"data": "alarmDate",
	           		"render": function (data, type, full, meta) {
	        			return moment.tz(data, timezone).format("YYYY-MM-DD HH:mm:ss");
	           		}
	           	}, */
	           	
		       ]
		   }); 
		}
		
		function showAlertDelete() {
			Swal.fire({
				title:"Do you want to delete?",
				text: "You won't be able to revert this!",
				icon: 'warning',
	  		 	showCancelButton:!0,
	  		 	confirmButtonColor:"#3085d6",
	  		 	confirmButtonText:"Yes!!",
	  		 	//closeOnConfirm:!1
	  		}).then((result) => {
			  	if (result.isConfirmed) {
	  		 		var url="/admin/logout";
	  		 		window.location = url;
			  	}
	  		});
		}
		
		function downloadExcel() {
			Swal.fire({
				title:"Services request",
				text: "All request will be exported as excel",
				icon: 'warning',
	  		 	showCancelButton:!0,
	  		 	confirmButtonColor:"#3085d6",
	  		 	confirmButtonText:"Yes!!",
	  		}).then((result) => {
			  	if (result.isConfirmed) {
	  		 		var url="/admin/downloadExcel";
	  		 		window.location = url;
			  	}
	  		});
		}
    </script>

</body>

</html>
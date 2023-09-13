<!DOCTYPE html>
<html dir="ltr" lang="en">

<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <!-- Tell the browser to be responsive to screen width -->
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Legalpillers - Services</title>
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
                                    <li class="breadcrumb-item active" aria-current="page">Services</li>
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
                                <h5 class="card-title">Services</h5>
                                
                                 <% if ( request.getAttribute("message") != null && !request.getAttribute("message").toString().equalsIgnoreCase("")) { %>
									<div class="alert alert-warning alert-dismissible fade show">
                                    <button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>${message} </div> 
								<% } %>
								<% if ( request.getAttribute("error") != null) { %> 
									<div class="alert alert-warning alert-dismissible fade show">
                                    <button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button> ${error} </div> 
								<% } %>
                                
                                <a href="/services/add" class="btn btn-primary">Add new page/service</a>
                                <button onclick="return showAlertBackup();"class="btn btn-primary" 
                                	title="It will take database backup and share with given email">Take a backup
                                </button>
                                
                                <br/><span style="font-weight: bold;color: black;" id="back-up-status"></span>
                                <hr>
                                
                                <div class="table-responsive">
                                    <table id="zero_config" class="table table-hover table-bordered">
                                        <thead class="thead-light">
                                            <tr>
                                                <th>#</th>
                                                <th>Name</th>
                                                <th>Creation Date</th>
                                                <th>Active</th>
                                                <th>Page Type</th>
                                                <th>Action</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            
                                        </tbody>
                                        <tfoot>
                                            <tr>
                                                <th>#</th>
                                                <th>Name</th>
                                                <th>Creation Date</th>
                                                <th>Active</th>
                                                <th>Page Type</th>
                                                <th>Action</th>
                                            </tr>
                                        </tfoot>
                                    </table>
                                </div>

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
	        }
	    });
		
	    function showDeleteAlert(id){
			// swal("hello..."+url);
			 swal({
				 title:"Are you sure to disable ?",
				 text:"You will not be able to recover this data!!",
				 type:"warning",showCancelButton:!0,confirmButtonColor:"#DD6B55",confirmButtonText:"Yes, disable it !!",closeOnConfirm:!1
				 },function(){
				 var url="/user/disable/"+id;
				 window.location = url;
				 });
		 }
		
		// var orgId = 0;
		/* if ($.fn.dataTable.isDataTable('#zero_config')) {
	       	$('#zero_config').dataTable().fnDestroy();
	   	}  */
		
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
	        "order": [[ 3, "desc" ]],
	        "ajax": {
	        	"url": "/services/getAllPagination",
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
	           	/* {"data": "name"}, */
	           	{"data": "name", "sorting" : false,
	           		"render": function (data, type, full, meta) {
	           			
	           			if (full.typeOfPage.indexOf("dynamic")==0) {
		        			return '<a target="_blank" href="/'+ full.name+'">'+full.name+'</a>';
	           			}else{
	           				return '<a target="_blank" href="/services/'+ full.name+'">'+full.name+'</a>';
	           			}
	           		}
	           	},
	           	{"data": "creationDate",
	           		"render": function (data, type, full, meta) {
	        			return moment.tz(data, timezone).format("YYYY-MM-DD HH:mm:ss");
	           		} 
	           	},
	        	{"data": "active"},
	        	{"data": "typeOfPage"},
	            {"data": "action", "sorting" : false,
	           		"render": function (data, type, full, meta) {
	           			if (full.typeOfPage.indexOf("dynamic")==0) {
		        			return '<a href="/services/edit/'+ full.id +'">'+
		        			'<i class="fas fa-pencil-alt w-30px mt-1"></i>Edit Service Page</a><br/>'+
		        			'<a href="/services/editServiceOption/'+ full.id +'">'+
		        			'<i class="fas fa-pencil-alt w-30px mt-1"></i>Edit Service Options/Content</a> '
	           			}else{
	           				return 'N/A';
	           			}
	           		}
	           	}
	        	
	            /*
	            {"data": "action", "sorting" : false,
	           		"render": function (data, type, full, meta) {
	           			if (full.typeOfPage.indexOf("dynamic")==0) {
		        			return '<a href="#!" onclick="return showAlertDelete('+ full.id +');">'+
		        			'<i class="fas fa-trash-alt w-30px mt-1"></i>Delete Page</a><br/>'+
		        			'<a href="/services/edit/'+ full.id +'">'+
		        			'<i class="fas fa-pencil-alt w-30px mt-1"></i>Edit Page</a><br/>'+
		        			'<a href="/services/edit/'+ full.id +'">'+
		        			'<i class="fas fa-pencil-alt w-30px mt-1"></i>Edit Service Options/Content</a> '
	           			}else{
	           				return 'N/A';
	           			}
	           		}
	           	}
	            
	            {"data": "alarmDate",
	           		"render": function (data, type, full, meta) {
	        			return moment.tz(data, timezone).format("YYYY-MM-DD HH:mm:ss");
	           		}
	           	}, */
	           	
		       ]
		   }); 
		}
		
		function showAlertBackup() {
			Swal.fire({
				title:"Do you want to take Database backup?",
				text: "It will help you to restore your system in future",
				icon: 'warning',
	  		 	showCancelButton:!0,
	  		 	confirmButtonColor:"#3085d6",
	  		 	confirmButtonText:"Yes!!",
	  		}).then((result) => {
			  		if (result.isConfirmed) {
		  		 		$.ajax({url: "/api/db-backup", success: function(result){
		  		 		    $("#back-up-status").html(result);
		  		 		}});
			  		}
	  		});
		}
		
		function showAlertDelete(id) {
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
	  		 		var url="/admin/deletePage/"+id;
	  		 		window.location = url;
			  		}
	  		});
		}
    </script>

</body>

</html>
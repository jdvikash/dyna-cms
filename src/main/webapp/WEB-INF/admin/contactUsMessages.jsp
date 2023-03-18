<!DOCTYPE html>
<html dir="ltr" lang="en">

<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="keywords" content="wrappixel, admin dashboard, html css dashboard, web dashboard, bootstrap 5 admin, bootstrap 5, css3 dashboard, bootstrap 5 dashboard, Matrix lite admin bootstrap 5 dashboard, frontend, responsive bootstrap 5 admin template, Matrix admin lite design, Matrix admin lite dashboard bootstrap 5 dashboard template">
    <meta name="description" content="Matrix Admin Lite Free Version is powerful and clean admin dashboard template, inpired from Bootstrap Framework">
    <meta name="robots" content="noindex,nofollow">
    <title>Legalpillers - Admin Panel</title>
    <link rel="icon" type="image/png" sizes="16x16" href="/resources/admin/assets/images/favicon.png">
    <link href="/resources/admin/assets/libs/datatables.net-bs4/css/dataTables.bootstrap4.css" rel="stylesheet">
    <link href="/resources/admin/dist/css/style.min.css" rel="stylesheet">

	<script src="//cdn.jsdelivr.net/npm/sweetalert2@11"></script>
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
                                    <li class="breadcrumb-item"><a href="#">Home</a></li>
                                    <li class="breadcrumb-item active" aria-current="page">Contact Us Queries</li>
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
                            <div class="card-body">
                            <h5 class="card-title">Queries (Contact Us)</h5>
                            
                            </div>
                            <hr>
                                
                            <div class="table-responsive">
                                <table id="zero_config" class="table table-hover table-bordered">
                                    <thead class="thead-light">
                                        <tr>
                                            <th>#</th>
                                            <th>First Name</th>
                                            <th>Last Name</th>
                                            <th>Email</th>
                                            <th>Department</th>
                                            <th>Message</th>
                                            <th>Entry Date</th>
                                            <th class="user">User</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        
                                    </tbody>
                                </table>
                            </div>                            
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
		$('#zero_config').dataTable().fnDestroy();
	   	
	   	var timezone;
		$(function() {
			timezone = Intl.DateTimeFormat().resolvedOptions().timeZone;
			viewDataOnLoad();
			$('[data-toggle="tooltip"]').tooltip();
		});
		
		function viewDataOnLoad() {
			$('#zero_config').DataTable({
				"bFilter": false,
		        "processing": true,
		        "serverSide": true,
		        "order": [[ 5, "desc" ]],
		        "ajax": {
		        	"url": "/services/getAllContactUsMessages",
		            "type": "POST",
		            "dataType": "json",
		            "contentType": "application/json",
		            "data": function (d) {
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
		           	{"data": "firstName"},
		           	{"data": "lastName"},
		           	{"data": "email"},
		           	{"data": "department"},
		           	{"data": "message"},
		           	{"data": "createdOn"},
		        	{"data": "message"}
			       ]
		   }); 
		}
	</script>
	<style>
		th.user {
		    display: none !important;
		}
		tr td:last-child{
			display: none !important;
		}
	</style>	

</body>

</html>
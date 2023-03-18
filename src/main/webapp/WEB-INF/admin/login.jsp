<!DOCTYPE html>
<html dir="ltr">

<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <!-- Tell the browser to be responsive to screen width -->
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="keywords" content="wrappixel, admin dashboard, html css dashboard, web dashboard, bootstrap 5 admin, bootstrap 5, css3 dashboard, bootstrap 5 dashboard, Matrix lite admin bootstrap 5 dashboard, frontend, responsive bootstrap 5 admin template, Matrix admin lite design, Matrix admin lite dashboard bootstrap 5 dashboard template">
    <meta name="description" content="Matrix Admin Lite Free Version is powerful and clean admin dashboard template, inpired from Bootstrap Framework">
    <meta name="robots" content="noindex,nofollow">
    <title>LegalPillers Admin</title>
    <!-- Favicon icon -->
   <link rel="icon" type="image/png" sizes="16x16" href="/resources/admin/assets/images/favicon.png">
    <!-- Custom CSS -->
    <link href="/resources/admin/dist/css/style.min.css" rel="stylesheet">
    <!-- HTML5 Shim and Respond.js IE8 support of HTML5 elements and media queries -->
    <!-- WARNING: Respond.js doesn't work if you view the page via file:// -->
    <!--[if lt IE 9]>
    <script src="https://oss.maxcdn.com/libs/html5shiv/3.7.0/html5shiv.js"></script>
    <script src="https://oss.maxcdn.com/libs/respond.js/1.4.2/respond.min.js"></script>
<![endif]-->

<style>
	.login{
		background-image:url("/resources/assets/img/Slider_BG.jpg");
	}
</style>
</head>

<body class="login">
	<%
	String userName = "";
	int roleType = 1;
	if(request.getAttribute("username")!=null)
		userName = (String) request.getAttribute("username");
	
	if(request.getAttribute("role_type") !=null )
		roleType = (Integer) request.getAttribute("role_type");
	
	System.out.println("login.jsp username ["+userName+"] having role type:["+roleType+"]");
	%>
	
    <div class="main-wrapper">
        <!-- ============================================================== -->
        <!-- Preloader - style you can find in spinners.css -->
        <!-- ============================================================== -->
        <div class="preloader">
            <div class="lds-ripple">
                <div class="lds-pos"></div>
                <div class="lds-pos"></div>
            </div>
            
        </div>
        <div style="display:none">
        	<div id="username"><%=userName %></div>
            <div id="role"><%=roleType %></div>
        </div>
        <!-- ============================================================== -->
        <!-- Preloader - style you can find in spinners.css -->
        <!-- ============================================================== -->
        <!-- ============================================================== -->
        <!-- Login box.scss -->
        <!-- ============================================================== -->
        <div class="main-wrapper wrapper bg-soft-primary image-wrapper bg-image bg-full">
        <!-- ============================================================== -->
        <!-- Preloader - style you can find in spinners.css -->
        <!-- ============================================================== -->
        <div class="preloader">
            <div class="lds-ripple">
                <div class="lds-pos"></div>
                <div class="lds-pos"></div>
            </div>
        </div>
        <!-- ============================================================== -->
        <!-- Preloader - style you can find in spinners.css -->
        <!-- ============================================================== -->
        <!-- ============================================================== -->
        <!-- Login box.scss -->
        <!-- ============================================================== -->
        <div class="auth-wrapper d-flex no-block justify-content-center align-items-center" style="padding-top: 15%; padding-bottom: 15%;">
            <div class="auth-box  border-secondary">
                <div id="loginform">
                    <div class="text-center pt-3 pb-3">
                        <span class="db"><img src="/resources/assets/img/logo-1.png" alt="logo" /></span>
                    </div>
                    <h4 style="color: #0089c2; text-align: center;">Administrator Login</h4>
                    <% if ( request.getAttribute("message") != null) { %>
						<span class="mt-0 header-title" style="color: #f33e3e;">${message}</span>
					<% } %>
					<% if ( request.getAttribute("error") != null) { %>
						<span class="mt-0 header-title" style="color: #f33e3e;">${error}</span>
					<% } %>
					
                    <form action="/admin/login" class="form-horizontal mt-3" id="loginform" method="POST" onsubmit="return validateForm()">
                    <!-- Form -->
                        <div class="row pb-4">
                            <div class="col-12">
                                <div class="input-group mb-3">
                                    <div class="input-group-prepend">
                                        <span class="input-group-text bg-success text-white h-100" id="basic-addon1"><i class="ti-user"></i></span>
                                    </div>
                                    <input type="text" class="form-control form-control-lg" placeholder="Username" aria-label="Username" aria-describedby="basic-addon1" required
                                     name="username" id="username">
                                </div>
                                <div class="input-group mb-3">
                                    <div class="input-group-prepend">
                                        <span class="input-group-text bg-warning text-white h-100" id="basic-addon2"><i class="ti-pencil"></i></span>
                                    </div>
                                    <input type="password" class="form-control form-control-lg" placeholder="Password" aria-label="Password" aria-describedby="basic-addon1" required
                                     name="password" id="password">
                                </div>
                            </div>
                        </div>
                        <div class="row border-top border-secondary">
                            <div class="col-12">
                                <div class="form-group">
                                    <div class="pt-3">
                                        <button class="btn btn-info" id="to-recover" type="button"><i class="fa fa-lock me-1"></i> Lost password?</button>
                                        <button class="btn btn-success float-end text-white" type="submit">Login</button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
        <!-- ============================================================== -->
        <!-- Login box.scss -->
        <!-- ============================================================== -->
        <!-- ============================================================== -->
        <!-- Page wrapper scss in scafholding.scss -->
        <!-- ============================================================== -->
        <!-- ============================================================== -->
        <!-- Page wrapper scss in scafholding.scss -->
        <!-- ============================================================== -->
        <!-- ============================================================== -->
        <!-- Right Sidebar -->
        <!-- ============================================================== -->
        <!-- ============================================================== -->
        <!-- Right Sidebar -->
        <!-- ============================================================== -->
    </div>
    <!-- ============================================================== -->
    <!-- All Required js -->
    <!-- ============================================================== -->
    
    <script src="/resources/admin/assets/libs/jquery/dist/jquery.min.js"></script>
    <!-- Bootstrap tether Core JavaScript -->
    <script src="/resources/admin/assets/libs/bootstrap/dist/js/bootstrap.bundle.min.js"></script>
    <!-- ============================================================== -->
    <!-- This page plugin js -->
    <!-- ============================================================== -->
    <script>
	    $( document ).ready(function() {
	        if(localStorage.getItem('username') != "" && localStorage.getItem('username') != null){
	        	$(".auth-wrapper").hide();
	        	window.location.replace("/admin/services");
	        }else{
	        	localStorage.setItem('username', $("#username").text());
	        	localStorage.setItem('role', $("#role").text());
	        	if(localStorage.getItem('username') != "" && localStorage.getItem('username') != null){
	        		$(".auth-wrapper").hide();
	        		window.location.replace("/admin/services");
		        }
	        }
	        	
	    });

	    $(".preloader").fadeOut();
	    // ============================================================== 
	    // Login and Recover Password 
	    // ============================================================== 
	    $('#to-recover').on("click", function() {
	        $("#loginform").slideUp();
	        $("#recoverform").fadeIn();
	    });
	    $('#to-login').click(function(){
	        
	        $("#recoverform").hide();
	        $("#loginform").fadeIn();
	    });
    </script>
    
    
    <script>
		function validateForm() {
			if (usernameValidation() && passwordValidation()) {
		    	return true;
			}
		    else {
		    	return false;
		    }
		}
			
		function passwordValidation() {
			var pass = document.getElementById("password").value;
			var name=pass.trim();
			if(name.length == 0){
				document.getElementById("password_error").innerHTML = "Password should not be blank.";
				return false;
			}
			else{
				document.getElementById("password_error").innerHTML = "";
				return true;
			}
		}
		
		function usernameValidation() {
			var pass = document.getElementById("username").value;
			var name=pass.trim();
			if(name.length == 0){
				document.getElementById("username_error").innerHTML = "Username should not be blank.";
				return false;
			}
			else{
				document.getElementById("username_error").innerHTML = "";
				return true;
			}
		}
	</script>

</body>

</html>
<%@ taglib uri = "http://java.sun.com/jsp/jstl/core" prefix = "c" %>

<style>
/* .dropdown-menu{
	box-shadow: 5px 5px 10px #ddd !important;
} */

.new{
	background: #3f78e0;
    padding-left: 10px;
    padding-right: 10px;
    color: #fff;
    border-radius: 5px;
}

@media (max-width: 991.98px){
	.offcanvas-nav {
		background: #a0aac0 !important
	}
	
	button.btn-close.btn-close-white.offcanvas-close.offcanvas-nav-close {
	    display: none;
	}
	
	.dropdown-menu {
		box-shadow: none;
	} 
}
</style>

<!-- <meta name="google-site-verification" content="nFZWRMuuG9Nnj2rbnlr6f--omaOcGDXBc-Tw8KCx7YA" /> -->

<!-- Google Tag Manager (noscript) -->
<noscript>
	<iframe src="https://www.googletagmanager.com/ns.html?id=GTM-MCMX8RW" height="0" width="0" style="display:none;visibility:hidden"></iframe>
</noscript>
<!-- End Google Tag Manager (noscript) -->


<header class="wrapper mb-1">
	<nav class="navbar navbar-expand-lg center-nav transparent navbar-light caret-none">
    	<div class="container flex-lg-row flex-nowrap align-items-center mb-1 mt-1">
        	<div class="navbar-brand w-100">
            	<a href="https://www.legalpillers.com">
              		<img src="/resources/assets/img/logo-1.png" srcset="/resources/assets/img/logo-1.png 2x" alt="" class="w-17"/>
            	</a>
          	</div>
          	<div class="navbar-collapse offcanvas-nav">
            	<div class="offcanvas-header d-lg-none d-xl-none">
              		<a href="https://www.legalpillers.com"><img src="/resources/assets/img/logo-1.png" srcset="/resources/assets/img/logo-1.png 1.3x" alt="" /></a>
              		<button type="button" class="btn-close btn-close-white offcanvas-close offcanvas-nav-close" aria-label="Close"></button>
            	</div>
            	
            	<ul class="navbar-nav">
              		<li class="nav-item"><a class="nav-link">Start a Business</a>
                		<ul class="dropdown-menu mega-menu mega-menu-light">
                  			<li class="mega-menu-content">
                  				<%-- <div class="row gx-0 gx-lg-3">
                  					<div class="col-lg-3">
					               		<ul class="list-unstyled">
					               			<c:forEach var = "service" begin = "1" end = "6" items="${services }">
									         <li class="col"><a class="dropdown-item" target="_blank" href="/services/${service.name}">${service.name }</a></li>
									      </c:forEach>
					               		</ul>
					               	</div>
					               	
					               	<div class="col-lg-3">
					               		<ul class="list-unstyled">
					               			<c:forEach var = "service" begin = "6" end = "12" items="${services }">
									         <li class="col"><a class="dropdown-item" target="_blank" href="/services/${service.name}">${service.name }</a></li>
									      </c:forEach>
					               		</ul>
					               	</div>
					               	<div class="col-lg-3">
					               		<ul class="list-unstyled">
					               			<c:forEach var = "service" begin = "13" end = "18" items="${services }">
									         <li class="col"><a class="dropdown-item" target="_blank" href="/services/${service.name}">${service.name }</a></li>
									      </c:forEach>
					               		</ul>
					               	</div>
					               	<div class="col-lg-3">
					               		<ul class="list-unstyled">
					               			<c:forEach var = "service" begin = "19" end = "24" items="${services }">
									         <li class="col"><a class="dropdown-item" target="_blank" href="/services/${service.name}">${service.name }</a></li>
									      </c:forEach>
					               		</ul>
					               	</div>
                  				</div> --%>
                    			<%-- <ul class="row row-cols-1 row-cols-lg-4 gx-0 gx-lg-4 gy-lg-2 list-unstyled">
                      				<li class="col"><a class="dropdown-item" target="_blank"href="/services/ca-online-services">CA Online Services</a></li>
				                    <li class="col"><a class="dropdown-item" target="_blank" href="/services/online-company-registration">Online Company Registration</a></li>
				                    <li class="col"><a class="dropdown-item" target="_blank" rel="noopener" href="/services/private-limited-company-registration">Private Limited Company Registration</a></li>
				                    <li class="col"><a class="dropdown-item" target="_blank" rel="noopener" href="/services/section-8-company-registration">Section 8 Company Registration</a></li>
									<li class="col"><a class="dropdown-item" target="_blank" rel="noopener" href="/services/partnership-registration">Partnership Firm Registration</a></li>
									<li class="col"><a class="dropdown-item" target="_blank" rel="noopener" href="https://www.legalpillers.com/services/nidhi-company-registration">Online Nidhi Company Registration</a></li>
								    <li class="col"><a class="dropdown-item" target="_blank" href="/services/limited-liability-registration">Limited Liability Registration</a></li>
									<li class="col"><a class="dropdown-item" target="_blank" rel="noopener" href="/services/one-person-company-registration">One Person Company Registration</a></li>
									<li class="col"><a class="dropdown-item" target="_blank" rel="noopener" href="/services/trade-license">Trade License</a></li>
									<li class="col"><a class="dropdown-item" target="_blank" rel="noopener" href="/services/drug-licence">Drug Licence</a></li>
									<li class="col"><a class="dropdown-item" href="/services/dir-3-kyc">DIR 3 KYC</a></li>
									<li class="col"><a class="dropdown-item" href="/services/nbfc-registration">NBFC Registration</a></li>
								</ul> --%>
								
								<div class="row gx-0 gx-lg-3">
                  					<div class="col-lg-3">
					               		<ul class="list-unstyled">
					               			<li class="col"><a class="dropdown-item" target="_blank" href="/services/ca-online-services">CA Online Services</a></li>
				                    		<li class="col"><a class="dropdown-item" target="_blank" href="/services/online-company-registration">Online Company Registration</a></li>
				                    		<li class="col"><a class="dropdown-item" target="_blank" href="/services/private-limited-company-registration" rel="noopener" >Private Limited Company Registration</a></li>
					               		</ul>
					               	</div>
					               	
					               	<div class="col-lg-3">
					               		<ul class="list-unstyled">
					               			<li class="col"><a class="dropdown-item" target="_blank" rel="noopener" href="/services/section-8-company-registration">Section 8 Company Registration</a></li>
											<li class="col"><a class="dropdown-item" target="_blank" rel="noopener" href="/services/partnership-registration">Partnership Firm Registration</a></li>
											<li class="col"><a class="dropdown-item" target="_blank" rel="noopener" href="/services/nidhi-company-registration">Online Nidhi Company Registration</a></li>
					               		</ul>
					               	</div>
					               	<div class="col-lg-3">
					               		<ul class="list-unstyled">
					               			<li class="col"><a class="dropdown-item" target="_blank" href="/services/limited-liability-registration">Limited Liability Registration</a></li>
											<li class="col"><a class="dropdown-item" target="_blank" rel="noopener" href="/services/one-person-company-registration">One Person Company Registration</a></li>
											<li class="col"><a class="dropdown-item" target="_blank" rel="noopener" href="/services/trade-license">Trade License</a></li>
							            </ul>
					               	</div>
					               	<div class="col-lg-3">
					               		<ul class="list-unstyled">
					               			<li class="col"><a class="dropdown-item" target="_blank" rel="noopener" href="/services/drug-licence">Drug Licence</a></li>
											<li class="col"><a class="dropdown-item" target="_blank" href="/services/dir-3-kyc">DIR 3 KYC</a></li>
											<li class="col"><a class="dropdown-item" target="_blank" href="/services/nbfc-registration">NBFC Registration</a></li>
					               		</ul>
					               	</div>
                  				</div>
                    			<!--/.row -->
                  			</li>
                  			<!--/.mega-menu-content-->
                		</ul>
                		<!--/.dropdown-menu -->
              		</li>
              
              		<li class="nav-item"><a class="nav-link">Taxation & Other</a>
						<ul class="dropdown-menu mega-menu mega-menu-light">
					    	<li class="mega-menu-content">
					        	<div class="row gx-0 gx-lg-3">
					                <div class="col-lg-3">
					                	<ul class="list-unstyled">
					                    	<li><a class="dropdown-item" target="_blank" href="/services/employees-provident-fund">EPF UAN Registration</a></li>
											<li><a class="dropdown-item" target="_blank" rel="noopener" href="/services/fssai-license-registration">FSSAI License Registration</a></li>
											<li><a class="dropdown-item" target="_blank" rel="noopener" href="/services/gst-registration">GST Registration</a></li>
											<li><a class="dropdown-item" target="_blank" rel="noopener" href="/services/gst-returns">GST Returns</a></li>
											<li><a class="dropdown-item" target="_blank" rel="noopener" href="/services/bookkeeping-and-accounting-services">Bookkeeping And Accounting Services</a></li>
					                    </ul>
					                </div>
					                <div class="col-lg-3">
					                      		<ul class="list-unstyled">
					                        		<li><a class="dropdown-item" target="_blank" href="/services/import-export-code">Import Export Code</a></li>
					                        		<li><a class="dropdown-item" target="_blank" href="/services/TDS-return-efiling-portal">TDS Return Filing <span class="new">New</span></a></li>
					                        		<li><a class="dropdown-item" target="_blank" rel="noopener" href="/services/income-tax-return">Income Tax Return</a></li>
													<li><a class="dropdown-item" target="_blank" rel="noopener" href="/services/tax-planning">Tax Planning</a></li>
													<li><a class="dropdown-item" target="_blank" rel="noopener" href="/services/online-iso-certification">Online ISO Certification</a></li>
													<li><a class="dropdown-item" target="_blank" rel="noopener" href="/services/msme-registration-online">MSME Registration Online</a></li>
													<li><a class="dropdown-item" target="_blank" rel="noopener" href="/services/drug-licence">Drug Licence</a></li>
													<li><a class="dropdown-item" target="_blank" href="/services/csr-1-registration">CSR 1 Registration</a></li>
					                      		</ul>
					                </div>
					                <!--/column -->
					                <div class="col-lg-3">
					                	<!-- <h6 class="dropdown-header">Two</h6> -->
					                  	<ul class="list-unstyled">
						                    <li><a class="dropdown-item" target="_blank" rel="noopener" href="/services/professional-tax-registration">Professional Tax Registration</a></li>
											<li><a class="dropdown-item" target="_blank" rel="noopener" href="/services/roc-compliance-of-llp">ROC compliance of LLP</a></li>
											<li><a class="dropdown-item" target="_blank" rel="noopener" href="/services/roc-compliances-of-pvt-ltd-opc">ROC Compliance of Private Limited</a></li>
											<li><a class="dropdown-item" target="_blank" href="/services/xbrl-filing-online">XBRL Filing Online</a></li>
											<!-- <li><a class="dropdown-item" href="#!">Term and Conditions</a></li> -->
											<!-- <li><a class="dropdown-item" href="#!">Franchise Agreement</a></li> -->
					                  	</ul>
									</div>
					                <!--/column -->
					                <div class="col-lg-3">
					                	<!-- <h6 class="dropdown-header">Three</h6> -->
					                  	<ul class="list-unstyled">
											<!--<li><a class="dropdown-item" target="_blank" href="https://www.legalpillers.com/non-disclosure-agreement-nda">Non Disclosure Agreement</a></li>-->
											<li><a class="dropdown-item" target="_blank" href="/services/audit-services">Tax Audit Services</a></li>
											<li><a class="dropdown-item" target="_blank" href="/services/80g-and-12a-registration">80G and 120A Registration</a></li>
											<li><a class="dropdown-item" target="_blank" href="/services/niti-aayog-registration-ngo-darpan-registration">Niti Aayog Registration | NGO Darpan Registration</a></li>
											<li><a class="dropdown-item" target="_blank" href="/services/fcra-registration">FCRA Registration</a></li>
											<!-- <li><a class="dropdown-item" href="#!">All Services</a></li> -->
					                  	</ul>
					                </div>
					                <!--/column -->
								</div>
					            <!--/.row -->
							</li>
					        <!--/.mega-menu-content-->
						</ul>
					    <!--/.dropdown-menu -->
					</li>

		            <li class="nav-item dropdown"><a class="nav-link dropdown-toggle" >Trademark</a>
						<ul class="dropdown-menu">
							<li class="nav-item"><a class="dropdown-item" target="_blank" href="/services/trademark-registration">Trademark Registration</a></li>
						</ul>
					</li>
              
            		<li class="nav-item"><a class="nav-link" href="">Legal Help</a></li>
	            	 
			    	<li class="nav-item"><a class="nav-link" target="_blank" href="http://blog.legalpillers.com">Blog</a></li>
			            	 
			    	<li class="nav-item"><a class="nav-link" target="_blank" href="/about-us">About Us</a></li>
			            	
			    	<li class="nav-item"><a class="nav-link" target="_blank" href="/contact-us">Contact Us</a></li>
            	</ul>
            	<!-- /.navbar-nav -->
			</div>
          	<!-- /.navbar-collapse -->
          
          <div class="navbar-other w-100 d-flex ms-auto">
            <ul class="navbar-nav flex-row align-items-center ms-auto" data-sm-skip="true">
              <li class="nav-item">
                <nav class="nav social justify-content-end text-end">
                  <!-- <a href="#"><i class="uil uil-twitter"></i></a>
                  <a href="#"><i class="uil uil-facebook-f"></i></a>
                  <a href="#"><i class="uil uil-dribbble"></i></a>
                  <a href="#"><i class="uil uil-instagram"></i></a> -->
                  <a class="nav-link" href="tel:+918595619809"  role="button">
		              	<i class="uil uil-outgoing-call" style="font-size: 45px; color: #0089c2;"></i>
					</a>
					<a class="nav-link" target="_blank" href="https://api.whatsapp.com/send?phone=918595619809" role="button">
		              	<i class="uil uil-whatsapp" style="font-size: 45px; color:#25D366;"></i>
					</a>
                </nav>
                <!-- /.social -->
              </li>
              <li class="nav-item d-lg-none">
                <div class="navbar-hamburger"><button class="hamburger animate plain" data-toggle="offcanvas-nav"><span></span></button></div>
              </li>
            </ul>
            <!-- /.navbar-nav -->
          </div>
          <!-- /.navbar-other -->
        </div>
        <!-- /.container -->
      </nav>
      <!-- /.navbar -->
    </header>
    <!-- /header -->
	
	<!-- breadcrumb start -->
	<c:if test="${not empty service.name}">
		<div class="container-fluid breadcrumb2" style="border-top: 1px solid #ccc; border-bottom: 1px solid #ccc; background: #f3f3f3; padding-top: 5px;">
			<div class="container">
				<ol class="breadcrumb" style="margin-bottom:5px !important" itemscope="" itemtype="https://schema.org/BreadcrumbList">
					<li itemprop="itemListElement" itemscope="" itemtype="https://schema.org/ListItem">
						<i style="color:#24242c;" class="fa fa-home"></i>
						<a itemtype="https://schema.org/Item" itemprop="item" href="https://www.legalpillers.com">
							<span itemprop="name" style="color:#24242c;font-weight:600;" class="br1">Home</span>
							<span style="padding-right: 5px;color:#ccc;font-weight:600;">/</span>
						</a>
					</li>
					<c:if test="${service.name != 'Contact Us' && service.name != 'About Us' }">
						<li itemprop="itemListElement" itemscope="" itemtype="https://schema.org/ListItem">
							<a itemtype="https://schema.org/Item" itemprop="item" href="https://www.legalpillers.com/services/all-services">
								<span itemprop="name" style="color:#008ac1;font-weight:600;" class="br1">Services</span>
								<span style="padding-right: 5px;color:#ccc;font-weight:600;">/</span>
							</a>
						</li>
					</c:if>
					
					<li itemprop="itemListElement" itemscope="" itemtype="http://schema.org/ListItem">
						<a itemtype="https://schema.org/Item" itemprop="item" href="https://www.legalpillers.com/services/${service.name }">
							<span class="br2" style="color:#008ac1;font-weight:600;" itemprop="name"> ${service.description }</span>
						</a>
					</li>
				</ol>
			</div>
		</div>		
	</c:if>
	<!-- breadcrumb end -->
	
    <!-- Google Tag Manager (noscript) -->
<noscript><iframe src="https://www.googletagmanager.com/ns.html?id=GTM-MCMX8RW"
height="0" width="0" style="display:none;visibility:hidden"></iframe></noscript>
<!-- End Google Tag Manager (noscript) -->
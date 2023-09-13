<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<style>
/* .dropdown-menu {
	box-shadow: 5px 5px 10px #ddd !important;
} */

.new {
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

<noscript>
	<iframe src="https://www.googletagmanager.com/ns.html?id=GTM-MCMX8RW" height="0" width="0" style="display: none; visibility: hidden"></iframe>
</noscript>

<header class="wrapper mb-1">
	<nav class="navbar navbar-expand-lg center-nav transparent navbar-light caret-none">
		<div class="container flex-lg-row flex-nowrap align-items-center mb-1 mt-1">
			<div class="navbar-brand w-100">
				<a href="https://www.legalpillers.com"> 
					<img src="/resources/assets/img/logo-1.png" srcset="/resources/assets/img/logo-1.png 2x" alt="" class="w-17" />
				</a>
			</div>
			<div class="navbar-collapse offcanvas-nav">
				<div class="offcanvas-header d-lg-none d-xl-none">
					<a href="https://www.legalpillers.com">
					<img src="/resources/assets/img/logo-1.png" srcset="/resources/assets/img/logo-1.png 1.3x" alt="" /></a>
					<button type="button" class="btn-close btn-close-white offcanvas-close offcanvas-nav-close" aria-label="Close"></button>
				</div>

				<ul class="navbar-nav">
					<%-- <%
					java.util.List<String> listCategory = (java.util.List) request.getAttribute("listCategory");
					java.util.Map<String,java.util.List<String>> map = (java.util.Map) request.getAttribute("map");
					if(listCategory != null){
						for(int i =0;i<listCategory.size();i++){
							String category = listCategory.get(i);
							%>
							<li class="nav-item"><a class="nav-link" href="/<%=category.toLowerCase() %>"><%=category %></a>
								<ul class="dropdown-menu mega-menu">
									<li class="mega-menu-content">
										<div class="row gx-0 gx-lg-3">
											<%
											java.util.List listOfService = map.get(category);
											for(int j =0;j<listOfService.size();j++){
												com.legalpillers.model.Services service = (com.legalpillers.model.Services)listOfService.get(j);
											%>
											<div class="col-lg-3">
												<ul class="list-unstyled">
													<li class="col"><a class="dropdown-item" target="_blank" href="/<%=service.getName()%>"><%=service.getDescription() %></a></li>
												</ul>
											</div>
											<%
											}
											%>
										</div>
									</li>
								</ul>
							</li>
							<%
						}
					}
					%> --%>
					<%
					java.util.Map<String,java.util.List<String>> map = (java.util.Map) request.getAttribute("map");
					%>
					<li class="nav-item"><a class="nav-link" href="/consultation">Consultation</a>
						<ul class="dropdown-menu mega-menu">
							<li class="mega-menu-content">
								<div class="row gx-0 gx-lg-3">
									<%
									java.util.List listOfService = map.get("Consultation");
									if(listOfService != null){
									for(int j =0;j<listOfService.size();j++){
										com.legalpillers.model.Services service = (com.legalpillers.model.Services)listOfService.get(j);
									%>
									<div class="col-lg-3">
										<ul class="list-unstyled">
											<li class="col"><a class="dropdown-item" target="_blank" href="/<%=service.getName()%>"><%=service.getDescription() %></a></li>
										</ul>
									</div>
									<%
									}
									}
									%>
								</div>
							</li>
						</ul>
					</li>
					
					<li class="nav-item"><a class="nav-link" href="/registrations">Registrations</a>
						<ul class="dropdown-menu mega-menu">
							<li class="mega-menu-content">
								<div class="row gx-0 gx-lg-3">
									<%
									listOfService = map.get("Registrations");
									if(listOfService != null){
									for(int j =0;j<listOfService.size();j++){
										com.legalpillers.model.Services service = (com.legalpillers.model.Services)listOfService.get(j);
									%>
									<div class="col-lg-3">
										<ul class="list-unstyled">
											<li class="col"><a class="dropdown-item" target="_blank" href="/<%=service.getName()%>"><%=service.getDescription() %></a></li>
										</ul>
									</div>
									<%
									}
									}
									%>
								</div>
							</li>
						</ul>
					</li>
					
					<li class="nav-item"><a class="nav-link" href="/taxation">Taxation</a>
						<ul class="dropdown-menu mega-menu">
							<li class="mega-menu-content">
								<div class="row gx-0 gx-lg-3">
									<%
									listOfService = map.get("Registrations");
									if(listOfService != null){
									for(int j =0;j<listOfService.size();j++){
										com.legalpillers.model.Services service = (com.legalpillers.model.Services)listOfService.get(j);
									%>
									<div class="col-lg-3">
										<ul class="list-unstyled">
											<li class="col"><a class="dropdown-item" target="_blank" href="/<%=service.getName()%>"><%=service.getDescription() %></a></li>
										</ul>
									</div>
									<%
									}
									}
									%>
								</div>
							</li>
						</ul>
					</li>
					
					<li class="nav-item"><a class="nav-link" href="/gst">GST</a>
						<ul class="dropdown-menu mega-menu">
							<li class="mega-menu-content">
								<div class="row gx-0 gx-lg-3">
									<%
									listOfService = map.get("GST");
									if(listOfService != null){
									for(int j =0;j<listOfService.size();j++){
										com.legalpillers.model.Services service = (com.legalpillers.model.Services)listOfService.get(j);
									%>
									<div class="col-lg-3">
										<ul class="list-unstyled">
											<li class="col"><a class="dropdown-item" target="_blank" href="/<%=service.getName()%>"><%=service.getDescription() %></a></li>
										</ul>
									</div>
									<%
									}
									}
									%>
								</div>
							</li>
						</ul>
					</li>
					
					<li class="nav-item"><a class="nav-link" href="/compliances">Compliances</a>
						<ul class="dropdown-menu mega-menu">
							<li class="mega-menu-content">
								<div class="row gx-0 gx-lg-3">
									<%
									listOfService = map.get("GST");
									if(listOfService != null){
									for(int j =0;j<listOfService.size();j++){
										com.legalpillers.model.Services service = (com.legalpillers.model.Services)listOfService.get(j);
									%>
									<div class="col-lg-3">
										<ul class="list-unstyled">
											<li class="col"><a class="dropdown-item" target="_blank" href="/<%=service.getName()%>"><%=service.getDescription() %></a></li>
										</ul>
									</div>
									<%
									}
									}
									%>
								</div>
							</li>
						</ul>
					</li>
					
					<li class="nav-item"><a class="nav-link" href="/licenses">Licenses</a>
						<ul class="dropdown-menu mega-menu">
							<li class="mega-menu-content">
								<div class="row gx-0 gx-lg-3">
									<%
									listOfService = map.get("GST");
									if(listOfService != null){
									for(int j =0;j<listOfService.size();j++){
										com.legalpillers.model.Services service = (com.legalpillers.model.Services)listOfService.get(j);
									%>
									<div class="col-lg-3">
										<ul class="list-unstyled">
											<li class="col"><a class="dropdown-item" target="_blank" href="/<%=service.getName()%>"><%=service.getDescription() %></a></li>
										</ul>
									</div>
									<%
									}
									}
									%>
								</div>
							</li>
						</ul>
					</li>
					
					<li class="nav-item"><a class="nav-link" href="/ipr">IPR</a>
						<ul class="dropdown-menu mega-menu">
							<li class="mega-menu-content">
								<div class="row gx-0 gx-lg-3">
									<%
									listOfService = map.get("IPR");
									if(listOfService != null){
									for(int j =0;j<listOfService.size();j++){
										com.legalpillers.model.Services service = (com.legalpillers.model.Services)listOfService.get(j);
									%>
									<div class="col-lg-3">
										<ul class="list-unstyled">
											<li class="col"><a class="dropdown-item" target="_blank" href="/<%=service.getName()%>"><%=service.getDescription() %></a></li>
										</ul>
									</div>
									<%
									}
									}
									%>
								</div>
							</li>
						</ul>
					</li>
				</ul>
				
				<ul class="navbar-nav">
					<!-- <li class="nav-item"><a class="nav-link" href="/services/trademark-registration">Trademark Registration</a></li> -->
					
					
					<li class="nav-item"><a class="nav-link" href="/about-us">About Us</a></li>
					
					<li class="nav-item"><a class="nav-link" href="/about-us">Contact Us</a></li>
					
				</ul>
			</div>

			<div class="navbar-other w-100 d-flex ms-auto">
				<ul class="navbar-nav flex-row align-items-center ms-auto"
					data-sm-skip="true">
					<li class="nav-item">
						<nav class="nav social justify-content-end text-end">
							<!-- <a href="#"><i class="uil uil-facebook-f"></i></a>
                  <a href="#"><i class="uil uil-dribbble"></i></a>
                  <a href="#"><i class="uil uil-instagram"></i></a> -->
							<a class="nav-link" href="tel:+918595619809" role="button"> <i
								class="uil uil-outgoing-call"
								style="font-size: 45px; color: #0089c2;"></i>
							</a> <a class="nav-link" target="_blank"
								href="https://api.whatsapp.com/send?phone=918595619809"
								role="button"> <i class="uil uil-whatsapp"
								style="font-size: 45px; color: #25D366;"></i>
							</a>
						</nav>
					</li>
					<li class="nav-item d-lg-none">
						<div class="navbar-hamburger">
							<button class="hamburger animate plain"
								data-toggle="offcanvas-nav">
								<span></span>
							</button>
						</div>
					</li>
				</ul>
			</div>
		</div>
	</nav>
</header>

<!-- breadvrumb -->
<c:if test="${not empty service.name}">
	<div class="container-fluid breadcrumb2"
		style="border-top: 1px solid #ccc; border-bottom: 1px solid #ccc; background: #f3f3f3; padding-top: 5px;">
		<div class="container">
			<ol class="breadcrumb" style="margin-bottom: 5px !important"
				itemscope="" itemtype="https://schema.org/BreadcrumbList">
				<li itemprop="itemListElement" itemscope=""
					itemtype="https://schema.org/ListItem"><i
					style="color: #24242c;" class="fa fa-home"></i> <a
					itemtype="https://schema.org/Item" itemprop="item"
					href="https://www.legalpillers.com"> <span itemprop="name"
						style="color: #24242c; font-weight: 600;" class="br1">Home</span>
						<span style="padding-right: 5px; color: #ccc; font-weight: 600;">/</span>
				</a></li>
				<c:if
					test="${service.name != 'Contact Us' && service.name != 'About Us' && not empty service.breadcrumb}">
					<li itemprop="itemListElement" itemscope=""
						itemtype="https://schema.org/ListItem"><a
						itemtype="https://schema.org/Item" itemprop="item"
						href="/${service.breadcrumb }"> <span itemprop="name"
							style="color: #008ac1; font-weight: 600;" class="br1">
								${service.breadcrumb }</span> <span
							style="padding-right: 5px; color: #ccc; font-weight: 600;">/</span>
					</a></li>
				</c:if>

				<li itemprop="itemListElement" itemscope=""
					itemtype="http://schema.org/ListItem"><c:if
						test="${not empty service.breadcrumb}">
						<a itemtype="https://schema.org/Item" itemprop="item"
							href="/${service.name }"> <span class="br2"
							style="color: #008ac1; font-weight: 600;" itemprop="name">
								${service.description }</span>
						</a>
					</c:if> <c:if test="${empty service.breadcrumb}">
						<c:if test="${service.typeOfPage == 'static'}">
							<a itemtype="https://schema.org/Item" itemprop="item"
								href="/services/${service.name }"> <span class="br2"
								style="color: #008ac1; font-weight: 600;" itemprop="name">
									${service.description }</span>
							</a>
						</c:if>
						<c:if test="${service.typeOfPage == 'dynamic'}">
							<a itemtype="https://schema.org/Item" itemprop="item"
								href="/${service.name }"> <span class="br2"
								style="color: #008ac1; font-weight: 600;" itemprop="name">
									${service.description }</span>
							</a>
						</c:if>
					</c:if></li>
			</ol>
		</div>
	</div>
</c:if>
<noscript>
	<iframe src="https://www.googletagmanager.com/ns.html?id=GTM-MCMX8RW"
		height="0" width="0" style="display: none; visibility: hidden"></iframe>
</noscript>
<!-- End Google Tag Manager (noscript) -->
<aside class="left-sidebar" data-sidebarbg="skin5">
    <!-- Sidebar scroll-->
    <div class="scroll-sidebar">
        <!-- Sidebar navigation-->
        <nav class="sidebar-nav">
            <ul id="sidebarnav" class="pt-4">
                <li class="sidebar-item"> <a class="sidebar-link waves-effect waves-dark sidebar-link"
                        href="/admin/" aria-expanded="false"><i class="mdi mdi-view-dashboard"></i><span
                            class="hide-menu">Dashboard</span></a></li>
                                      
                <li class="sidebar-item"> <a class="sidebar-link waves-effect waves-dark sidebar-link"
                        href="/admin/services" aria-expanded="false"><i class="mdi mdi-chart-bubble"></i><span
                            class="hide-menu">Services</span></a></li>
                
                <%-- <% String isOwner = (String) request.getSession().getAttribute("OWNER"); %>
				 <% if (isOwner.equals("YES")) { %>  --%>
				 <li class="sidebar-item service-req"> <a class="sidebar-link waves-effect waves-dark sidebar-link"
				                        href="/admin/serviceRequests" aria-expanded="false"><i class="mdi mdi-border-inside"></i><span
				                            class="hide-menu">Service Requests</span></a></li>				
				 <%-- <% }%> --%>
                
                
                <li class="sidebar-item"> <a class="sidebar-link waves-effect waves-dark sidebar-link"
                        href="/admin/homePageQueries" aria-expanded="false"><i class="mdi mdi-border-inside"></i><span
                            class="hide-menu">General Queries</span></a></li>   
                
                <li class="sidebar-item"> <a class="sidebar-link waves-effect waves-dark sidebar-link"
                        href="/admin/contactUsQueries" aria-expanded="false"><i class="mdi mdi-border-inside"></i><span
                            class="hide-menu">Contact Us Queries</span></a></li>
                                       
            </ul>
        </nav>
    </div>
</aside>
        
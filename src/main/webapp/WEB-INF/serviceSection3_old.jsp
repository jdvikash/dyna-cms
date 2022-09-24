<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
	<div class="container">
      <div class="row">
        <aside class="col-xl-3 sidebar doc-sidebar sticky-sidebar mt-md-0 py-16 d-none d-xl-block">
          <div class="widget">
            <h6 class="widget-title fs-17 mb-2 ps-xl-5">Service Options</h6>
            <nav class="ps-xl-5" id="sidebar-nav">
              <ul class="list-unstyled fs-sm lh-sm text-reset text-uppercase text-left">
              	<!-- <li><a class="nav-link scroll" href="#snippet-1">About Service</a></li>
                <li><a class="nav-link scroll" href="#snippet-2">What includes in Package</a></li>
                <li><a class="nav-link scroll" href="#snippet-3">Benefits of Service</a></li>
                <li><a class="nav-link scroll" href="#snippet-4">Documents Required</a></li>
                <li><a class="nav-link scroll" href="#snippet-5">Working Process of Service</a></li>
                <li><a class="nav-link scroll" href="#snippet-6">Comparison with other service</a></li>
                <li><a class="nav-link scroll" href="#snippet-7">FAQ of those service</a></li>
                <li><a class="nav-link scroll" href="#snippet-8">Other related Blogs</a></li>
                <li><a class="nav-link scroll" href="#snippet-9">Author Section</a></li>
                <li><a class="nav-link scroll" href="#snippet-10">City Page Section</a></li> -->
                <!-- <hr> -->
                <c:forEach var="item" items="${ serviceOptions }" varStatus="status">
                	<li class="mb-1"><a class="nav-link scroll btn btn-soft-ash rounded p-2" href="#snippet-${status.count}" style="display: block; text-align: left;">${item.name }</a></li>
                	<%-- <li><a class="nav-link scroll" href="#snippet-${status.count}">${item.name }</a></li> --%>
                </c:forEach>
              </ul>
            </nav>
            <!-- /nav -->
          </div>
          <!-- /.widget -->
        </aside>
        <!-- /column -->
        <div class="col-xl-9 order-xl-2">
        	<%-- <c:forEach var="item" items="${ serviceOptions }" varStatus="status">
            	${item.description }
            	
            </c:forEach> --%>
        	
        	<section id="snippet-" class="wrapper pt-16">
            <h2 class="mb-5">How Do We Help With New Company Registration</h2>
            <div class="card">
              <div class="card-body">
                <p><b>Online Company Registration</b> is the process of Incorporation of a new company. Online firm registration in India can be done for a startup, a micro or medium business or a non-profit organization. Company incorporation is regulated by Ministry of Corporate Affairs (MCA) in India through Companies Act, 2013 and other allied rules and regulations. There are various important services as well as protection offered by MCA to stakeholders in Company Incorporation in India. So it is beneficial to register a company officially before laying foundation for any business or doing any investment. As there are multiple types of company registration in India with different types of benefits.</p>
                <p>At <b>LegalPillers</b>, a team of highly educated professional legal advisor are there to help you out through the online company registration process. Now the question is which type of company structure should one opt. As there are different types of Company Registration in India such as <b>Private Limited Company, Limited Liability Partnership Firm, Proprietorship Firm, Partnership Firm</b>, and <b>Nidhi Company</b> etc. It is very important to select an accurate type of company structure for your startup.</p>
                <a href="https://1.envato.market/VKeok" class="btn btn-primary rounded-pill me-2" target="_blank">Contact Form</a>
                <a href="https://1.envato.market/ZdVOOX" class="btn btn-soft-primary rounded-pill" target="_blank">Discussions Page</a>
                <div class="card bg-soft-blue shadow-lg card-border-start border-soft-blue text-navy mt-10">
                  <div class="card-body">
                    <p><strong>Please remember...</strong></p>
                    <ul class="unordered-list mb-0">
                      <li>Requests sent during weekends or on holidays will be replied on business days.</li>
                      <li>The reason being, a correct type of Company Registration will help you to operate your business effectively as well as cost efficiently. A company can be formed for various businesses be it non-profit, profit, micro or medium. The requirement of business model determines the type of Company Registration in India. There are various laws in India which govern these types of entities. All these companies vary from each other and have different requirements for the purpose of Startup Registration.</li>
                    </ul>
                  </div>
                  <!--/.card-body -->
                </div>
                <!--/.card -->
              </div>
              <!--/.card-body -->
            </div>
            <!--/.card -->
          </section>
          
          <section class="wrapper bg-light">
		      <div class="container py-14 py-md-16">
		        <!-- <div class="row gx-lg-8 gx-xl-12 gy-10 mb-14 mb-md-16 align-items-center">
		          <div class="col-lg-7">
		            <figure><img class="w-auto" src="./assets/img/illustrations/i8.png" srcset="./assets/img/illustrations/i8@2x.png 2x" alt="" /></figure>
		          </div>
		          /column
		          <div class="col-lg-5">
		            <h3 class="display-4 mb-6 pe-xxl-6">We bring rapid solutions to make the life of our customers easier.</h3>
		            <ul class="progress-list mt-3">
		              <li>
		                <p>Marketing</p>
		                <div class="progressbar line blue" data-value="100"></div>
		              </li>
		              <li>
		                <p>Strategy</p>
		                <div class="progressbar line yellow" data-value="80"></div>
		              </li>
		              <li>
		                <p>Development</p>
		                <div class="progressbar line orange" data-value="85"></div>
		              </li>
		              <li>
		                <p>Data Analysis</p>
		                <div class="progressbar line green" data-value="90"></div>
		              </li>
		            </ul>
		            /.progress-list
		          </div>
		          /column
		        </div> -->
		        <!--/.row -->
		        <div class="row gx-lg-8 gx-xl-12 gy-10 align-items-center">
		          <div class="col-lg-7 order-lg-2">
		            <figure><img class="w-auto" src="/resources/assets/img/illustrations/i7.png" srcset="/resources/assets/img/illustrations/i7@2x.png 2x" alt="" /></figure>
		          </div>
		          <!--/column -->
		          <div class="col-lg-5">
		            <h3 class="display-4 mb-5">What we provide?</h3>
		            <p class="mb-6">We, at <strong>LegalPillers</strong> have developed an online service marketplace where people can get online directory services from our well versed professionals such as Chartered Accountants or Company Secretaries and Advocates etc. You can avail cost-effective customised services as per your requirements. We offer India’s most budgeted Online Company Registration Package with variety of Free Certificates and other registration required a startup. The Exclusive list of Items is as-</p>
		            <div class="row gy-3">
		              <div class="col-xl-6">
		                <ul class="icon-list bullet-bg bullet-soft-primary mb-0">
		                  <li><span><i class="uil uil-check"></i></span><span>COI (Registration Certificate)</span></li>
		                  <li class="mt-3"><span><i class="uil uil-check"></i></span><span>DSC of 2 directors (Class 3)</span></li>
		                </ul>
		              </div>
		              <!--/column -->
		              <div class="col-xl-6">
		                <ul class="icon-list bullet-bg bullet-soft-primary mb-0">
		                  <li><span><i class="uil uil-check"></i></span><span>DIN of 2 directors</span></li>
		                  <li class="mt-3"><span><i class="uil uil-check"></i></span><span>Name approval- Free</span></li>
		                </ul>
		              </div>
		              <!--/column -->
		              <div class="col-xl-6">
		                <ul class="icon-list bullet-bg bullet-soft-primary mb-0">
		                  <li><span><i class="uil uil-check"></i></span><span>ePAN - Free</span></li>
		                  <li class="mt-3"><span><i class="uil uil-check"></i></span><span>eTAN- Free</span></li>
		                </ul>
		              </div>
		              <!--/column -->
		              <div class="col-xl-6">
		                <ul class="icon-list bullet-bg bullet-soft-primary mb-0">
		                  <li><span><i class="uil uil-check"></i></span><span>MOA & AOA</span></li>
		                  <li class="mt-3"><span><i class="uil uil-check"></i></span><span>Bank A/c opening Assistance- Free</span></li>
		                </ul>
		              </div>
		              <!--/column -->
		              <div class="col-xl-6">
		                <ul class="icon-list bullet-bg bullet-soft-primary mb-0">
		                  <li><span><i class="uil uil-check"></i></span><span>GST Registration- Free</span></li>
		                  <li class="mt-3"><span><i class="uil uil-check"></i></span><span>MSME Registration- Free</span></li>
		                </ul>
		              </div>
		              <!--/column -->
		              <div class="col-xl-6">
		                <ul class="icon-list bullet-bg bullet-soft-primary mb-0">
		                  <li><span><i class="uil uil-check"></i></span><span>Provident fund registration- Free</span></li>
		                  <li class="mt-3"><span><i class="uil uil-check"></i></span><span>ESIC Registration- Free</span></li>
		                </ul>
		              </div>
		              <!--/column -->
		              <div class="col-xl-6">
		                <ul class="icon-list bullet-bg bullet-soft-primary mb-0">
		                  <li><span><i class="uil uil-check"></i></span><span>Professional Tax Registration (Only in Maharashtra)- Free</span></li>
		                  <li class="mt-3"><span><i class="uil uil-check"></i></span><span>Trademark Classes Consultation- Free</span></li>
		                </ul>
		              </div>
		              <!--/column -->
		              <div class="col-xl-6">
		                <ul class="icon-list bullet-bg bullet-soft-primary mb-0">
		                  <li><span><i class="uil uil-check"></i></span><span>2 Share Certificate - Free</span></li>
		                  <li class="mt-3"><span><i class="uil uil-check"></i></span><span>Digital Consulting - Free</span></li>
		                </ul>
		              </div>
		              <!--/column -->
		              <div class="col-xl-6">
		                <ul class="icon-list bullet-bg bullet-soft-primary mb-0">
		                  <li><span><i class="uil uil-check"></i></span><span>Guidance by CA/CS - Free</span></li>
		                  <li class="mt-3"><span><i class="uil uil-check"></i></span><span>Copy of Spice Plus Form as approved</span></li>
		                </ul>
		              </div>
		              <!--/column -->
		            </div>
		            <!--/.row -->
		          </div>
		          <!--/column -->
		        </div>
		        <!--/.row -->
		      </div>
		      <!-- /.container -->
		    </section>
		    <!-- /section -->
        
        	<section id="snippet-2" class="wrapper py-16">
            <h2 class="mb-5">Benefits of Company Registration in India</h2>
            <p class="lead mb-8">There are various benefits associated with Online Company registration in India.</p>
            <div class="card">
              <div class="card-body mb-n2">
                <div class="accordion accordion-wrapper" id="accordionIconExample">
                  <div class="card accordion-item icon">
                    <div class="card-header" id="headingIconOne">
                      <button class="accordion-button" data-bs-toggle="collapse" data-bs-target="#collapseIconOne" aria-expanded="true" aria-controls="collapseIconOne"><span><i class="uil uil-shield-exclamation"></i></span>Legal Status</button>
                    </div>
                    <!--/.card-header -->
                    <div id="collapseIconOne" class="accordion-collapse collapse show" aria-labelledby="headingIconOne" data-bs-parent="#accordionIconExample">
                      <div class="card-body">
                        <p>Registration made under Companies Act, 2013 provides a separate legal status to entities. They can hold any property on its name and can enter into any kind of contract itself. It can consider that a company registered under this act has separate legal entity.</p>
                      </div>
                      <!--/.card-body -->
                    </div>
                    <!--/.accordion-collapse -->
                  </div>
                  <!--/.accordion-item -->
                  <div class="card accordion-item icon">
                    <div class="card-header" id="headingIconTwo">
                      <button class="collapsed" data-bs-toggle="collapse" data-bs-target="#collapseIconTwo" aria-expanded="false" aria-controls="collapseIconTwo"><span><i class="uil uil-check-circle"></i></span>Capacity to Raise Investment</button>
                    </div>
                    <!--/.card-header -->
                    <div id="collapseIconTwo" class="accordion-collapse collapse" aria-labelledby="headingIconTwo" data-bs-parent="#accordionIconExample">
                      <div class="card-body">
                        <p>Like Private Limited, LLP, these are some registration types which easily attract investors in terms of better exit and in options. Due to its transparent registration, the person who is willing to invest can cross very all details on its own. Which provide safe option to investors as well.</p>
                      </div>
                      <!--/.card-body -->
                    </div>
                    <!--/.accordion-collapse -->
                  </div>
                  <!--/.accordion-item -->
                  <div class="card accordion-item icon">
                    <div class="card-header" id="headingIconThree">
                      <button class="collapsed" data-bs-toggle="collapse" data-bs-target="#collapseIconThree" aria-expanded="false" aria-controls="collapseIconThree"><span><i class="uil uil-chart-line"></i></span>No Attachment of Personal Assets</button>
                    </div>
                    <!--/.card-header -->
                    <div id="collapseIconThree" class="accordion-collapse collapse" aria-labelledby="headingIconThree" data-bs-parent="#accordionIconExample">
                      <div class="card-body">
                        <p>Online Company Registration under Companies Act, 2013 provides separate legal entity to its registration. The members or directors are not liable for any kind of personal liability in case any liability arises, subject to certain conditions.</p>
                      </div>
                      <!--/.card-body -->
                    </div>
                    <!--/.accordion-collapse -->
                  </div>
                  <!--/.accordion-item -->
                  
                  <div class="card accordion-item icon">
                    <div class="card-header" id="headingIconFour">
                      <button class="collapsed" data-bs-toggle="collapse" data-bs-target="#collapseIconFour" aria-expanded="false" aria-controls="collapseIconFour"><span><i class="uil uil-chart-line"></i></span>Better Brand visibility</button>
                    </div>
                    <!--/.card-header -->
                    <div id="collapseIconFour" class="accordion-collapse collapse" aria-labelledby="headingIconFour" data-bs-parent="#accordionIconExample">
                      <div class="card-body">
                        <p>As it clears that the Online Company Registration in India under the Companies Act, 2013 is safest way to setup business in India by registering Private Limited Company, Limited Liability Partnership Firm, One Person Company, Nidhi Limited, etc.</p>
                      </div>
                      <!--/.card-body -->
                    </div>
                    <!--/.accordion-collapse -->
                  </div>
                  <!--/.accordion-item -->
                </div>
                <!--/.accordion -->
              </div>
              <!--/.card-body -->
              <div class="card-footer position-relative">
              	<p class="lead">A lot benefits are associated with these company registration types in India according to their requirements.</p>
              </div>
              <!--/.card-footer -->
            </div>
            <!--/.card -->
          </section>
          
          <section class="wrapper bg-light">
		      <div class="container">
		        <div class="row gx-lg-8 gx-xl-12 gy-10 align-items-center">
		          <div class="col-lg-7 order-lg-2">
		            <figure><img class="w-auto" src="/resources/assets/img/illustrations/i8.png" srcset="/resources/assets/img/illustrations/i8@2x.png 2x" alt="" /></figure>
		          </div>
		          <!--/column -->
		          <div class="col-lg-5">
		            <h2 class="fs-16 text-uppercase text-muted mb-3">Our Solutions</h2>
		            <h3 class="display-4 mb-5">Documents required for Online Company Registration Process</h3>
		            <p class="mb-6">Following Documents required to register company in India</p>
		            <div class="row gy-3">
		              <div class="col-xl-6">
		                <ul class="icon-list bullet-bg bullet-soft-primary mb-0">
		                  <li><span><i class="uil uil-check"></i></span><span>Copy of PAN Card of directors</span></li>
		                  <li class="mt-3"><span><i class="uil uil-check"></i></span><span>Copy of Adhaar Card of directors</span></li>
		                </ul>
		              </div>
		              <!--/column -->
		              <div class="col-xl-6">
		                <ul class="icon-list bullet-bg bullet-soft-primary mb-0">
		                  <li><span><i class="uil uil-check"></i></span><span>Updated Bank Statement of Directors</span></li>
		                  <li class="mt-3"><span><i class="uil uil-check"></i></span><span>Electricity bill of office</span></li>
		                </ul>
		              </div>
		              <!--/column -->
		              <div class="col-xl-6">
		                <ul class="icon-list bullet-bg bullet-soft-primary mb-0">
		                  <li><span><i class="uil uil-check"></i></span><span>NOC or rental agreement of office or ownership proof</span></li>
		                  <li class="mt-3"><span><i class="uil uil-check"></i></span><span>Photograph of directors</span></li>
		                </ul>
		              </div>
		              <!--/column -->
		              <div class="col-xl-6">
		                <ul class="icon-list bullet-bg bullet-soft-primary mb-0">
		                  <li><span><i class="uil uil-check"></i></span><span>Email id and contact number of directors)</span></li>
		                  <li class="mt-3"><span><i class="uil uil-check"></i></span><span>Other information as required</span></li>
		                </ul>
		              </div>
		              <!--/column -->
		            </div>
		            <!--/.row -->
		          </div>
		          <!--/column -->
		        </div>
		        <!--/.row -->
		      </div>
		      <!-- /.container -->
		    </section>
		    <!-- /section -->
          
          	<!-- <section id="snippet-5" class="wrapper bg-light">
		      <div class="container pt-19 pt-md-21 pb-16 pb-md-18">
		        <div class="row">
		          <div class="col-lg-8 col-xl-7 col-xxl-6">
		            <h2 class="fs-16 text-uppercase text-line text-primary mb-3">What We Do?</h2>
		            <h3 class="display-4 mb-9">The service we offer is specifically designed to meet your needs.</h3>
		          </div>
		          /column
		        </div>
		        /.row
		        <div class="row gx-md-8 gy-8 mb-14 mb-md-18">
		          <div class="col-md-6 col-lg-3">
		            <div class="icon btn btn-block btn-lg btn-soft-primary disabled mb-6"> <i class="uil uil-phone-volume"></i> </div>
		            <h4>24/7 Support</h4>
		            <p class="mb-3">Nulla vitae elit libero, a pharetra augue. Donec id elit non mi porta gravida at eget metus. Cras justo.</p>
		            <a href="#" class="more hover link-primary">Learn More</a>
		          </div>
		          /column
		          <div class="col-md-6 col-lg-3">
		            <div class="icon btn btn-block btn-lg btn-soft-primary disabled mb-6"> <i class="uil uil-shield-exclamation"></i> </div>
		            <h4>Secure Payments</h4>
		            <p class="mb-3">Nulla vitae elit libero, a pharetra augue. Donec id elit non mi porta gravida at eget metus. Cras justo.</p>
		            <a href="#" class="more hover link-primary">Learn More</a>
		          </div>
		          /column
		          <div class="col-md-6 col-lg-3">
		            <div class="icon btn btn-block btn-lg btn-soft-primary disabled mb-6"> <i class="uil uil-laptop-cloud"></i> </div>
		            <h4>Daily Updates</h4>
		            <p class="mb-3">Nulla vitae elit libero, a pharetra augue. Donec id elit non mi porta gravida at eget metus. Cras justo.</p>
		            <a href="#" class="more hover link-primary">Learn More</a>
		          </div>
		          /column
		          <div class="col-md-6 col-lg-3">
		            <div class="icon btn btn-block btn-lg btn-soft-primary disabled mb-6"> <i class="uil uil-chart-line"></i> </div>
		            <h4>Market Research</h4>
		            <p class="mb-3">Nulla vitae elit libero, a pharetra augue. Donec id elit non mi porta gravida at eget metus. Cras justo.</p>
		            <a href="#" class="more hover link-primary">Learn More</a>
		          </div>
		          /column
		        </div>
		        /.row
		        		        
		      </div>
		      /.container
		    </section> -->
		    <!-- /section -->
		    
		    <div class="row gy-10 gy-sm-13 gx-lg-3 align-items-center mb-14 mb-md-17 mb-lg-19">
          <div class="col-md-8 col-lg-6 position-relative">
            <div class="shape bg-line red rounded-circle rellax w-18 h-18" data-rellax-speed="1" style="top: -2.2rem; left: -2.4rem;"></div>
            <div class="shape rounded bg-soft-primary rellax d-md-block" data-rellax-speed="0" style="bottom: -1.8rem; right: -1.5rem; width: 85%; height: 90%; "></div>
            <figure class="rounded"><img src="/resources/assets/img/photos/about9.jpg" srcset="/resources/assets/img/photos/about9@2x.jpg 2x" alt="" /></figure>
          </div>
          <!--/column -->
          <div class="col-lg-5 col-xl-4 offset-lg-1">
            <h2 class="display-4 mb-3">Steps of Company Registration process in India</h2>
            <p class="lead fs-lg mb-6">These 5 easy steps of a Private Limited company registration online:</p>
            <div class="d-flex flex-row mb-6">
              <div>
                <span class="icon btn btn-circle btn-primary disabled me-5"><span class="number fs-18">1</span></span>
              </div>
              <div>
                <h4 class="mb-1">Deciding your Company Structure</h4>
                <p class="mb-0">This is one of the most basic yet important step for Online Company Registration in India. Deciding the company structure will determine the path your company takes and how it manages operations for its whole lifetime. Thus, it becomes a crucial step to decide the right company structure according to your firm’s requirements and needs. There are many kinds of Business Structures in India, and it can be hard to choose which one to go for.</p>
              </div>
            </div>
            <div class="d-flex flex-row mb-6">
              <div>
                <span class="icon btn btn-circle btn-primary disabled me-5"><span class="number fs-18">2</span></span>
              </div>
              <div>
                <h4 class="mb-1">Getting a DSC</h4>
                <p class="mb-0">In company registration, there are the various documents to further process with the online company registration. Digital Signature Certificate or DSC is the digital equivalent of the real certificates. It is primarily used to confirm the identity of a person or sometimes to obtain information and receive services on the internet or to sign some documents digitally.</p>
              </div>
            </div>
            <div class="d-flex flex-row mb-6">
              <div>
                <span class="icon btn btn-circle btn-primary disabled me-5"><span class="number fs-18">3</span></span>
              </div>
              <div>
                <h4 class="mb-1">File for Name Approval</h4>
                <p class="mb-0">At the time of Company Incorporation, one must have to select a name with the suffix. When someone is picking up a name for their company. Let’s say for, Pvt ltd company registration online, they must have to add suffix "Pvt Ltd" with the name of the company. There are two e-forms that can be used to file for Name Approval.</p>
                <p>RUN (Reserve Unique Number)</p>
                <p>SPICe (Simplified Performa for Incorporating Company Digitally)</p>
                <p>However, before filing for name approval, one must check that company’s suggested name is not conflicting with an already existing company's name.</p>
              </div>
            </div>
            <div class="d-flex flex-row mb-6">
              <div>
                <span class="icon btn btn-circle btn-primary disabled me-5"><span class="number fs-18">4</span></span>
              </div>
              <div>
                <h4 class="mb-1">File AoA and MoA & Submit other documents for Incorporation</h4>
                <p class="mb-0">MoA is for the Memorandum of Association and AoA is for Articles of association. Collectively, these two forms the nature of the company. These two essentially define the scope of the legal powers exercised by the company. Also, the information about the company activities along with the relationship of the company with the shareholders. The MCA has offered the e-forms INC-33 for e-MoA and INC-34 e-AoA to help for Company Incorporation. Compile other documents and submit them.</p>
              </div>
            </div>
            <div class="d-flex flex-row">
              <div>
                <span class="icon btn btn-circle btn-primary disabled me-5"><span class="number fs-18">5</span></span>
              </div>
              <div>
                <h4 class="mb-1">File for Incorporation</h4>
                <p class="mb-0">The last step in the company incorporation system is filing for incorporation and the MCA has given dedicated frameworks for the incorporation of companies. SPICe Forms (INC-32) allot for the incorporation processing of Limited Companies (Public /Private/ LLP/OPC). Wait for 10-12 days for the certification of Incorporation. After you get the Incorporation Certificate, concerned departments will provide you PAN, TAN and other certificates as committed at the time of application filing.</p>
              </div>
            </div>
          </div>
          <!--/column -->
        </div>
        <!--/.row -->
        
        <section id="snippet-10" class="wrapper bg-light">
        	<h2 class="mb-5">Types of Company Registration in India are</h2>
        	<div class="card">
        		<div class="card-body">
        			<ul class="nav nav-tabs nav-pills">
					  <li class="nav-item"> 
					    <a class="nav-link active" data-bs-toggle="tab" href="#tab1-1">
					      <i class="uil uil-phone-volume pe-1"></i>
					      <span>Right structure of Company Registration</span>
					    </a>
					  </li>
					  <li class="nav-item"> 
					    <a class="nav-link" data-bs-toggle="tab" href="#tab1-2">
					      <i class="uil uil-shield-exclamation pe-1"></i>
					      <span>Overview of Company Registration & its types</span>
					    </a> 
					  </li>
					  <li class="nav-item"> 
					    <a class="nav-link" data-bs-toggle="tab" href="#tab1-3">
					      <i class="uil uil-laptop-cloud pe-1"></i>
					      <span>Tab 3</span>
					    </a> 
					  </li>
					</ul>
					<!-- /.nav-tabs -->
					
					<div class="tab-content">
					  <div class="tab-pane fade show active" id="tab1-1">
					  	<p>Choosing the right structure of online company registration is crucial for a business. Prior to initiating any type of Company Registration Process, you must have the clear vision about the right structure of company registration.</p>
					  	<p>For e.g., you are planning to start a financial business according to which you will lend and accept money from the market than you have to go for LLP Registration. Another example we can consider is that a Private Limited Company or LLP / OPC can't perform chit fund business activity.</p>
					  </div>
					  <!--/.tab-pane -->
					  <div class="tab-pane fade" id="tab1-2">
					  	<p>There are different kind of company registration process in India who differ in terms of preferences and choices. And at times, confuse what to start and how to categorize it. To simplify this, there are different types of companies introduced. They are distinct from each other on the basis of benefits and legal compliance. Hence, while selecting the structure of the company, these distinct features must be taken care of.</p>
					  	<p>An individual can set up as a sole trader, as a Partnership, Private Limited or Limited Liability Partnership etc. Each format has its advantages and disadvantages. There are multiple types of company registration mentioned below:-</p>
					  	<ul class="icon-list bullet-bg bullet-soft-primary mb-0">
					  		<li>
					  			<i class="uil uil-check"></i>
					  			Private Limited Company (Most Common)
					  		</li>
					  		<li>
					  			<i class="uil uil-check"></i>
					  			Partnership
					  		</li>
					  		<li>
					  			<i class="uil uil-check"></i>
					  			One person Company (Recently Introduced)
					  		</li>
					  		<li>
					  			<i class="uil uil-check"></i>
					  			Public Limited Company
					  		</li>
					  		<li>
					  			<i class="uil uil-check"></i>
					  			Nidhi Company
					  		</li>
					  		<li>
					  			<i class="uil uil-check"></i>
					  			NBFC Company
					  		</li>
					  		<li>
					  			<i class="uil uil-check"></i>
					  			Finance Company
					  		</li>
					  	</ul>
					  	
					  	<p>All these above mentioned companies are different from each other. They have different types of formations, rules and regulations. So, it is very crucial to understand every detail like their documents, forms, etc. Focusing on the procedure of Online Company Registration, other company's process can also be understood as they all have the same process. But the most widely use and in common is Private Limited Company Registration Online. Whenever the new company registration process proceeds, it's highly recommended to the applicant to choose "Private Limited Company". The reason being, it has more tax benefits than others.</p>
					  	<b>Private Limited Company</b>
					  	<p>The Private Limited Company Registration is the most reknown business entities in India. In PVT LTD Company Registration every shareholder is liable for his share of the total capital. The Partners in PVT LTD Company needs to maintain their Board meetings, Financial Transaction Records and Annual Reports.</p>
					  	<p>There is also further bifurcation in Private Limited Company Registration-</p>
					  	<ul class="icon-list bullet-bg bullet-soft-primary mb-0">
					  		<li>
					  			<i class="uil uil-check"></i>
					  			Company Limited by Shares - Members of the company are liable to subscribe their asset limited to the amount. Company having share capital in its called as "a company limited by shares".
					  		</li>
					  		<li>
					  			<i class="uil uil-check"></i>
					  			Company Limited by Guarantee - In this kind of PVT LTD Company registration, the liability of the members is bounded by the memorandum to an amount. Company members of the private limited company registration are individually managed as per the memorandum. This type of company registration may or may not have a share capital.
					  		</li>
					  		<li>
					  			<i class="uil uil-check"></i>
					  			Unlimited Company - Unlimited Company Registration is known by not having any extent on the liability of its members.
					  		</li>
					  		<li>
					  			<i class="uil uil-check"></i>
					  			It usually requires only 2 members to incorporate a Pvt ltd company registration online.
					  		</li>
					  		<li>
					  			<i class="uil uil-check"></i>
					  			Getting investment is much easier in this kind of company.
					  		</li>
					  		<li>
					  			<i class="uil uil-check"></i>
					  			A foreign participation whether in the form of director or shareholder is also allowed in Private Limited Company Registration.
					  		</li>
					  		<li>
					  			<i class="uil uil-check"></i>
					  			Mandatory legal compliances are Business and Tax Returns, ROC Compliances have to be filed and Statutory Audit must be done.
					  		</li>
					  	</ul>
					  	
					  	<b>One Person Company</b>
					  	<p>The concept of One Person Company Registration is new in India. It is known to be an eminent form of company registration in India. If you are a resident of India, then you are eligible to incorporate an One person company registration.</p>
					  	<ul class="icon-list bullet-bg bullet-soft-primary mb-0">
					  		<li>
					  			<i class="uil uil-check"></i>
					  			It requires only one member for company incorporation.
					  		</li>
					  		<li>
					  			<i class="uil uil-check"></i>
					  			It is best for the people who have wants of restricting their liabilities.
					  		</li>
					  		<li>
					  			<i class="uil uil-check"></i>
					  			If you are running a sole proprietor firm and want to expand it, OPC is right choice for you.
					  		</li>
					  		<li>
					  			<i class="uil uil-check"></i>
					  			The mandatory legal compliance is Business Returns. ROC compliance is limited.
					  		</li>
					  	</ul>
					  	
					  	<b>Limited Liability Partnership (LLP)</b>
					  	<p>Having minimum two partners, there is no limitation on the maximum number of partners in LLP Company Registration. Even the foreign LLPs can attain partnership in LLP Firm in India.</p>
					  	<ul class="icon-list bullet-bg bullet-soft-primary mb-0">
					  		<li>
					  			<i class="uil uil-check"></i>
					  			It requires 2 members to incorporate the LLP.
					  		</li>
					  		<li>
					  			<i class="uil uil-check"></i>
					  			The startups or business having low investments can go for this one.
					  		</li>
					  		<li>
					  			<i class="uil uil-check"></i>
					  			It requires less compliance burden.
					  		</li>
					  		<li>
					  			<i class="uil uil-check"></i>
					  			It provides almost equal benefit as Private Limited Company.
					  		</li>
					  		<li>
					  			<i class="uil uil-check"></i>
					  			The mandatory legal compliance is Tax Returns like GST Return and ROC returns to be filed.
					  		</li>
					  	</ul>
					  	
					  	<b>Public Limited Company</b>
					  	<p>In Public Limited Company Registration, presence of atleast 7 Shareholders are required along with 3 directors. There is no restriction of shares in a public limited company. If you are willing to commence a public limited company registration, then you have to get a certificate from the ROC (Registrar of Companies).</p>
					  	<ul class="icon-list bullet-bg bullet-soft-primary mb-0">
					  		<li>
					  			<i class="uil uil-check"></i>
					  			It requires 7 members for incorporation.
					  		</li>
					  		<li>
					  			<i class="uil uil-check"></i>
					  			They are highly suggested for the people who are high-business risk takers and have high turnovers.
					  		</li>
					  		<li>
					  			<i class="uil uil-check"></i>
					  			There is no bar on company to make shareholders of company.
					  		</li>
					  		<li>
					  			<i class="uil uil-check"></i>
					  			This is suitable for those businesses who want to operate their business at higher level.
					  		</li>
					  		<li>
					  			<i class="uil uil-check"></i>
					  			The mandatory legal compliance is the Business tax returns and important statutory audits to be performed.
					  		</li>
					  	</ul>
					  	
					  	<b>Nidhi Company/Mutual Benefits Company</b>
					  	<ul class="icon-list bullet-bg bullet-soft-primary mb-0">
					  		<li>
					  			<i class="uil uil-check"></i>
					  			If you are planning your Fintech Business without investing big amount and RBI involvement, Nidhi Registration is best.
					  		</li>
					  		<li>
					  			<i class="uil uil-check"></i>
					  			Nidhi can accept and lend money to its members.
					  		</li>
					  		<li>
					  			<i class="uil uil-check"></i>
					  			RD, FD, Saving Account opening options are there for members.
					  		</li>
					  		<li>
					  			<i class="uil uil-check"></i>
					  			No RBI involvement, less investment required.
					  		</li>
					  	</ul>
					  	
					  	<b>NBFC Company</b>
					  	<ul class="icon-list bullet-bg bullet-soft-primary mb-0">
					  		<li>
					  			<i class="uil uil-check"></i>
					  			It is called Non Banking Financial Company
					  		</li>
					  		<li>
					  			<i class="uil uil-check"></i>
					  			If you are planning to operate your Finance work at good level, NBFC is good option for you.
					  		</li>
					  		<li>
					  			<i class="uil uil-check"></i>
					  			However RBI’s involvement lies there.
					  		</li>
					  	</ul>
					  	<p>Hence, except these, there are other structures of companies that are Partnership Firm & Sole Proprietorship Firm.</p>
					  	
					  	<b>Things to Judge for deciding the business structure:</b>
					  	<ul class="icon-list bullet-bg bullet-soft-primary mb-0">
					  		<li>
					  			<i class="uil uil-check"></i>
					  			Number of Owners/Partners
					  		</li>
					  		<li>
					  			<i class="uil uil-check"></i>
					  			Initial Investments in the business
					  		</li>
					  		<li>
					  			<i class="uil uil-check"></i>
					  			Liability
					  		</li>
					  		<li>
					  			<i class="uil uil-check"></i>
					  			Income Tax Rates.
					  		</li>
					  		<li>
					  			<i class="uil uil-check"></i>
					  			Attracting Investors
					  		</li>
					  	</ul>
					  	<p>Having an unregistered company structure can be a hindering barrier to succeed. Especially when you’re looking to bring an investor to establish some capital for the business. Legally authorized business structures like OPC, PLC, Public Company, LLP, etc., are much more likely to get the majority faith from an investor/investor firm. So, before, you ask yourself how to register a company? Go ahead and make an informed choice about the business structure you’re going to incorporate.</p>
					  </div>
					  <!--/.tab-pane -->
					  <div class="tab-pane fade" id="tab1-3">
					    ...
					  </div>
					  <!--/.tab-pane -->
					</div>
					<!-- /.tab-content -->
        		</div>
        	</div>
        </section>
        
		    
		    <section id="snippet-6" class="wrapper bg-light">
		      <div class="container pt-14 pt-md-16">
		        <div class="row text-center">
		          <div class="col-md-10 offset-md-1 col-lg-8 offset-lg-2">
		            <h2 class="fs-16 text-uppercase text-muted mb-3">What We Do?</h2>
		            <h3 class="display-4 mb-10 px-xl-10">The service we offer is specifically designed to meet your needs.</h3>
		          </div>
		          <!-- /column -->
		        </div>
		        <!-- /.row -->
		        <div class="position-relative">
		          <div class="shape rounded-circle bg-soft-blue rellax w-16 h-16" data-rellax-speed="1" style="bottom: -0.5rem; right: -2.2rem; z-index: 0;"></div>
		          <div class="shape bg-dot primary rellax w-16 h-17" data-rellax-speed="1" style="top: -0.5rem; left: -2.5rem; z-index: 0;"></div>
		          <div class="row gx-md-5 gy-5 text-center">
		            <div class="col-md-6 col-xl-3">
		              <div class="card shadow-lg">
		                <div class="card-body">
		                  <img src="/resources/assets/img/icons/lineal/search.svg" class="svg-inject icon-svg icon-svg-md text-yellow mb-3" alt="" />
		                  <h4>SEO Services</h4>
		                  <p class="mb-2">Nulla vitae elit libero, a pharetra augue. Donec id elit non mi porta gravida at eget metus cras justo.</p>
		                  <a href="#" class="more hover link-yellow">Learn More</a>
		                </div>
		                <!--/.card-body -->
		              </div>
		              <!--/.card -->
		            </div>
		            <!--/column -->
		            <div class="col-md-6 col-xl-3">
		              <div class="card shadow-lg">
		                <div class="card-body">
		                  <img src="/resources/assets/img/icons/lineal/browser.svg" class="svg-inject icon-svg icon-svg-md text-red mb-3" alt="" />
		                  <h4>Web Design</h4>
		                  <p class="mb-2">Nulla vitae elit libero, a pharetra augue. Donec id elit non mi porta gravida at eget metus cras justo.</p>
		                  <a href="#" class="more hover link-red">Learn More</a>
		                </div>
		                <!--/.card-body -->
		              </div>
		              <!--/.card -->
		            </div>
		            <!--/column -->
		            <div class="col-md-6 col-xl-3">
		              <div class="card shadow-lg">
		                <div class="card-body">
		                  <img src="/resources/assets/img/icons/lineal/chat-2.svg" class="svg-inject icon-svg icon-svg-md text-green mb-3" alt="" />
		                  <h4>Social Engagement</h4>
		                  <p class="mb-2">Nulla vitae elit libero, a pharetra augue. Donec id elit non mi porta gravida at eget metus cras justo.</p>
		                  <a href="#" class="more hover link-green">Learn More</a>
		                </div>
		                <!--/.card-body -->
		              </div>
		              <!--/.card -->
		            </div>
		            <!--/column -->
		            <div class="col-md-6 col-xl-3">
		              <div class="card shadow-lg">
		                <div class="card-body">
		                  <img src="/resources/assets/img/icons/lineal/megaphone.svg" class="svg-inject icon-svg icon-svg-md text-blue mb-3" alt="" />
		                  <h4>Content Marketing</h4>
		                  <p class="mb-2">Nulla vitae elit libero, a pharetra augue. Donec id elit non mi porta gravida at eget metus cras justo.</p>
		                  <a href="#" class="more hover link-blue">Learn More</a>
		                </div>
		                <!--/.card-body -->
		              </div>
		              <!--/.card -->
		            </div>
		            <!--/column -->
		          </div>
		          <!--/.row -->
		        </div>
		        <!-- /.position-relative -->
		      </div>
		      <!-- /.container -->
		    </section>
		    <!-- /section -->
		    
		    <section class="wrapper bg-light angled upper-start lower-start">
		      <div class="container py-14 pt-md-17 pb-md-15">
		        <div class="row gx-md-8 gx-xl-12 gy-10 mb-14 mb-md-18 align-items-center">
		          <div class="col-lg-6 order-lg-2">
		            <div class="card shadow-lg me-lg-6">
		              <div class="card-body p-6">
		                <div class="d-flex flex-row">
		                  <div>
		                    <span class="icon btn btn-circle btn-lg btn-soft-primary disabled me-4"><span class="number">01</span></span>
		                  </div>
		                  <div>
		                    <h4 class="mb-1">Collect Ideas</h4>
		                    <p class="mb-0">Nulla vitae elit libero pharetra augue dapibus.</p>
		                  </div>
		                </div>
		              </div>
		              <!--/.card-body -->
		            </div>
		            <!--/.card -->
		            <div class="card shadow-lg ms-lg-13 mt-6">
		              <div class="card-body p-6">
		                <div class="d-flex flex-row">
		                  <div>
		                    <span class="icon btn btn-circle btn-lg btn-soft-primary disabled me-4"><span class="number">02</span></span>
		                  </div>
		                  <div>
		                    <h4 class="mb-1">Data Analysis</h4>
		                    <p class="mb-0">Vivamus sagittis lacus vel augue laoreet.</p>
		                  </div>
		                </div>
		              </div>
		              <!--/.card-body -->
		            </div>
		            <!--/.card -->
		            <div class="card shadow-lg mx-lg-6 mt-6">
		              <div class="card-body p-6">
		                <div class="d-flex flex-row">
		                  <div>
		                    <span class="icon btn btn-circle btn-lg btn-soft-primary disabled me-4"><span class="number">03</span></span>
		                  </div>
		                  <div>
		                    <h4 class="mb-1">Finalize Product</h4>
		                    <p class="mb-0">Cras mattis consectetur purus sit amet.</p>
		                  </div>
		                </div>
		              </div>
		              <!--/.card-body -->
		            </div>
		            <!--/.card -->
		          </div>
		          <!--/column -->
		          <div class="col-lg-6">
		            <h2 class="fs-16 text-uppercase text-muted mb-3">Our Strategy</h2>
		            <h3 class="display-4 mb-5">Here are 3 working steps to organize our business projects.</h3>
		            <p>Aenean eu leo quam. Pellentesque ornare sem lacinia quam venenatis vestibulum. Etiam porta sem malesuada magna mollis euismod. Nullam id dolor id nibh ultricies vehicula ut id elit. Nullam quis risus eget urna mollis.</p>
		            <p class="mb-6">Nullam id dolor id nibh ultricies vehicula ut id elit. Vestibulum id ligula porta felis euismod semper. Aenean lacinia bibendum nulla sed consectetur.</p>
		            <a href="#" class="btn btn-yellow rounded-pill mb-0">Learn More</a>
		          </div>
		          <!--/column -->
		        </div>
		        <!--/.row -->
		      </div>
		      <!-- /.container -->
		    </section>
		    <!-- /section -->
		    
		    <section class="wrapper bg-gradient-reverse-primary">
		      <div class="container py-14 py-md-18">
		        <div class="row gx-lg-8 gx-xl-12 gy-10 align-items-center">
		          <div class="col-lg-7">
		            <div class="row gx-md-5 gy-5">
		              <div class="col-md-6 col-xl-5 align-self-end">
		                <div class="card shadow-lg">
		                  <div class="card-body">
		                    <blockquote class="icon mb-0">
		                      <p>âCum sociis natoque penatibus et magnis dis parturient montes.â</p>
		                      <div class="blockquote-details">
		                        <div class="info p-0">
		                          <h5 class="mb-1">Coriss Ambady</h5>
		                          <p class="mb-0">Financial Analyst</p>
		                        </div>
		                      </div>
		                    </blockquote>
		                  </div>
		                  <!--/.card-body -->
		                </div>
		                <!--/.card -->
		              </div>
		              <!--/column -->
		              <div class="col-md-6 align-self-end">
		                <div class="card shadow-lg">
		                  <div class="card-body">
		                    <blockquote class="icon mb-0">
		                      <p>âVivamus sagittis lacus vel augue laoreet rutrum faucibus dolor auctor. Vestibulum id ligula porta felis euismod.â</p>
		                      <div class="blockquote-details">
		                        <div class="info p-0">
		                          <h5 class="mb-1">Cory Zamora</h5>
		                          <p class="mb-0">Marketing Specialist</p>
		                        </div>
		                      </div>
		                    </blockquote>
		                  </div>
		                  <!--/.card-body -->
		                </div>
		                <!--/.card -->
		              </div>
		              <!--/column -->
		              <div class="col-md-6 col-xl-5 offset-xl-1">
		                <div class="card shadow-lg">
		                  <div class="card-body">
		                    <blockquote class="icon mb-0">
		                      <p>âDonec id elit non porta gravida at eget metus. Duis mollis est luctus commodo nisi erat.â</p>
		                      <div class="blockquote-details">
		                        <div class="info p-0">
		                          <h5 class="mb-1">Barclay Widerski</h5>
		                          <p class="mb-0">Sales Specialist</p>
		                        </div>
		                      </div>
		                    </blockquote>
		                  </div>
		                  <!--/.card-body -->
		                </div>
		                <!--/.card -->
		              </div>
		              <!--/column -->
		              <div class="col-md-6 align-self-start">
		                <div class="card shadow-lg">
		                  <div class="card-body">
		                    <blockquote class="icon mb-0">
		                      <p>âNisi erat porttitor ligula, eget lacinia odio sem nec elit. Aenean eu leo pellentesque.â</p>
		                      <div class="blockquote-details">
		                        <div class="info p-0">
		                          <h5 class="mb-1">Jackie Sanders</h5>
		                          <p class="mb-0">Investment Planner</p>
		                        </div>
		                      </div>
		                    </blockquote>
		                  </div>
		                  <!--/.card-body -->
		                </div>
		                <!--/.card -->
		              </div>
		              <!--/column -->
		            </div>
		            <!--/.row -->
		          </div>
		          <!--/column -->
		          <div class="col-lg-5">
		            <h2 class="fs-16 text-uppercase text-muted mb-3 mt-lg-n6">Our Community</h2>
		            <h3 class="display-4 mb-5">Don't take our word for it. See what customers are saying about us.</h3>
		            <p>Aenean lacinia bibendum nulla sed consectetur. Praesent commodo cursus magna, vel scelerisque nisl consectetur et. Nulla vitae elit libero, a pharetra augue. Maecenas faucibus mollis interdum. Vestibulum id ligula porta felis euismod.</p>
		            <a href="#" class="btn btn-yellow rounded-pill mt-3">All Testimonials</a>
		          </div>
		          <!--/column -->
		        </div>
		        <!--/.row -->
		      </div>
		      <!-- /.container -->
		    </section>
		    <!-- /section -->
		    
		    <section id="snippet-10" class="wrapper bg-light wrapper-border">
		      <div class="container pt-15 pt-md-17 pb-13 pb-md-14">
		        <div class="row text-center">
		          <div class="col-xl-10 mx-auto">
		            <h2 class="fs-15 text-uppercase text-muted mb-3">Job Positions</h2>
		            <h3 class="display-4 mb-9 px-xxl-15">Weâre always searching for amazing people to join our team. Take a look at our current openings.</h3>
		          </div>
		          <!-- /column -->
		        </div>
		        <!-- /.row -->
		        <div class="row">
		          <div class="col-xl-10 mx-auto">
		            <form class="filter-form mb-10">
		              <div class="row">
		                <div class="col-md-4 mb-3">
		                  <div class="form-select-wrapper">
		                    <select class="form-select" aria-label="">
		                      <option selected>Position</option>
		                      <option value="position1">Business</option>
		                      <option value="position2">Design</option>
		                      <option value="position3">Development</option>
		                      <option value="position4">Engineering</option>
		                      <option value="position5">Finance</option>
		                      <option value="position6">Marketing</option>
		                    </select>
		                  </div>
		                </div>
		                <div class="col-md-4 mb-3">
		                  <div class="form-select-wrapper">
		                    <select class="form-select" aria-label="">
		                      <option selected>Type</option>
		                      <option value="type1">Full-time</option>
		                      <option value="type3">Part-time</option>
		                      <option value="type4">Remote</option>
		                    </select>
		                  </div>
		                </div>
		                <div class="col-md-4 mb-3">
		                  <div class="form-select-wrapper">
		                    <select class="form-select" aria-label="">
		                      <option selected>Location</option>
		                      <option value="location1">Chicago, US</option>
		                      <option value="location3">Michigan, US</option>
		                      <option value="location2">New York, US</option>
		                      <option value="location4">Los Angles, US</option>
		                      <option value="location5">Moscow, Russia</option>
		                      <option value="location6">Sydney, Australia</option>
		                      <option value="location7">Birmingham, UK</option>
		                      <option value="location8">Manchester, UK</option>
		                      <option value="location9">Beijing, China</option>
		                    </select>
		                  </div>
		                </div>
		              </div>
		            </form>
		            <div class="job-list mb-10">
		              <h3 class="mb-4">Design</h3>
		              <a href="#" class="card mb-4 lift">
		                <div class="card-body p-5">
		                  <span class="row justify-content-between align-items-center">
		                    <span class="col-md-5 mb-2 mb-md-0 d-flex align-items-center text-body">
		                      <span class="avatar bg-red text-white w-9 h-9 fs-17 me-3">GD</span> Senior Graphic Designer </span>
		                    <span class="col-5 col-md-3 text-body d-flex align-items-center">
		                      <i class="uil uil-clock me-1"></i> Full time </span>
		                    <span class="col-7 col-md-4 col-lg-3 text-body d-flex align-items-center">
		                      <i class="uil uil-location-arrow me-1"></i> San Francisco, US </span>
		                    <span class="d-none d-lg-block col-1 text-center text-body">
		                      <i class="uil uil-angle-right-b"></i>
		                    </span>
		                  </span>
		                </div>
		                <!-- /.card-body -->
		              </a>
		              <!-- /.card -->
		              <a href="#" class="card mb-4 lift">
		                <div class="card-body p-5">
		                  <span class="row justify-content-between align-items-center">
		                    <span class="col-md-5 mb-2 mb-md-0 d-flex align-items-center text-body">
		                      <span class="avatar bg-green text-white w-9 h-9 fs-17 me-3">UX</span> UI/UX Designer </span>
		                    <span class="col-5 col-md-3 text-body d-flex align-items-center">
		                      <i class="uil uil-clock me-1"></i> Remote </span>
		                    <span class="col-7 col-md-4 col-lg-3 text-body d-flex align-items-center">
		                      <i class="uil uil-location-arrow me-1"></i> Anywhere </span>
		                    <span class="d-none d-lg-block col-1 text-center text-body">
		                      <i class="uil uil-angle-right-b"></i>
		                    </span>
		                  </span>
		                </div>
		                <!-- /.card-body -->
		              </a>
		              <!-- /.card -->
		              <a href="#" class="card mb-4 lift">
		                <div class="card-body p-5">
		                  <span class="row justify-content-between align-items-center">
		                    <span class="col-md-5 mb-2 mb-md-0 d-flex align-items-center text-body">
		                      <span class="avatar bg-yellow text-white w-9 h-9 fs-17 me-3">AN</span> Multimedia Artist &amp; Animator </span>
		                    <span class="col-5 col-md-3 text-body d-flex align-items-center">
		                      <i class="uil uil-clock me-1"></i> Full time </span>
		                    <span class="col-7 col-md-4 col-lg-3 text-body d-flex align-items-center">
		                      <i class="uil uil-location-arrow me-1"></i> Birmingham, UK </span>
		                    <span class="d-none d-lg-block col-1 text-center text-body">
		                      <i class="uil uil-angle-right-b"></i>
		                    </span>
		                  </span>
		                </div>
		                <!-- /.card-body -->
		              </a>
		              <!-- /.card -->
		            </div>
		            <div class="job-list">
		              <h3 class="mb-4">Development</h3>
		              <a href="#" class="card mb-4 lift">
		                <div class="card-body p-5">
		                  <span class="row justify-content-between align-items-center">
		                    <span class="col-md-5 mb-2 mb-md-0 d-flex align-items-center text-body">
		                      <span class="avatar bg-purple text-white w-9 h-9 fs-17 me-3">FE</span> Front End Developer </span>
		                    <span class="col-5 col-md-3 text-body d-flex align-items-center">
		                      <i class="uil uil-clock me-1"></i> Part time </span>
		                    <span class="col-7 col-md-4 col-lg-3 text-body d-flex align-items-center">
		                      <i class="uil uil-location-arrow me-1"></i> Sydney, AU </span>
		                    <span class="d-none d-lg-block col-1 text-center text-body">
		                      <i class="uil uil-angle-right-b"></i>
		                    </span>
		                  </span>
		                </div>
		                <!-- /.card-body -->
		              </a>
		              <!-- /.card -->
		              <a href="#" class="card mb-4 lift">
		                <div class="card-body p-5">
		                  <span class="row justify-content-between align-items-center">
		                    <span class="col-md-5 mb-2 mb-md-0 d-flex align-items-center text-body">
		                      <span class="avatar bg-orange text-white w-9 h-9 fs-17 me-3">MD</span> Mobile Developer </span>
		                    <span class="col-5 col-md-3 text-body d-flex align-items-center">
		                      <i class="uil uil-clock me-1"></i> Full-time </span>
		                    <span class="col-7 col-md-4 col-lg-3 text-body d-flex align-items-center">
		                      <i class="uil uil-location-arrow me-1"></i> San Francisco, US </span>
		                    <span class="d-none d-lg-block col-1 text-center text-body">
		                      <i class="uil uil-angle-right-b"></i>
		                    </span>
		                  </span>
		                </div>
		                <!-- /.card-body -->
		              </a>
		              <!-- /.card -->
		              <a href="#" class="card mb-4 lift">
		                <div class="card-body p-5">
		                  <span class="row justify-content-between align-items-center">
		                    <span class="col-md-5 mb-2 mb-md-0 d-flex align-items-center text-body">
		                      <span class="avatar bg-pink text-white w-9 h-9 fs-17 me-3">NT</span> .NET Developer </span>
		                    <span class="col-5 col-md-3 text-body d-flex align-items-center">
		                      <i class="uil uil-clock me-1"></i> Full time </span>
		                    <span class="col-7 col-md-4 col-lg-3 text-body d-flex align-items-center">
		                      <i class="uil uil-location-arrow me-1"></i> Manchester, UK </span>
		                    <span class="d-none d-lg-block col-1 text-center text-body">
		                      <i class="uil uil-angle-right-b"></i>
		                    </span>
		                  </span>
		                </div>
		                <!-- /.card-body -->
		              </a>
		              <!-- /.card -->
		            </div>
		          </div>
		          <!-- /column -->
		        </div>
		        <!-- /.row -->
		      </div>
		      <!-- /.container -->
    </section>
    		<!-- /section -->
    		
    		<section id="snippet-9" class="wrapper bg-light wrapper-border">
		      <div class="container pt-15 pt-md-17 pb-13 pb-md-15">
		        <div class="row gx-lg-0 gy-10 align-items-center">
		          <div class="col-lg-6">
		            <div class="row g-6 text-center">
		              <div class="col-md-6">
		                <div class="row">
		                  <div class="col-lg-12">
		                    <figure class="rounded mb-6"><img src="/resources/assets/img/photos/se1.jpg" srcset="/resources/assets/img/photos/se1@2x.jpg 2x" alt=""></figure>
		                  </div>
		                  <!-- /column -->
		                  <div class="col-lg-12">
		                    <div class="card">
		                      <div class="card-body">
		                        <div class="icon btn btn-circle btn-lg btn-soft-purple disabled mb-3"> <i class="uil uil-monitor"></i> </div>
		                        <h4>Web Design</h4>
		                        <p class="mb-2">Nulla vitae elit libero, a pharetra augue. Donec id elit non mi porta gravida.</p>
		                        <a href="#" class="more hover link-purple">Learn More</a>
		                      </div>
		                      <!--/.card-body -->
		                    </div>
		                    <!--/.card -->
		                  </div>
		                  <!-- /column -->
		                </div>
		                <!-- /.row -->
		              </div>
		              <!-- /column -->
		              <div class="col-md-6">
		                <div class="row">
		                  <div class="col-lg-12 order-md-2">
		                    <figure class="rounded mb-6 mb-md-0"><img src="/resources/assets/img/photos/se2.jpg" srcset="/resources/assets/img/photos/se2@2x.jpg 2x" alt=""></figure>
		                  </div>
		                  <!-- /column -->
		                  <div class="col-lg-12">
		                    <div class="card mb-md-6 mt-lg-6">
		                      <div class="card-body">
		                        <div class="icon btn btn-circle btn-lg btn-soft-purple disabled mb-3"> <i class="uil uil-mobile-android"></i> </div>
		                        <h4>Mobile Design</h4>
		                        <p class="mb-2">Nulla vitae elit libero, a pharetra augue. Donec id elit non mi porta gravida.</p>
		                        <a href="#" class="more hover link-purple">Learn More</a>
		                      </div>
		                      <!--/.card-body -->
		                    </div>
		                    <!--/.card -->
		                  </div>
		                  <!-- /column -->
		                </div>
		                <!-- /.row -->
		              </div>
		              <!-- /column -->
		            </div>
		            <!-- /.row -->
		          </div>
		          <!-- /column -->
		          <div class="col-lg-5 offset-lg-1">
		            <h2 class="display-4 mb-3">What We Do?</h2>
		            <p class="lead fs-lg">The full service we are offering is specifically designed to meet your business needs.</p>
		            <p>Donec ullamcorper nulla non metus auctor fringilla. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nullam quis risus eget urna mollis ornare vel eu leo. Nullam quis risus eget urna mollis ornare vel eu leo. Maecenas faucibus mollis elit interdum. Duis mollis, est non commodo luctus, nisi erat ligula. </p>
		            <a href="#" class="btn btn-purple rounded-pill mt-3">More Details</a>
		          </div>
		          <!-- /column -->
		        </div>
		        <!-- /.row -->
		      </div>
		      <!-- /.container -->
		      
		    </section>
		    <!-- /section -->
    
    		<section id="snippet-10" class="wrapper bg-light wrapper-border">
		      <div class="container pt-15 pt-md-17 pb-13 pb-md-15">
		        <div class="row gx-lg-8 gy-8 align-items-center">
		          <div class="col-lg-6 order-lg-2">
		            <div class="row gx-md-5 gy-5">
		              <div class="col-md-4 offset-md-2 align-self-end">
		                <figure class="rounded"><img src="/resources/assets/img/photos/g1.jpg" srcset="/resources/assets/img/photos/g1@2x.jpg 2x" alt=""></figure>
		              </div>
		              <!--/column -->
		              <div class="col-md-6 align-self-end">
		                <figure class="rounded"><img src="/resources/assets/img/photos/g2.jpg" srcset="/resources/assets/img/photos/g2@2x.jpg 2x" alt=""></figure>
		              </div>
		              <!--/column -->
		              <div class="col-md-6 offset-md-1">
		                <figure class="rounded"><img src="/resources/assets/img/photos/g3.jpg" srcset="/resources/assets/img/photos/g3@2x.jpg 2x" alt=""></figure>
		              </div>
		              <!--/column -->
		              <div class="col-md-4 align-self-start">
		                <figure class="rounded"><img src="/resources/assets/img/photos/g4.jpg" srcset="/resources/assets/img/photos/g4@2x.jpg 2x" alt=""></figure>
		              </div>
		              <!--/column -->
		            </div>
		            <!--/.row -->
		          </div>
		          <!--/column -->
		          <div class="col-lg-6">
		            <h2 class="display-4 mb-3">What We Do?</h2>
		            <p class="lead fs-lg mb-8 pe-xxl-2">The full service we are offering is <span class="underline">specifically</span> designed to meet your business needs and projects.</p>
		            <div class="row gx-xl-10 gy-6">
		              <div class="col-md-6 col-lg-12 col-xl-6">
		                <div class="d-flex flex-row">
		                  <div>
		                    <div class="icon btn btn-circle btn-lg btn-soft-primary disabled me-5"> <i class="uil uil-phone-volume"></i> </div>
		                  </div>
		                  <div>
		                    <h4 class="mb-1">24/7 Support</h4>
		                    <p class="mb-0">Nulla vitae elit libero pharetra augue dapibus.</p>
		                  </div>
		                </div>
		              </div>
		              <!--/column -->
		              <div class="col-md-6 col-lg-12 col-xl-6">
		                <div class="d-flex flex-row">
		                  <div>
		                    <div class="icon btn btn-circle btn-lg btn-soft-primary disabled me-5"> <i class="uil uil-shield-exclamation"></i> </div>
		                  </div>
		                  <div>
		                    <h4 class="mb-1">Secure Payments</h4>
		                    <p class="mb-0">Vivamus sagittis lacus augue laoreet vel.</p>
		                  </div>
		                </div>
		              </div>
		              <!--/column -->
		              <div class="col-md-6 col-lg-12 col-xl-6">
		                <div class="d-flex flex-row">
		                  <div>
		                    <div class="icon btn btn-circle btn-lg btn-soft-primary disabled me-5"> <i class="uil uil-laptop-cloud"></i> </div>
		                  </div>
		                  <div>
		                    <h4 class="mb-1">Daily Updates</h4>
		                    <p class="mb-0">Cras mattis consectetur purus sit amet.</p>
		                  </div>
		                </div>
		              </div>
		              <!--/column -->
		              <div class="col-md-6 col-lg-12 col-xl-6">
		                <div class="d-flex flex-row">
		                  <div>
		                    <div class="icon btn btn-circle btn-lg btn-soft-primary disabled me-5"> <i class="uil uil-chart-line"></i> </div>
		                  </div>
		                  <div>
		                    <h4 class="mb-1">Market Research</h4>
		                    <p class="mb-0">Aenean lacinia bibendum nulla sed consectetur.</p>
		                  </div>
		                </div>
		              </div>
		              <!--/column -->
		            </div>
		            <!--/.row -->
		          </div>
		          <!--/column -->
		        </div>
		        <!--/.row -->
		      </div>
		      <!-- /.container -->
		      
		    </section>
		    <!-- /section -->
    
    		<section id="snippet-5" class="wrapper bg-light wrapper-border">
      <div class="container pt-15 pt-md-17 pb-13 pb-md-15">
        <div class="row gx-md-8 gx-xl-12 gy-10">
          <div class="col-lg-6">
            <div class="d-flex flex-row">
              <div>
                <span class="icon btn btn-sm btn-circle btn-primary disabled me-5"><i class="uil uil-comment-exclamation"></i></span>
              </div>
              <div>
                <h4>Can I cancel my subscription?</h4>
                <p class="mb-0">Fusce dapibus, tellus ac cursus commodo, tortor mauris condimentum nibh, ut fermentum massa justo sit amet risus. Etiam porta sem malesuada magna mollis euismod maecenas.</p>
              </div>
            </div>
          </div>
          <!-- /column -->
          <div class="col-lg-6">
            <div class="d-flex flex-row">
              <div>
                <span class="icon btn btn-sm btn-circle btn-primary disabled me-5"><i class="uil uil-comment-exclamation"></i></span>
              </div>
              <div>
                <h4>Which payment methods do you accept?</h4>
                <p class="mb-0">Fusce dapibus, tellus ac cursus commodo, tortor mauris condimentum nibh, ut fermentum massa justo sit amet risus. Etiam porta sem malesuada magna mollis euismod maecenas.</p>
              </div>
            </div>
          </div>
          <!-- /column -->
          <div class="col-lg-6">
            <div class="d-flex flex-row">
              <div>
                <span class="icon btn btn-sm btn-circle btn-primary disabled me-5"><i class="uil uil-comment-exclamation"></i></span>
              </div>
              <div>
                <h4>How can I manage my Account?</h4>
                <p class="mb-0">Fusce dapibus, tellus ac cursus commodo, tortor mauris condimentum nibh, ut fermentum massa justo sit amet risus. Etiam porta sem malesuada magna mollis euismod maecenas.</p>
              </div>
            </div>
          </div>
          <!-- /column -->
          <div class="col-lg-6">
            <div class="d-flex flex-row">
              <div>
                <span class="icon btn btn-sm btn-circle btn-primary disabled me-5"><i class="uil uil-comment-exclamation"></i></span>
              </div>
              <div>
                <h4>Is my credit card information secure?</h4>
                <p class="mb-0">Fusce dapibus, tellus ac cursus commodo, tortor mauris condimentum nibh, ut fermentum massa justo sit amet risus. Etiam porta sem malesuada magna mollis euismod maecenas.</p>
              </div>
            </div>
          </div>
          <!-- /column -->
        </div>
        <!-- /.row -->
      </div>
      <!-- /.container -->
      
    </section>
    		<!-- /section -->
    
    		<section id="snippet-3" class="wrapper bg-light wrapper-border">
      <div class="container pt-15 pt-md-17 pb-13 pb-md-15">
        <h2 class="display-5 mb-7 text-center">Our Pricing</h2>
        <div class="pricing-wrapper">
          <div class="pricing-switcher-wrapper switcher">
            <p class="mb-0 pe-3">Monthly</p>
            <div class="pricing-switchers">
              <div class="pricing-switcher pricing-switcher-active"></div>
              <div class="pricing-switcher"></div>
              <div class="switcher-button bg-primary"></div>
            </div>
            <p class="mb-0 ps-3">Yearly <span class="text-red">(Save 30%)</span></p>
          </div>
          <div class="row gx-0 gy-6 mt-2">
            <div class="col-md-6 col-lg-3">
              <div class="pricing card shadow-none">
                <div class="card-body">
                  <div class="icon btn btn-circle btn-lg btn-soft-primary disabled"> <i class="uil uil-shopping-bag"></i> </div>
                  <h4 class="card-title">Basic Plan</h4>
                  <div class="prices text-dark">
                    <div class="price price-show"><span class="price-currency">$</span><span class="price-value">9</span> <span class="price-duration">month</span></div>
                    <div class="price price-hide price-hidden"><span class="price-currency">$</span><span class="price-value">99</span> <span class="price-duration">year</span></div>
                  </div>
                  <!--/.prices -->
                  <ul class="icon-list bullet-bg bullet-soft-primary mt-8 mb-9">
                    <li><i class="uil uil-check"></i><span><strong>1</strong> Project </span></li>
                    <li><i class="uil uil-check"></i><span><strong>100K</strong> API Access </span></li>
                    <li><i class="uil uil-check"></i><span><strong>100MB</strong> Storage </span></li>
                    <li><i class="uil uil-times bullet-soft-red"></i><span> Weekly <strong>Reports</strong> </span></li>
                    <li><i class="uil uil-times bullet-soft-red"></i><span> 7/24 <strong>Support</strong></span></li>
                  </ul>
                  <a href="#" class="btn btn-soft-primary rounded-pill">Choose Plan</a>
                </div>
                <!--/.card-body -->
              </div>
              <!--/.pricing -->
            </div>
            <!--/column -->
            <div class="col-md-6 col-lg-3">
              <div class="pricing card shadow-none">
                <div class="card-body">
                  <div class="icon btn btn-circle btn-lg btn-soft-primary disabled"> <i class="uil uil-shopping-cart-alt"></i> </div>
                  <h4 class="card-title">Premium Plan</h4>
                  <div class="prices text-dark">
                    <div class="price price-show"><span class="price-currency">$</span><span class="price-value">19</span> <span class="price-duration">month</span></div>
                    <div class="price price-hide price-hidden"><span class="price-currency">$</span><span class="price-value">199</span> <span class="price-duration">year</span></div>
                  </div>
                  <!--/.prices -->
                  <ul class="icon-list bullet-bg bullet-soft-primary mt-8 mb-9">
                    <li><i class="uil uil-check"></i><span><strong>5</strong> Projects </span></li>
                    <li><i class="uil uil-check"></i><span><strong>100K</strong> API Access </span></li>
                    <li><i class="uil uil-check"></i><span><strong>200MB</strong> Storage </span></li>
                    <li><i class="uil uil-check"></i><span> Weekly <strong>Reports</strong></span></li>
                    <li><i class="uil uil-times bullet-soft-red"></i><span> 7/24 <strong>Support</strong></span></li>
                  </ul>
                  <a href="#" class="btn btn-soft-primary rounded-pill">Choose Plan</a>
                </div>
                <!--/.card-body -->
              </div>
              <!--/.pricing -->
            </div>
            <!--/column -->
            <div class="col-md-6 col-lg-3">
              <div class="pricing card bg-soft-primary">
                <div class="card-body">
                  <div class="icon btn btn-circle btn-lg btn-primary disabled"> <i class="uil uil-store"></i> </div>
                  <h4 class="card-title">Corporate Plan</h4>
                  <div class="prices text-dark">
                    <div class="price price-show"><span class="price-currency">$</span><span class="price-value">29</span> <span class="price-duration">month</span></div>
                    <div class="price price-hide price-hidden"><span class="price-currency">$</span><span class="price-value">299</span> <span class="price-duration">year</span></div>
                  </div>
                  <!--/.prices -->
                  <ul class="icon-list bullet-bg bullet-primary mt-8 mb-9">
                    <li><i class="uil uil-check"></i><span><strong>20</strong> Projects </span></li>
                    <li><i class="uil uil-check"></i><span><strong>300K</strong> API Access </span></li>
                    <li><i class="uil uil-check"></i><span><strong>500MB</strong> Storage </span></li>
                    <li><i class="uil uil-check"></i><span> Weekly <strong>Reports</strong></span></li>
                    <li><i class="uil uil-check"></i><span> 7/24 <strong>Support</strong></span></li>
                  </ul>
                  <a href="#" class="btn btn-primary rounded-pill">Choose Plan</a>
                </div>
                <!--/.card-body -->
              </div>
              <!--/.pricing -->
            </div>
            <!--/column -->
            <div class="col-md-6 col-lg-3">
              <div class="pricing card shadow-none">
                <div class="card-body">
                  <div class="icon btn btn-circle btn-lg btn-soft-primary disabled"> <i class="uil uil-store-alt"></i> </div>
                  <h4 class="card-title">Community Plan</h4>
                  <div class="prices text-dark">
                    <div class="price price-show"><span class="price-currency">$</span><span class="price-value">49</span> <span class="price-duration">month</span></div>
                    <div class="price price-hide price-hidden"><span class="price-currency">$</span><span class="price-value">499</span> <span class="price-duration">year</span></div>
                  </div>
                  <!--/.prices -->
                  <ul class="icon-list bullet-bg bullet-soft-primary mt-8 mb-9">
                    <li><i class="uil uil-check"></i><span><strong>90</strong> Projects </span></li>
                    <li><i class="uil uil-check"></i><span><strong>900K</strong> API Access </span></li>
                    <li><i class="uil uil-check"></i><span><strong>900MB</strong> Storage </span></li>
                    <li><i class="uil uil-check"></i><span> Weekly <strong>Reports</strong> </span></li>
                    <li><i class="uil uil-check"></i><span> 7/24 <strong>Support</strong></span></li>
                  </ul>
                  <a href="#" class="btn btn-soft-primary rounded-pill">Choose Plan</a>
                </div>
                <!--/.card-body -->
              </div>
              <!--/.pricing -->
            </div>
          </div>
          <!--/.row -->
        </div>
        <!--/.pricing-wrapper -->
      </div>
      <!-- /.container -->
    </section>
		    <!-- /section -->
		    
		    <section id="snippet-41" class="wrapper bg-light wrapper-border">
	      <div class="container pt-15 pt-md-17 pb-11 pb-md-12">
	        <h2 class="display-4 mb-3">Our Pricing</h2>
	        <p class="lead fs-lg">We offer <span class="underline">great prices</span>, premium and quality products for your business.</p>
	        <div class="row">
	          <div class="col-lg-4">
	            <p>Enjoy a <a href="#" class="hover">free 30-day trial</a> and experience the full service. No credit card required!</p>
	          </div>
	          <!--/column -->
	        </div>
	        <!--/.row -->
	        <a href="#" class="btn btn-primary rounded-pill mt-2">See All Prices</a>
	        <div class="table-responsive mt-10 mt-lg-0">
	          <table class="table table-borderless table-striped text-center">
	            <thead>
	              <tr>
	                <th class="w-25"></th>
	                <th>
	                  <div class="h4 mb-1">Basic Plan</div>
	                  <div class="fs-15 fw-normal text-secondary">$9 / Monthly</div>
	                </th>
	                <th>
	                  <div class="h4 mb-1">Premium Plan</div>
	                  <div class="fs-15 fw-normal text-secondary">$19 / Monthly</div>
	                </th>
	                <th>
	                  <div class="h4 mb-1">Corporate Plan</div>
	                  <div class="fs-15 fw-normal text-secondary">$29 / Monthly</div>
	                </th>
	                <th>
	                  <div class="h4 mb-1">Business Plan</div>
	                  <div class="fs-15 fw-normal text-secondary">$49 / Monthly</div>
	                </th>
	              </tr>
	            </thead>
	            <tbody>
	              <tr>
	                <td class="option text-start">Project</td>
	                <td>1</td>
	                <td>5</td>
	                <td>20</td>
	                <td>90</td>
	              </tr>
	              <tr>
	                <td class="option text-start">API Access</td>
	                <td>100K</td>
	                <td>200K</td>
	                <td>300K</td>
	                <td>900K</td>
	              </tr>
	              <tr>
	                <td class="option text-start">Storage</td>
	                <td>100MB</td>
	                <td>200MB</td>
	                <td>500MB</td>
	                <td>900MB</td>
	              </tr>
	              <tr>
	                <td class="option text-start">Weekly Reports</td>
	                <td>-</td>
	                <td><i class="uil uil-check bg-pale-primary text-primary rounded-circle p-1"></i></td>
	                <td><i class="uil uil-check bg-pale-primary text-primary rounded-circle p-1"></i></td>
	                <td><i class="uil uil-check bg-pale-primary text-primary rounded-circle p-1"></i></td>
	              </tr>
	              <tr>
	                <td class="option text-start">24/7 Support</td>
	                <td>-</td>
	                <td>-</td>
	                <td><i class="uil uil-check bg-pale-primary text-primary rounded-circle p-1"></i></td>
	                <td><i class="uil uil-check bg-pale-primary text-primary rounded-circle p-1"></i></td>
	              </tr>
	            </tbody>
	            <tfoot>
	              <tr>
	                <th class="w-25"></th>
	                <th><a href="#" class="btn btn-soft-primary rounded-pill mt-1">Choose Plan</a></th>
	                <th><a href="#" class="btn btn-soft-primary rounded-pill mt-1">Choose Plan</a></th>
	                <th><a href="#" class="btn btn-soft-primary rounded-pill mt-1">Choose Plan</a></th>
	                <th><a href="#" class="btn btn-soft-primary rounded-pill mt-1">Choose Plan</a></th>
	              </tr>
	            </tfoot>
	          </table>
	        </div>
	        <!-- /.table-responsive -->
	      </div>
	      <!-- /.container -->
	      
	    </section>
	   		<!-- /section -->
	    
	    	<section id="snippet-1" class="wrapper bg-light wrapper-border">
      <div class="container pt-15 pt-md-17 pb-13 pb-md-15">
        <h2 class="display-4 mb-3 text-center">Our Journal</h2>
        <p class="lead fs-lg mb-10 text-center px-md-16 px-lg-21 px-xl-0">Here are the latest company news from our blog that got the most attention.</p>
        <div class="carousel owl-carousel blog grid-view" data-margin="30" data-dots="true" data-autoplay="false" data-autoplay-timeout="5000" data-responsive='{"0":{"items": "1"}, "768":{"items": "2"}, "992":{"items": "2"}, "1200":{"items": "3"}}'>
          <div class="item">
            <article>
              <figure class="overlay overlay-1 hover-scale rounded mb-5"><a href="#"> <img src="/resources/assets/img/photos/b4.jpg" alt="" /></a>
                <figcaption>
                  <h5 class="from-top mb-0">Read More</h5>
                </figcaption>
              </figure>
              <div class="post-header">
                <div class="post-category text-line">
                  <a href="#" class="hover" rel="category">Coding</a>
                </div>
                <!-- /.post-category -->
                <h2 class="post-title h3 mt-1 mb-3"><a class="link-dark" href="../../blog-post.html">Ligula tristique quis risus</a></h2>
              </div>
              <!-- /.post-header -->
              <div class="post-footer">
                <ul class="post-meta">
                  <li class="post-date"><i class="uil uil-calendar-alt"></i><span>14 Apr 2021</span></li>
                  <li class="post-comments"><a href="#"><i class="uil uil-comment"></i>4</a></li>
                </ul>
                <!-- /.post-meta -->
              </div>
              <!-- /.post-footer -->
            </article>
            <!-- /article -->
          </div>
          <!-- /.item -->
          <div class="item">
            <article>
              <figure class="overlay overlay-1 hover-scale rounded mb-5"><a href="#"> <img src="/resources/assets/img/photos/b5.jpg" alt="" /></a>
                <figcaption>
                  <h5 class="from-top mb-0">Read More</h5>
                </figcaption>
              </figure>
              <div class="post-header">
                <div class="post-category text-line">
                  <a href="#" class="hover" rel="category">Workspace</a>
                </div>
                <!-- /.post-category -->
                <h2 class="post-title h3 mt-1 mb-3"><a class="link-dark" href="../../blog-post.html">Nullam id dolor elit id nibh</a></h2>
              </div>
              <!-- /.post-header -->
              <div class="post-footer">
                <ul class="post-meta">
                  <li class="post-date"><i class="uil uil-calendar-alt"></i><span>29 Mar 2021</span></li>
                  <li class="post-comments"><a href="#"><i class="uil uil-comment"></i>3</a></li>
                </ul>
                <!-- /.post-meta -->
              </div>
              <!-- /.post-footer -->
            </article>
            <!-- /article -->
          </div>
          <!-- /.item -->
          <div class="item">
            <article>
              <figure class="overlay overlay-1 hover-scale rounded mb-5"><a href="#"> <img src="/resources/assets/img/photos/b6.jpg" alt="" /></a>
                <figcaption>
                  <h5 class="from-top mb-0">Read More</h5>
                </figcaption>
              </figure>
              <div class="post-header">
                <div class="post-category text-line">
                  <a href="#" class="hover" rel="category">Meeting</a>
                </div>
                <!-- /.post-category -->
                <h2 class="post-title h3 mt-1 mb-3"><a class="link-dark" href="../../blog-post.html">Ultricies fusce porta elit</a></h2>
              </div>
              <!-- /.post-header -->
              <div class="post-footer">
                <ul class="post-meta">
                  <li class="post-date"><i class="uil uil-calendar-alt"></i><span>26 Feb 2021</span></li>
                  <li class="post-comments"><a href="#"><i class="uil uil-comment"></i>6</a></li>
                </ul>
                <!-- /.post-meta -->
              </div>
              <!-- /.post-footer -->
            </article>
            <!-- /article -->
          </div>
          <!-- /.item -->
          <div class="item">
            <article>
              <figure class="overlay overlay-1 hover-scale rounded mb-5"><a href="#"> <img src="/resources/assets/img/photos/b7.jpg" alt="" /></a>
                <figcaption>
                  <h5 class="from-top mb-0">Read More</h5>
                </figcaption>
              </figure>
              <div class="post-header">
                <div class="post-category text-line">
                  <a href="#" class="hover" rel="category">Business Tips</a>
                </div>
                <!-- /.post-category -->
                <h2 class="post-title h3 mt-1 mb-3"><a class="link-dark" href="../../blog-post.html">Morbi leo risus porta eget</a></h2>
              </div>
              <div class="post-footer">
                <ul class="post-meta">
                  <li class="post-date"><i class="uil uil-calendar-alt"></i><span>7 Jan 2021</span></li>
                  <li class="post-comments"><a href="#"><i class="uil uil-comment"></i>2</a></li>
                </ul>
                <!-- /.post-meta -->
              </div>
              <!-- /.post-footer -->
            </article>
            <!-- /article -->
          </div>
          <!-- /.item -->
        </div>
        <!-- /.owl-carousel -->
      </div>
      <!-- /.container -->
      
    </section>
    		<!-- /section -->
    
    		<section class="wrapper bg-dark text-white">
			    <div class="container pt-14 pt-md-16 text-center">
			      <div class="row">
			        <div class="col-md-10 col-lg-9 col-xl-8 col-xxl-7 mx-auto">
			          <h2 class="display-3 text-white mt-3 mb-3 px-lg-8">Have a Question?</h2>
			          <p class="lead fs-lg mb-6">Everything you need to create your next unique and professional website, including impressive and ready-made blocks and pages.</p>
			          <a href="https://1.envato.market/NKGrx2" target="_blank" class="btn btn-lg btn-white rounded-pill mb-10">Buy Sandbox</a>
			        </div>
			        <!-- /column -->
			      </div>
			      <!-- /.row -->
			      <img class="img-fluid" src="/resources/assets/img/demos/f1.png" srcset="../../assets/img/demos/f1@2x.png 2x" alt="" />
			    </div>
			    <!-- /.container -->
			  </section>
			  <!-- /section -->
			  
			<section id="snippet-2" class="wrapper bg-light wrapper-border">
		      <div class="container pt-15 pt-md-17 pb-13 pb-md-15">
		        <h2 class="display-4 mb-3">How We Do It?</h2>
		        <p class="lead fs-lg mb-8">We make your spending <span class="underline">stress-free</span> for you to have the perfect control.</p>
		        <div class="row gx-lg-8 gx-xl-12 gy-6 process-wrapper line">
		          <div class="col-md-6 col-lg-3"> <span class="icon btn btn-circle btn-lg btn-soft-primary disabled mb-4"><span class="number">01</span></span>
		            <h4 class="mb-1">Concept</h4>
		            <p class="mb-0">Nulla vitae elit libero elit non porta gravida eget metus cras. Aenean eu leo quam. Pellentesque ornare.</p>
		          </div>
		          <!--/column -->
		          <div class="col-md-6 col-lg-3"> <span class="icon btn btn-circle btn-lg btn-primary disabled mb-4"><span class="number">02</span></span>
		            <h4 class="mb-1">Prepare</h4>
		            <p class="mb-0">Vestibulum id ligula porta felis euismod semper. Sed posuere consectetur est at lobortis.</p>
		          </div>
		          <!--/column -->
		          <div class="col-md-6 col-lg-3"> <span class="icon btn btn-circle btn-lg btn-soft-primary disabled mb-4"><span class="number">03</span></span>
		            <h4 class="mb-1">Retouch</h4>
		            <p class="mb-0">Integer posuere erat a ante venenatis dapibus posuere velit aliquet. Nulla vitae elit libero.</p>
		          </div>
		          <!--/column -->
		          <div class="col-md-6 col-lg-3"> <span class="icon btn btn-circle btn-lg btn-soft-primary disabled mb-4"><span class="number">04</span></span>
		            <h4 class="mb-1">Finalize</h4>
		            <p class="mb-0">Integer posuere erat, consectetur adipiscing elit. Fusce dapibus, tellus ac cursus commodo.</p>
		          </div>
		          <!--/column -->
		        </div>
		        <!--/.row -->
		      </div>
		      <!-- /.container -->
		    </section>
		    <!-- /section -->
    
        </div>
        <!-- /column -->
      </div>
      <!-- /.row -->
    </div>
    <!-- /.container -->
<!DOCTYPE html>
<html>

<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, height=device-height, initial-scale=1.0, maximum-scale=1.0" />
  
<link rel="stylesheet" href="/resources/assets/css/plugins.css">
  <link rel="stylesheet" href="/resources/assets/css/style.css">
  <link rel="preload" href="/resources/assets/css/fonts/dm.css" as="style" onload="this.rel='stylesheet'">
  <script defer src="/resources/assets/fontawesome-free-5.15.4-web/js/all.js"></script>
  
  
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.4.0/css/font-awesome.min.css">
  <link rel="stylesheet" href="/resources/froala_editor/css/froala_editor.css">
  <link rel="stylesheet" href="/resources/froala_editor/css/froala_style.css">
  <link rel="stylesheet" href="/resources/froala_editor/css/plugins/code_view.css">
  <link rel="stylesheet" href="/resources/froala_editor/css/plugins/colors.css">
  <link rel="stylesheet" href="/resources/froala_editor/css/plugins/emoticons.css">
  <link rel="stylesheet" href="/resources/froala_editor/css/plugins/image_manager.css">
  <link rel="stylesheet" href="/resources/froala_editor/css/plugins/image.css">
  <link rel="stylesheet" href="/resources/froala_editor/css/plugins/line_breaker.css">
  <link rel="stylesheet" href="/resources/froala_editor/css/plugins/table.css">
  <link rel="stylesheet" href="/resources/froala_editor/css/plugins/char_counter.css">
  <link rel="stylesheet" href="/resources/froala_editor/css/plugins/video.css">
  <%-- <link rel="stylesheet" href="/resources/froala_editor/css/plugins/fullscreen.css">
  <link rel="stylesheet" href="/resources/froala_editor/css/plugins/file.css"> --%>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/codemirror/5.3.0/codemirror.min.css">
  
  
  <style>
    body {
      text-align: center;
    }

    div#editor {
      width: 81%;
      margin: auto;
      text-align: left;
    }
  </style>
</head>

<body>
  
  <div id="editor">
    <!-- <div id='edit' style="margin-top: 10px;">
      
      <div class="content-wrapper">
      	<section id="snippet-" class="wrapper">
            <h2 class="mb-5">Overview</h2>
            <div class="card">
              <div class="card-body">
                <p>This guide will help you get started with Sandbox. All the information regarding file structure, build tools, components, credits, license and FAQ can be found here.</p>
                <p>If you have any questions that are beyond the scope of this help documentation, please feel free to contact us with the links below and please don't forget to provide your website URL.</p>
                <a href="https://1.envato.market/VKeok" class="btn btn-primary rounded-pill me-2" target="_blank">Contact Form</a>
                <a href="https://1.envato.market/ZdVOOX" class="btn btn-soft-primary rounded-pill" target="_blank">Discussions Page</a>
                <div class="card bg-soft-blue shadow-lg card-border-start border-soft-blue text-navy mt-10">
                  <div class="card-body">
                    <p><strong>Please remember...</strong></p>
                    <ul class="unordered-list mb-0">
                      <li>Requests sent during weekends or on holidays will be replied on business days.</li>
                      <li>We only provide support for the issues related to the features that are included in the template. Debugging or providing guides on how to make custom modifications are not part of our support. Thank you for understanding.</li>
                    </ul>
                  </div>
                  /.card-body
                </div>
                /.card
              </div>
              /.card-body
            </div>
            /.card
          </section>
		</div>
	
	</div>
	
	<div id='edit1' style="margin-top: 10px;">
      
      <div class="content-wrapper">
      	<section id="snippet-2" class="wrapper py-16">
            <h2 class="mb-5">Accordion with Icon</h2>
            <p class="lead mb-8">Omit the <code class="code">data-bs-parent</code> attribute on each <code class="code">.accordion-collapse</code> to make accordion items stay open when another item is opened.</p>
            <div class="card">
              <div class="card-body mb-n2">
                <div class="accordion accordion-wrapper" id="accordionIconExample">
                  <div class="card accordion-item icon">
                    <div class="card-header" id="headingIconOne">
                      <button class="accordion-button" data-bs-toggle="collapse" data-bs-target="#collapseIconOne" aria-expanded="true" aria-controls="collapseIconOne"><span><i class="uil uil-shield-exclamation"></i></span>Secure Payments</button>
                    </div>
                    /.card-header
                    <div id="collapseIconOne" class="accordion-collapse collapse show" aria-labelledby="headingIconOne" data-bs-parent="#accordionIconExample">
                      <div class="card-body">
                        <p>Fusce dapibus, tellus ac cursus commodo, tortor mauris condimentum nibh, ut fermentum massa justo sit amet risus. Cras mattis consectetur purus sit amet fermentum. Praesent commodo cursus magna, vel.</p>
                      </div>
                      /.card-body
                    </div>
                    /.accordion-collapse
                  </div>
                  /.accordion-item
                  <div class="card accordion-item icon">
                    <div class="card-header" id="headingIconTwo">
                      <button class="collapsed" data-bs-toggle="collapse" data-bs-target="#collapseIconTwo" aria-expanded="false" aria-controls="collapseIconTwo"><span><i class="uil uil-check-circle"></i></span>Daily Updates</button>
                    </div>
                    /.card-header
                    <div id="collapseIconTwo" class="accordion-collapse collapse" aria-labelledby="headingIconTwo" data-bs-parent="#accordionIconExample">
                      <div class="card-body">
                        <p>Fusce dapibus, tellus ac cursus commodo, tortor mauris condimentum nibh, ut fermentum massa justo sit amet risus. Cras mattis consectetur purus sit amet fermentum. Praesent commodo cursus magna, vel.</p>
                      </div>
                      /.card-body
                    </div>
                    /.accordion-collapse
                  </div>
                  /.accordion-item
                  <div class="card accordion-item icon">
                    <div class="card-header" id="headingIconThree">
                      <button class="collapsed" data-bs-toggle="collapse" data-bs-target="#collapseIconThree" aria-expanded="false" aria-controls="collapseIconThree"><span><i class="uil uil-chart-line"></i></span>Market Research</button>
                    </div>
                    /.card-header
                    <div id="collapseIconThree" class="accordion-collapse collapse" aria-labelledby="headingIconThree" data-bs-parent="#accordionIconExample">
                      <div class="card-body">
                        <p>Fusce dapibus, tellus ac cursus commodo, tortor mauris condimentum nibh, ut fermentum massa justo sit amet risus. Cras mattis consectetur purus sit amet fermentum. Praesent commodo cursus magna, vel.</p>
                      </div>
                      /.card-body
                    </div>
                    /.accordion-collapse
                  </div>
                  /.accordion-item
                </div>
                /.accordion
              </div>
              /.card-body
              <div class="card-footer position-relative">
                <a class="collapse-link collapsed stretched-link" data-bs-toggle="collapse" href="#collapse-3">View example's code</a>
              </div>
              /.card-footer
              
            </div>
            /.card
          </section>
		</div>
	
	</div> -->
	
	<div id='edit3' style="margin-top: 10px;">
      

		
		<body>
		  <div class="content-wrapper">
		    
			<div class="container">
		      <div class="row">
		      
		      	<div class="col-xl-9 order-xl-2">
		      	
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
				    
				    <section class="wrapper bg-light">
				      <div class="container">
				        <div class="row gx-lg-8 gx-xl-12 gy-10 align-items-center">
				          <div class="col-lg-7 order-lg-2">
				            <figure><img class="w-auto" src="/resources/assets/img/illustrations/i8.png" srcset="/resources/assets/img/illustrations/i8@2x.png 2x" alt="" /></figure>
				          </div>
				          <!--/column -->
				          <div class="col-lg-5">
				            <h2 class="fs-16 text-uppercase text-muted mb-3">Our Solutions</h2>
				            <h3 class="display-4 mb-5">We make your spending stress-free for you to have the perfect control.</h3>
				            <p class="mb-6">Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Cras justo odio, dapibus ac facilisis in, egestas eget quam. Praesent commodo cursus.</p>
				            <div class="row gy-3">
				              <div class="col-xl-6">
				                <ul class="icon-list bullet-bg bullet-soft-primary mb-0">
				                  <li><span><i class="uil uil-check"></i></span><span>Aenean quam ornare. Curabitur blandit.</span></li>
				                  <li class="mt-3"><span><i class="uil uil-check"></i></span><span>Nullam quis risus eget urna mollis ornare.</span></li>
				                </ul>
				              </div>
				              <!--/column -->
				              <div class="col-xl-6">
				                <ul class="icon-list bullet-bg bullet-soft-primary mb-0">
				                  <li><span><i class="uil uil-check"></i></span><span>Etiam porta euismod malesuada mollis.</span></li>
				                  <li class="mt-3"><span><i class="uil uil-check"></i></span><span>Vivamus sagittis lacus vel augue rutrum.</span></li>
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
				    
				    <section id="snippet-2" class="wrapper py-16">
		            <h2 class="mb-5">Accordion with Icon</h2>
		            <p class="lead mb-8">Omit the <code class="code">data-bs-parent</code> attribute on each <code class="code">.accordion-collapse</code> to make accordion items stay open when another item is opened.</p>
		            <div class="card">
		              <div class="card-body mb-n2">
		                <div class="accordion accordion-wrapper" id="accordionIconExample">
		                  <div class="card accordion-item icon">
		                    <div class="card-header" id="headingIconOne">
		                      <button class="accordion-button" data-bs-toggle="collapse" data-bs-target="#collapseIconOne" aria-expanded="true" aria-controls="collapseIconOne"><span><i class="uil uil-shield-exclamation"></i></span>Secure Payments</button>
		                    </div>
		                    <!--/.card-header -->
		                    <div id="collapseIconOne" class="accordion-collapse collapse show" aria-labelledby="headingIconOne" data-bs-parent="#accordionIconExample">
		                      <div class="card-body">
		                        <p>Fusce dapibus, tellus ac cursus commodo, tortor mauris condimentum nibh, ut fermentum massa justo sit amet risus. Cras mattis consectetur purus sit amet fermentum. Praesent commodo cursus magna, vel.</p>
		                      </div>
		                      <!--/.card-body -->
		                    </div>
		                    <!--/.accordion-collapse -->
		                  </div>
		                  <!--/.accordion-item -->
		                  <div class="card accordion-item icon">
		                    <div class="card-header" id="headingIconTwo">
		                      <button class="collapsed" data-bs-toggle="collapse" data-bs-target="#collapseIconTwo" aria-expanded="false" aria-controls="collapseIconTwo"><span><i class="uil uil-check-circle"></i></span>Daily Updates</button>
		                    </div>
		                    <!--/.card-header -->
		                    <div id="collapseIconTwo" class="accordion-collapse collapse" aria-labelledby="headingIconTwo" data-bs-parent="#accordionIconExample">
		                      <div class="card-body">
		                        <p>Fusce dapibus, tellus ac cursus commodo, tortor mauris condimentum nibh, ut fermentum massa justo sit amet risus. Cras mattis consectetur purus sit amet fermentum. Praesent commodo cursus magna, vel.</p>
		                      </div>
		                      <!--/.card-body -->
		                    </div>
		                    <!--/.accordion-collapse -->
		                  </div>
		                  <!--/.accordion-item -->
		                  <div class="card accordion-item icon">
		                    <div class="card-header" id="headingIconThree">
		                      <button class="collapsed" data-bs-toggle="collapse" data-bs-target="#collapseIconThree" aria-expanded="false" aria-controls="collapseIconThree"><span><i class="uil uil-chart-line"></i></span>Market Research</button>
		                    </div>
		                    <!--/.card-header -->
		                    <div id="collapseIconThree" class="accordion-collapse collapse" aria-labelledby="headingIconThree" data-bs-parent="#accordionIconExample">
		                      <div class="card-body">
		                        <p>Fusce dapibus, tellus ac cursus commodo, tortor mauris condimentum nibh, ut fermentum massa justo sit amet risus. Cras mattis consectetur purus sit amet fermentum. Praesent commodo cursus magna, vel.</p>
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
		                <a class="collapse-link collapsed stretched-link" data-bs-toggle="collapse" href="#collapse-3">View example's code</a>
		              </div>
		              <!--/.card-footer -->
		              
		            </div>
		            <!--/.card -->
		          </section>
		      	
		      	</div>
		      </div>
		    </div>    
		    
		  </div>
		  <!-- /.content-wrapper -->
		  
		  <div class="progress-wrap">
		    <svg class="progress-circle svg-content" width="100%" height="100%" viewBox="-1 -1 102 102">
		      <path d="M50,1 a49,49 0 0,1 0,98 a49,49 0 0,1 0,-98" />
		    </svg>
		  </div>
		  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-ka7Sk0Gln4gmtz2MlQnikT1wXgYsOg+OMhuP+IlRH9sENBO0LRn5q+8nbTov4+1p" crossorigin="anonymous"></script>
		  <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.6.0/jquery.min.js" integrity="sha512-894YE6QWD5I59HgZOGReFYm4dnWc1Qt5NtvYSaNcOP+u1T9qYdvdihz0PPSiiqn/+/3e7Jo4EaG7TubfWGUrMQ==" crossorigin="anonymous"></script>
		  <script src="/resources/assets/js/plugins.js"></script>
		  <script src="/resources/assets/js/theme.js"></script>
		</body>

	
	</div>
    
  
  	
  </div>
  
  <%-- <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-ka7Sk0Gln4gmtz2MlQnikT1wXgYsOg+OMhuP+IlRH9sENBO0LRn5q+8nbTov4+1p" crossorigin="anonymous"></script>
  <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.6.0/jquery.min.js" integrity="sha512-894YE6QWD5I59HgZOGReFYm4dnWc1Qt5NtvYSaNcOP+u1T9qYdvdihz0PPSiiqn/+/3e7Jo4EaG7TubfWGUrMQ==" crossorigin="anonymous"></script>
  <script src="/resources/assets/js/plugins.js"></script>
  <script src="/resources/assets/js/theme.js"></script> --%>

  <script type="text/javascript" src="https://cdnjs.cloudflare.com/ajax/libs/codemirror/5.3.0/codemirror.min.js"></script>
  <script type="text/javascript" src="https://cdnjs.cloudflare.com/ajax/libs/codemirror/5.3.0/mode/xml/xml.min.js"></script>

  <script type="text/javascript" src="/resources/froala_editor/js/froala_editor.min.js"></script>
  <script type="text/javascript" src="/resources/froala_editor/js/plugins/align.min.js"></script>
  <script type="text/javascript" src="/resources/froala_editor/js/plugins/code_beautifier.min.js"></script>
  <script type="text/javascript" src="/resources/froala_editor/js/plugins/code_view.min.js"></script>
  <script type="text/javascript" src="/resources/froala_editor/js/plugins/colors.min.js"></script>
  <script type="text/javascript" src="/resources/froala_editor/js/plugins/draggable.min.js"></script>
  <script type="text/javascript" src="/resources/froala_editor/js/plugins/emoticons.min.js"></script>
  <script type="text/javascript" src="/resources/froala_editor/js/plugins/font_size.min.js"></script>
  <script type="text/javascript" src="/resources/froala_editor/js/plugins/font_family.min.js"></script>
  <script type="text/javascript" src="/resources/froala_editor/js/plugins/image.min.js"></script>
  <script type="text/javascript" src="/resources/froala_editor/js/plugins/file.min.js"></script>
  <script type="text/javascript" src="/resources/froala_editor/js/plugins/image_manager.min.js"></script>
  <script type="text/javascript" src="/resources/froala_editor/js/plugins/line_breaker.min.js"></script>
  <script type="text/javascript" src="/resources/froala_editor/js/plugins/link.min.js"></script>
  <script type="text/javascript" src="/resources/froala_editor/js/plugins/lists.min.js"></script>
  <script type="text/javascript" src="/resources/froala_editor/js/plugins/paragraph_format.min.js"></script>
  <script type="text/javascript" src="/resources/froala_editor/js/plugins/paragraph_style.min.js"></script>
  <script type="text/javascript" src="/resources/froala_editor/js/plugins/video.min.js"></script>
  <script type="text/javascript" src="/resources/froala_editor/js/plugins/table.min.js"></script>
  <script type="text/javascript" src="/resources/froala_editor/js/plugins/url.min.js"></script>
  <script type="text/javascript" src="/resources/froala_editor/js/plugins/entities.min.js"></script>
  <script type="text/javascript" src="/resources/froala_editor/js/plugins/char_counter.min.js"></script>
  <script type="text/javascript" src="/resources/froala_editor/js/plugins/inline_style.min.js"></script>
  <script type="text/javascript" src="/resources/froala_editor/js/plugins/save.min.js"></script>
  <%-- <script type="text/javascript" src="/resources/froala_editor/js/plugins/fullscreen.min.js"></script>
  <script type="text/javascript" src="/resources/froala_editor/js/plugins/quote.min.js"></script> --%>
  

  <script>
    /* (function () {
    	new FroalaEditor('#edit, #edit1', {})
        new FroalaEditor('#edit3', {
        	fullPage: true
        })
    })() */
    (function () {
        new FroalaEditor("#edit3", {
          fullPage: true
        })
      })()
  </script>
</body>

</html>
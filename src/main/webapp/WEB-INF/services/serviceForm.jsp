							<form class="contact-form needs-validation" method="post" name="google-sheet" action="/services/submitServiceRequest" novalidate>
								<input type="hidden" name="service.id" value="${service.id }" />
								<input type="hidden" name="service.name" value="${service.name }" />
								<input type="hidden" name="url" id="url" />
								<input type="hidden" name="userIp" id="userIp" />
								<input type="hidden" name="date" id="cdate" />
								
                  				<div class="messages"></div>
                  					<div class="row gx-4">
                    					<div class="col-md-12">
                      						<div class="form-floating mb-4">
					                        	<input id="name" type="text" name="name" class="form-control" placeholder="Jane Doe" required>
						                        <label for="form_name">Your Name *</label>
						                        <div class="valid-feedback"> Looks good! </div>
						                        <div class="invalid-feedback"> Please enter valid name. </div>
                      						</div>
					                    </div>
					                    <!-- /column -->
					                    
					                    <div class="col-md-12">
                      						<div class="form-floating mb-4">
						                        <input type="tel" id="mobile" name="mobile" class="form-control" placeholder="Mobile Number" required pattern="[0-9]{10}" >
						                        <label for="form_mobile">Mobile Number *</label>
						                        <div class="valid-feedback"> Looks good! </div>
						                        <div class="invalid-feedback" id="mobileError"> Please enter valid mobile number. </div>
						                    </div>
						                </div>
						                <!-- /column -->
						                
						                <div class="col-md-12">
						                	<div class="form-floating mb-4">
						                        <input id="form_email" type="email" onchange="makeCaptchaRequired();" name="email" class="form-control" placeholder="jane.doe@example.com" required>
						                        <label for="form_email">Email *</label>
						                        <div class="valid-feedback"> Looks good! </div>
						                        <div class="invalid-feedback"> Please provide a valid email address. </div>
						                    </div>
						                </div>
						                <!-- /column -->
						                
						                <!-- <div class="col-md-12">
						                	<div class="form-select-wrapper mb-4">
						                    	<select class="form-select" id="form-select" name="department" required>
						                        	<option selected disabled value="">Select a Service</option>
							                        <option value="Sales">Sales</option>
							                        <option value="Marketing">Marketing</option>
							                        <option value="Customer Support">Customer Support</option>
						                        </select>
						                        <div class="valid-feedback"> Looks good! </div>
						                        <div class="invalid-feedback"> Please select a department. </div>
						                    </div>
						                </div> -->
						                <!-- /column -->
						               	
						               	<div class="col-12">
						               		<div class="captcha-required" style="display:none;color:#dc3545;" >Please select on captcha. </div>
						               		<div class="g-recaptcha" data-sitekey="6LeGMnokAAAAAOM4bmA6v5Rm70gX5eJJqzvTSzQW"></div>
						                	<!-- <input type="submit" class="btn btn-primary rounded-pill btn-send mb-3" value="Submit" /> -->
						                    <input type="submit" onclick="validateCaptcha();" class="sendBtn btn btn-primary btn-send w-100" value="Submit" />
						                    <!-- <p class="text-muted"><strong>*</strong> These fields are required.</p> -->
						                </div>
						                <!-- /column -->
						                
						            </div>
						            <!-- /.row -->
						        </form>
						        <!-- /form -->
								<script type="text/javascript">
							        n =  new Date();
									y = n.getFullYear();
									m = n.getMonth() + 1;
									d = n.getDate();
									document.getElementById("cdate").value = d + "/" + m + "/" + y;	
							</script>
							<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.3/jquery.min.js"></script>
							<script type="text/javascript">
								document.getElementById("url").value = window.location.href;	
								function makeCaptchaRequired() {
									$("textarea#g-recaptcha-response.g-recaptcha-response").prop("required",true);
								};
								function validateCaptcha(){
									if($("textarea#g-recaptcha-response.g-recaptcha-response").val()==""){
										$(".captcha-required").show();
									}else{
										$(".captcha-required").hide();
									}
								};
								
								const scriptURL = 'https://script.google.com/macros/s/AKfycbw7jZWOpYF1VTTGiO44TP9u6BemSUD5z0iZ-jCnrosmx7rYMhOh7GE-M-GnCgIoERchGQ/exec'
								const form = document.forms['google-sheet']

								form.addEventListener('submit', e => {
										
									
										e.preventDefault()
										fetch(scriptURL, { method: 'POST', body: new FormData(form)}).then(response => true)
										.catch(error => console.error('Error!', error.message))


								});




								</script>
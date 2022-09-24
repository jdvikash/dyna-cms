							<form class="contact-form needs-validation" method="post" action="/services/submitServiceRequest" novalidate>
								<input type="hidden" name="service.id" value="${service.id }" />
								<input type="hidden" name="service.name" value="${service.name }" />
								<input type="hidden" name="url" id="url" />
								<input type="hidden" name="userIp" id="userIp" />
								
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
						                        <input id="form_email" type="email" name="email" class="form-control" placeholder="jane.doe@example.com" required>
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
						                	<!-- <input type="submit" class="btn btn-primary rounded-pill btn-send mb-3" value="Submit" /> -->
						                    <input type="submit" class="btn btn-primary btn-send w-100" value="Submit" />
						                    <!-- <p class="text-muted"><strong>*</strong> These fields are required.</p> -->
						                </div>
						                <!-- /column -->
						                
						            </div>
						            <!-- /.row -->
						        </form>
						        <!-- /form -->
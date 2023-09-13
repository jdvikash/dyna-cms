<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="ISO-8859-1">
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta name="description"
	content="LegalPillers provides all types of Auditing/Assurance services which include tax audit, audit of a company, individual tax audit, stock audit & statutory audit of companies.">

<meta name="author" content="elemis">
<title>ITR Filing | Tax Audit Service | Statutory Audit of
	Companies</title>

<jsp:include page="header-links.jsp" />

<link rel="stylesheet" href="/resources/assets/css/custom.css">
<link rel="canonical" href="/services/itr-filing" />
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-GLhlTQ8iRABdZLl6O3oVMWSktQOp6b7In1Zl3/Jr59b6EGGoI1aFkw7cmDA6j6gD"
	crossorigin="anonymous">
<link
	href="https://www.debitam.com/wp-content/themes/debitam-uk/css/style.css?v=2.0"
	rel="stylesheet">

<script
	src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.0.0/jquery.min.js"></script>

<!-- jQuery Modal -->
<script
	src="https://cdnjs.cloudflare.com/ajax/libs/jquery-modal/0.9.1/jquery.modal.min.js"></script>
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/jquery-modal/0.9.1/jquery.modal.min.css" />

<style>
svg {
	max-height: 3vh;
	max-width: 3vw;
}

.item {
	height: auto !important;
}

.checked {
	color: orange;
}

.other-service-box {
	padding: 15px 35px;
    margin: 4px 10px 42px;
    background: linear-gradient(90deg, rgba(2,0,36,1) 0%, rgba(80,145,181,1) 0%, rgba(10,50,65,1) 100%) !important;
    border-bottom: 1px solid rgba(80,145,181,1);
    border-right: 1px solid rgba(80,145,181,1);
}

.modal a.close-modal {
	top: 15px !important;
	right: 30px !important;
}

.card.accordion-item.icon {
	margin-bottom: 1px;
	border: none;
	box-shadow: none;
	border-bottom: 1px solid #ccc;
	border-radius: 0;
}

.clients-img {
	background: #fff;
	border: 1px solid #e9e4e4;
	border-radius: 5px;
	box-shadow: 1px 1px 10px 1px #ccc;
	margin: 10pt !important;
}

li.nav-item {
	font-weight: bold;
}

.dropdown-item {
	font-weight: 700;
	letter-spacing: -.01rem;
	width: 100%;
	padding: .2rem 1.5rem;
	clear: both;
	font-weight: 500;
	color: #343f52;
	text-align: inherit;
	white-space: nowrap;
	background-color: transparent;
	border: 0;
	display: block;
	white-space: normal;
	font-size: 12pt;
}

.dropdown-item:hover,.dropdown-item:focus, .dropdown-item:active {
	background: transparent;
	color: #3f78e0;
}
p.mb-0.color-black {
    color: #fff !important;
}
.color-black.fw-semibold.mb-3.mt-4.h5 {
    color: #fff !important;
}

@media only screen and (max-width: 600px) {
  .who-do-help {
    width: 100%;
    text-align: left;
  }
  .header-title{
  	font-size: 35pt !important;
  }
  .book-now{
		margin-top: 10pt;
		margin-left: 30%;
  }
  iframe {
	 width: 80%;
  }
}
@media only screen and (min-width:801px) {
	.header-title{
		font-size: 45pt !important;
	}
	.book-now{
		margin-top: 30pt;
		margin-left: 44.5%;
	}
	iframe {
	 width: 100%;
  }
}

</style>
</head>

<body data-bs-spy="scroll" data-bs-target="#sidebar-nav">
	<div class="content-wrapper">
		<jsp:include page="../menubar3.jsp" />
		<div id="ex1" class="modal" style="background: transparent !important; box-shadow: none !important;top:45pt;width:100%;height:93%">
			<div class="card shadow-lg card-border-top border-primary">
				<div class="card-body">
					<h2 class="fs-20 text-uppercase text-navy">
					Get Instant Quote Free</h2>
					<jsp:include page="serviceForm.jsp" />
				</div>
			</div>
		</div>

		<section class="wrapper" style="background:linear-gradient(90deg, rgba(2,0,36,1) 0%, rgba(11,47,67,1) 69%, rgba(9,56,73,1) 77%)">
			<div class="container pt-8 pt-md-14">
				<div class="row gx-lg-0 gx-xl-8 gy-10 gy-md-13 gy-lg-0 mb-3 mb-md-5 mb-lg-8">
					<div class="col-lg-6 col-12">
						<div  class="main-content pt-2 pt-lg-0 pt-md-0 pt-sm-0 mb-3 mb-lg-0 mb-md-0 mb-sm-0 clearfix">
							<h1 class="header-title h1 fw-semibold display-5 m-0 lh-base" style="line-height:1.2 !important;color:#fff !important">
							Supercharge Your <u>Tax Benefits</u> with Us!</h1>
							<h2 class="fw-semibold fs-4" >
								<span class="full-price fs-1" style="color:tomato;">File ITR like a Pro!</span>
							</h2>
							<br/>
							<p class="l-height-35 fs-26 mb-0" style="color:#fff">
								Step into the <b>Hall of Tax Heroes!</b> Meet our <b>Elite Tax Champions</b> who Have Transformed Tax Filing System and <b>Shielded 
									Hard-Earned Money</b> of Tax Payers.
							</p>
							<br/>
							<a href="#ex1" rel="modal:open"
								class="btn btn-primary btn-lg rounded-pill"
								style="padding: 5pt 15pt;border:none !important; background: linear-gradient(90deg, rgba(2,0,36,1) 0%, rgba(80,145,181,1) 0%, rgba(10,50,65,1) 100%);font-weight:bold;">
								Book Now</a>
						</div>
					</div>
					<div class="col-lg-6 col-12">
						<div class="card shadow-lg mx-md-15 mx-xs-0 mb-4"
							style="border: none !important;">
							<div class="card-body">
								<h3 style="color: #0c3cba" class="">
									22,000+ <br /> Costumers Trust Us...
								</h3>
								<hr style="margin: 0 0" />
								<div class="carousel owl-carousel gap-small" data-margin="0"
									data-dots="true" data-autoplay="true"
									data-autoplayHoverPause="true" data-loop="true"
									data-autoplay-timeout="5000"
									data-responsive='{"0":{"items": "1"}, "768":{"items": "1"}, "992":{"items": "1"}, "1200":{"items": "1"}}'>

									<div class="item">
										<div class="item-inner">
											<blockquote class="icon mb-0">
												<h5 class="subject-line">I just love their service.</h5>
												<p>I just love their service. As i had Requested them
													for Filing ITR . Sneha Ma'am helped me out for the same ! I
													totally trust this company. And they did real quick !</p>
												<div class="blockquote-details">
													<img class="rounded-circle w-12"
														src="https://lh3.googleusercontent.com/a-/AD_cMMRcecS2OeMZyW60nQrQ0ACyUYC1Xnh1KyXAHUh3FYtd0MI=s40-c-rp-mo-br100"
														srcset="https://lh3.googleusercontent.com/a-/AD_cMMRcecS2OeMZyW60nQrQ0ACyUYC1Xnh1KyXAHUh3FYtd0MI=s40-c-rp-mo-br100 2x"
														alt="RA" />
													<div class="info">
														<h5 class="mb-1">Rohit Adhikary</h5>
														<span class="fa fa-star checked"></span> <span
															class="fa fa-star checked"></span> <span
															class="fa fa-star checked"></span> <span
															class="fa fa-star checked"></span> <span
															class="fa fa-star checked"></span>
													</div>
												</div>
											</blockquote>
										</div>
									</div>

									<div class="item">
										<div class="item-inner">
											<blockquote class="icon mb-0">
												<h5 class="subject-line">Definitely Encourage.</h5>
												<p>Thank you for so smooth ITR filling. Sneha Kapoor has
													helped a lot and gave clear detail and did the filling
													process on very short span of time.. I definitely encourage
													everyone to connect with them for ITR filling request.</p>
												<div class="blockquote-details">
													<img class="rounded-circle w-12"
														src="https://lh3.googleusercontent.com/a-/AD_cMMQgXYspqNo2lPSnII5jddhJqJzMCUZqrZWfg6W4_8Niew5-=s40-c-rp-mo-br100"
														srcset="https://lh3.googleusercontent.com/a-/AD_cMMQgXYspqNo2lPSnII5jddhJqJzMCUZqrZWfg6W4_8Niew5-=s40-c-rp-mo-br100 2x"
														alt="AS" />
													<div class="info">
														<h5 class="mb-1">Amit Singh</h5>
														<span class="fa fa-star checked"></span> <span
															class="fa fa-star checked"></span> <span
															class="fa fa-star checked"></span> <span
															class="fa fa-star checked"></span> <span
															class="fa fa-star checked"></span>
													</div>
												</div>
											</blockquote>
										</div>
									</div>

									<div class="item">
										<div class="item-inner">
											<blockquote class="icon mb-0">
												<h5 class="subject-line">Extremely professional.</h5>
												<p>Fabulous experience...I contacted them to file my
													ITR. I was scared earlier but they really handled
													everything proficiently. Extremely professional... Totally
													impressed.... Highly recommended.... Great job</p>
												<div class="blockquote-details">
													<img class="rounded-circle w-12"
														src="https://lh3.googleusercontent.com/a-/AD_cMMRPfNbbSPheb4mSts3Edhl-dHxtiYIV34rEpDM6YDxzFKc=s40-c-rp-mo-br100"
														srcset="https://lh3.googleusercontent.com/a-/AD_cMMRPfNbbSPheb4mSts3Edhl-dHxtiYIV34rEpDM6YDxzFKc=s40-c-rp-mo-br100 2x"
														alt="RS" />
													<div class="info">
														<h5 class="mb-1">Rahul Sharma</h5>
														<span class="fa fa-star checked"></span> <span
															class="fa fa-star checked"></span> <span
															class="fa fa-star checked"></span> <span
															class="fa fa-star checked"></span> <span
															class="fa fa-star checked"></span>
													</div>
												</div>
											</blockquote>
										</div>
									</div>

									<div class="item">
										<div class="item-inner">
											<blockquote class="icon mb-0">
												<h5 class="subject-line">Name fully justified.</h5>
												<p>Legal Pillars!! the name fully justifies to their
													work & solid assistance. This has been my second year with
													them & Sneha along with her team have handled my ITR needs
													quite aptly. Keep it up Guys !</p>
												<div class="blockquote-details">
													<img class="rounded-circle w-12"
														src="https://lh3.googleusercontent.com/a-/AD_cMMQ9skfnKPunj360CGaTD9xQhVvb7tFkihcDn7eENTKfrCg=s40-c-rp-mo-br100"
														srcset="https://lh3.googleusercontent.com/a-/AD_cMMQ9skfnKPunj360CGaTD9xQhVvb7tFkihcDn7eENTKfrCg=s40-c-rp-mo-br100 2x"
														alt="VP" />
													<div class="info">
														<h5 class="mb-1">Viraj Padma</h5>
														<span class="fa fa-star checked"></span> <span
															class="fa fa-star checked"></span> <span
															class="fa fa-star checked"></span> <span
															class="fa fa-star checked"></span> <span
															class="fa fa-star checked"></span>
													</div>
												</div>
											</blockquote>
										</div>
									</div>

									<div class="item">
										<div class="item-inner">
											<blockquote class="icon mb-0">
												<h5 class="subject-line">Highly recommended.</h5>
												<p>Sneha filed my ITR and the entire process was hassle
													free, highly recommend the services of legal pillers, they
													are very helpful.</p>
												<div class="blockquote-details">
													<img class="rounded-circle w-12"
														src="https://lh3.googleusercontent.com/a-/AD_cMMRTsMA--mW2fo0BWUN5auXREO1mvr-6c_wusCegfzqriw=s40-c-rp-mo-br100"
														srcset="https://lh3.googleusercontent.com/a-/AD_cMMRTsMA--mW2fo0BWUN5auXREO1mvr-6c_wusCegfzqriw=s40-c-rp-mo-br100 2x"
														alt="PS" />
													<div class="info">
														<h5 class="mb-1">Puja Singh</h5>
														<span class="fa fa-star checked"></span> <span
															class="fa fa-star checked"></span> <span
															class="fa fa-star checked"></span> <span
															class="fa fa-star checked"></span> <span
															class="fa fa-star checked"></span>
													</div>
												</div>
											</blockquote>
										</div>
									</div>
								</div>
								<svg viewBox="0 0 48 48"> <clipPath id="g"> <path
										d="M44.5 20H24v8.5h11.8C34.7 33.9 30.1 37 24 37c-7.2 0-13-5.8-13-13s5.8-13 13-13c3.1 0 5.9 1.1 8.1 2.9l6.4-6.4C34.6 4.1 29.6 2 24 2 11.8 2 2 11.8 2 24s9.8 22 22 22c11 0 21-8 21-22 0-1.3-.2-2.7-.5-4z" /> </clipPath> <g
										class="colors" clip-path="url(#g)"> <path fill="#FBBC05"
										d="M0 37V11l17 13z" /> <path fill="#EA4335"
										d="M0 11l17 13 7-6.1L48 14V0H0z" /> <path fill="#34A853"
										d="M0 37l30-23 7.9 1L48 0v48H0z" /> <path fill="#4285F4"
										d="M48 48L17 24l-4-3 35-10z" /> </g> </svg>
								<span style="color: #000;font-size: 12pt;">
								Excellent <span style="color: #00b67a" class="">4.5</span>
									rating from Google reviews
								</span>
								
							</div>
						</div>
					</div>
				</div>
			</div>
		</section>

		<section class="video mt-lg-5 mt-3 clearfix">
			<div class="container">
				<div class="row">
					<div class="col-lg-5 col-12 order-lg-2 order-md-2">
						<div class="info-pane  mt-lg-0 mt-3 clearfix">
							<div
								class="card shadow-lg ms-0 ms-lg-4 ms-md-4 ms-sm-4 mb-2 mb-lg-3 mb-md-3 mb-sm-3"
								style="border: none; box-shadow: 0 1rem 3rem rgba(var(- -bs-body-color-rgb), 0.1) !important;">
								<div class="card-body">
									<div class="hl mt-1 m-0 fs-18 fw-semibold">
										<img
											src="https://www.debitam.com/wp-content/themes/debitam-uk/image/home/digital-information-sharing.svg" />
										<span style="padding-left: 10pt">100% Secure Filing</span>
									</div>
								</div>
							</div>
							<div
								class="card shadow-lg ms-0 ms-lg-4 ms-md-4 ms-sm-4 mb-2 mb-lg-3 mb-md-3 mb-sm-3"
								style="border: none; box-shadow: 0 1rem 3rem rgba(var(- -bs-body-color-rgb), 0.1) !important;">
								<div class="card-body">
									<div class="hl mt-1 m-0 fs-18 fw-semibold">
										<img
											src="https://www.debitam.com/wp-content/themes/debitam-uk/image/home/3to5-turnaround.svg" />
										<span style="padding-left: 10pt">Deep Calculation</span>
									</div>
								</div>
							</div>
							<div
								class="card shadow-lg ms-0 ms-lg-4 ms-md-4 ms-sm-4 mb-2 mb-lg-3 mb-md-3 mb-sm-3"
								style="border: none; box-shadow: 0 1rem 3rem rgba(var(- -bs-body-color-rgb), 0.1) !important;">
								<div class="card-body">
									<div class="hl mt-1 m-0 fs-18 fw-semibold">
										<img
											src="https://www.debitam.com/wp-content/themes/debitam-uk/image/home/dedicated-account-manager.svg" />
										<span style="padding-left: 10pt">Extreme Expertise Uses</span>
									</div>
								</div>
							</div>
							<div
								class="card shadow-lg ms-0 ms-lg-4 ms-md-4 ms-sm-4 mb-2 mb-lg-3 mb-md-3 mb-sm-3"
								style=" border: none; box-shadow: 0 1rem 3rem rgba(var(- -bs-body-color-rgb), 0.1) !important;">
								<div class="card-body">
									<div class="hl mt-1 m-0 fs-18 fw-semibold">
										<img
											src="https://www.debitam.com/wp-content/themes/debitam-uk/image/home/no-monthly-contract.svg" />
										<span style="padding-left: 10pt">Result Speaks the Truth</span>
									</div>
								</div>
							</div>
						</div>
					</div>

					<div class="col-lg-7 col-12">
						<div class="card shadow-lg" style="border: none !important;">
							<div class="card-body">
								<div class="carousel owl-carousel gap-small" data-margin="0"
									data-dots="true" data-autoplay="true"
									data-autoplayHoverPause="true" data-loop="true"
									data-autoplay-timeout="2000"
									data-responsive='{"0":{"items": "1"}, "768":{"items": "1"}, "992":{"items": "1"}, "1200":{"items": "1"}}'>
									
									<div class="item" style="height:220pt !important">
										<img alt="ITR | LegalPiller" style="height:200pt !important;width:480pt !important"
														src="/resources/assets/img/Clients/itr/4.png"
														class="clients-img img-fluid mx-2 my-xl-0 mx-xl-2 lazyload">
									</div>
									<div class="item" style="height:220pt !important">
										<div class="item-inner">
											<img alt="ITR | LegalPiller" style="height:200pt !important;width:480pt !important"
														src="/resources/assets/img/Clients/itr/1.png"
														class="clients-img img-fluid mx-2 my-xl-0 mx-xl-2 lazyload">
										</div>
									</div>

									<div class="item" style="height:220pt !important">
										<div class="item-inner">
											<img alt="ITR | LegalPiller" style="height:200pt !important;width:480pt !important"
														src="/resources/assets/img/Clients/itr/2.png"
														class="clients-img img-fluid mx-2 my-xl-0 mx-xl-2 lazyload">
										</div>
									</div>

									<div class="item" style="height:220pt !important">
										<div class="item-inner">
											<img alt="ITR | LegalPiller" style="height:200pt !important;width:480pt !important"
														src="/resources/assets/img/Clients/itr/3.png"
														class="clients-img img-fluid mx-2 my-xl-0 mx-xl-2 lazyload">
										</div>
									</div>
									
									<div class="item" style="height:220pt !important">
										<img alt="ITR | LegalPiller" style="height:200pt !important;width:480pt !important"
														src="/resources/assets/img/Clients/itr/5.png"
														class="clients-img img-fluid mx-2 my-xl-0 mx-xl-2 lazyload">
									</div>
									<div class="item" style="height:220pt !important">
										<img alt="ITR | LegalPiller" style="height:200pt !important;width:480pt !important"
														src="/resources/assets/img/Clients/itr/6.png"
														class="clients-img img-fluid mx-2 my-xl-0 mx-xl-2 lazyload">
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>
			<a href="#ex1" rel="modal:open"
								class="book-now btn btn-primary btn-lg rounded-pill"
								style="padding: 5pt 15pt;border:none !important; background: linear-gradient(90deg, rgba(2,0,36,1) 0%, rgba(80,145,181,1) 0%, rgba(10,50,65,1) 100%);font-weight:bold;">
								Book Now</a>
		</section>
	</div>

	<section id="what-we-do" class="mb-5 clearfix">
		<div class="container">
			<div class="py-0 px-0 px-lg-5 px-md-0 px-sm-0">
				<div class="row align-items-center">
					<div class="col-lg-6 col-12">
						<img alt="Annual accounts and tax return" width="456px"
							height="528px"
							src="https://www.debitam.com/wp-content/themes/debitam-uk/image/home/what-we-do.svg"
							class="img-fluid lazyload">
					</div>
					<div class="col-lg-6 col-12">
						<h2 class="h2 mb-4 fw-semibold">Why ITR Filing Important?</h2>

						<p class="l-height-35">ITR Filing is important for a few key
							reasons. Firstly, it's a legal requirement. Secondly, it allows
							you to optimise your taxes by claiming deductions and exemptions,
							which can lower the amount of tax you owe. Thirdly, it promotes
							transparency in your financial records, helping you keep track of
							your income, expenses, and assets.</p>
					</div>
				</div>
			</div>
		</div>
		<a href="#ex1" rel="modal:open"
								class="book-now btn btn-primary btn-lg rounded-pill"
								style="padding: 5pt 15pt;border:none !important; background: linear-gradient(90deg, rgba(2,0,36,1) 0%, rgba(80,145,181,1) 0%, rgba(10,50,65,1) 100%);font-weight:bold;">
								Book Now</a>
	</section>

	<section id="how-it-works" class="clearfix">
		<div class="container">
			<h2 class="h2 mb-3 pt-4 fw-semibold text-center">How it Works</h2>

			<p class="fs-18 mb-5 text-center">In 4 easy and paperless steps;</p>

			<div class="row">
				<div class="col-lg-3 col-md-6 col-12">
					<div class="work-process text-center">
						<img alt="Information sharing" width="55px" height="55px"
							src="https://www.debitam.com/wp-content/themes/debitam-uk/image/home/how-it-works1.svg"
							class="lazyload">
						<h5 class="mb-0 mt-4 lh-base">
							Information<br /> sharing
						</h5>

						<div class="stp-a my-4"></div>
						<p class="mb-0 l-height-35">To file an Online Tax Return you
							have to share some basic details and documents. Basic documents
							related to ITR Return are PAN Card, bank Statement, Form 16,
							investment proofs, etc.</p>
					</div>
				</div>

				<div class="col-lg-3 col-md-6 col-12">
					<div class="work-process text-center">
						<img alt="Company Accounts & tax returns preparation" width="55px"
							height="55px"
							src="https://www.debitam.com/wp-content/themes/debitam-uk/image/home/how-it-works2.svg"
							class="lazyload">
						<h5 class="mb-0 mt-4 lh-base">
							Verification of<br />Documents
						</h5>
						<div class="stp-b w-25 my-4"></div>
						<p
							class="mb-0 one-off-para pe-0 pe-lg-5 pe-md-5 pe-sm-5 l-height-35">
							Thereafter our ITR Agents will identify whether you are eligible
							to File ITR Online or not. They may ask for additional
							information for your Tax Return.</p>
					</div>
				</div>

				<div class="col-lg-3 col-md-6 col-12">
					<div class="work-process text-center">
						<img alt="Review & approval of drafts" width="55px" height="55px"
							src="https://www.debitam.com/wp-content/themes/debitam-uk/image/home/how-it-works3.svg"
							class="lazyload">
						<h5 class="mb-0 mt-4 lh-base">
							Prepare <br />Computation
						</h5>

						<div class="stp-c my-4"></div>
						<p class="mb-0 l-height-35">After that professional will
							prepare Income Tax Return Computation based on documents and
							information provided. Once approved Income Tax File the will
							process further.</p>
					</div>
				</div>

				<div class="col-lg-3 col-md-6 col-12">
					<div class="work-process text-center">
						<img alt="Submission to HMRC & Companies House" width="55px"
							height="55px"
							src="https://www.debitam.com/wp-content/themes/debitam-uk/image/home/how-it-works4.svg"
							class="lazyload">
						<h5 class="mb-0 mt-4 lh-base">
							eFiling of <br />Income Tax
						</h5>

						<div class="stp-d w-50 my-4"></div>
						<p
							class="mb-0 one-off-para pe-0 pe-lg-5 pe-md-5 pe-sm-5 l-height-35">
							After that professional will e File Tax Return with IT
							Department. Our ITR Filing Consultants are experts and well
							versed and are having many years experience with them.</p>
					</div>
				</div>

			</div>
			<div
				class="see-video mt-lg-4 mt-4 mb-12 pt-0 pt-lg-4 pt-0 text-center">
				<!-- <a href="#ex1" rel="modal:open"
					class="btn btn-primary btn-sm rounded-pill"
					style="padding: 5pt 15pt; background: #0c3cba !important;">
					Send your enquiry</a> -->
			</div>
		</div>
		<a href="#ex1" rel="modal:open"
								class="book-now btn btn-primary btn-lg rounded-pill"
								style="padding: 5pt 15pt;border:none !important; background: linear-gradient(90deg, rgba(2,0,36,1) 0%, rgba(80,145,181,1) 0%, rgba(10,50,65,1) 100%);font-weight:bold;">
								Book Now</a>
	</section>

	<section id="trusted-partners" class="clearfix">
		<div class="container">
			<div class="text-center">
				<h2 class="fw-semibold mb-12">Trusted Partners</h2>
				<img alt="Trusted Partners | LegalPiller"
					src="/resources/assets/img/Clients/1-1.jpg"
					class="clients-img img-fluid mx-2 my-xl-0 mx-xl-2 lazyload">
				<img alt="Trusted Partners | LegalPiller"
					src="/resources/assets/img/Clients/2-1.jpg"
					class="clients-img img-fluid mx-2 my-xl-0 mx-xl-2 lazyload">
				<img class="clients-img img-fluid mx-2 my-xl-0 mx-xl-2"
					src="/resources/assets/img/Clients/3.jpg"
					alt="Trusted Partners | LegalPiller"> <img
					class="img-fluid mx-2 my-xl-0 mx-xl-2"
					src="/resources/assets/img/Clients/4.jpg"
					alt="Trusted Partners | LegalPiller"> <img
					class="clients-img img-fluid mx-2 my-xl-0 mx-xl-2"
					src="/resources/assets/img/Clients/cu.jpg"
					alt="Trusted Partners | LegalPiller"> <img
					alt="Trusted Partners | LegalPiller"
					src="/resources/assets/img/Clients/ekmanch.jpg"
					class="clients-img img-fluid mx-2 my-xl-0 mx-xl-2 lazyload">
				<img alt="Trusted Partners | LegalPiller"
					src="/resources/assets/img/Clients/Redpeaks.jpg"
					class="clients-img img-fluid mx-2 my-xl-0 mx-xl-2 lazyload">
				<img alt="Trusted Partners | LegalPiller"
					src="/resources/assets/img/Clients/toybulk.jpg"
					class="clients-img img-fluid mx-2 my-xl-0 mx-xl-2 lazyload">
			</div>
		</div>
		<a href="#ex1" rel="modal:open"
								class="book-now btn btn-primary btn-lg rounded-pill"
								style="padding: 5pt 15pt;border:none !important; background: linear-gradient(90deg, rgba(2,0,36,1) 0%, rgba(80,145,181,1) 0%, rgba(10,50,65,1) 100%);font-weight:bold;">
								Book Now</a>
	</section>

	<section style="background: linear-gradient(90deg, rgba(2,0,36,1) 0%, rgba(11,47,67,1) 69%, rgba(9,56,73,1) 77%); margin-top: 50pt;"
		id="who-do-we-help-you" class="clearfix">
		<div class="container">
			<h2 class="h2 fw-semibold text-center mb-lg-5 mb-md-5 mt-12" style="color:#fff">Who do we help to</h2>
			<ul
				class="do-more-help-list  m-0 p-0 list-unstyled l-height-35 text-center">
				<li
					style="margin-bottom:5pt;padding: 10pt 25pt; border-radius: 10pt; background: linear-gradient(90deg, rgba(2,0,36,1) 0%, rgba(80,145,181,1) 0%, rgba(10,50,65,1) 100%); color: #fff;"
					class="who-do-help bg-white d-inline-block mx-lg-3 mx-md-3 mb-lg-5 mb-md-5 fs-5"><img
					alt="arrow-right" width="30px" height="27px"
					src="https://www.debitam.com/wp-content/themes/debitam-uk/image/home/do-help-lidt-icon.svg"
					class="img-b me-3 lazyload">Salaried Income </li>
				<li
					style="margin-bottom:5pt;padding: 10pt 25pt; border-radius: 10pt; background: linear-gradient(90deg, rgba(2,0,36,1) 0%, rgba(80,145,181,1) 0%, rgba(10,50,65,1) 100%); color: #fff;"
					class="who-do-help bg-white d-inline-block mx-lg-3 mx-md-3 mb-lg-5 mb-md-5 fs-5"><img
					alt="arrow-right" width="30px" height="27px"
					src="https://www.debitam.com/wp-content/themes/debitam-uk/image/home/do-help-lidt-icon.svg"
					class="img-b me-3 lazyload">Business Income</li>
				<li
					style="margin-bottom:5pt;padding: 10pt 25pt; border-radius: 10pt; background: linear-gradient(90deg, rgba(2,0,36,1) 0%, rgba(80,145,181,1) 0%, rgba(10,50,65,1) 100%); color: #fff;"
					class="who-do-help bg-white d-inline-block mx-lg-3 mx-md-3 mb-lg-5 mb-md-5 fs-5"><img
					alt="arrow-right" width="30px" height="27px"
					src="https://www.debitam.com/wp-content/themes/debitam-uk/image/home/do-help-lidt-icon.svg"
					class="img-b me-3 lazyload">Rental Income</li>
				<li
					style="margin-bottom:5pt;padding: 10pt 25pt; border-radius: 10pt; background: linear-gradient(90deg, rgba(2,0,36,1) 0%, rgba(80,145,181,1) 0%, rgba(10,50,65,1) 100%); color: #fff;"
					class="who-do-help bg-white d-inline-block mx-lg-3 mx-md-3 mb-lg-5 mb-md-5 fs-5"><img
					alt="arrow-right" width="30px" height="27px"
					src="https://www.debitam.com/wp-content/themes/debitam-uk/image/home/do-help-lidt-icon.svg"
					class="img-b me-3 lazyload">F&O Income </li>
				<li
					style="margin-bottom:5pt;padding: 10pt 25pt; border-radius: 10pt; background: linear-gradient(90deg, rgba(2,0,36,1) 0%, rgba(80,145,181,1) 0%, rgba(10,50,65,1) 100%); color: #fff;"
					class="who-do-help bg-white d-inline-block mx-lg-3 mx-md-3 mb-lg-5 mb-md-5 fs-5"><img
					alt="arrow-right" width="30px" height="27px"
					src="https://www.debitam.com/wp-content/themes/debitam-uk/image/home/do-help-lidt-icon.svg"
					class="img-b me-3 lazyload">Crypto Income</li>
				<li
					style="margin-bottom:5pt;padding: 10pt 25pt; border-radius: 10pt; background: linear-gradient(90deg, rgba(2,0,36,1) 0%, rgba(80,145,181,1) 0%, rgba(10,50,65,1) 100%); color: #fff;"
					class="who-do-help bg-white d-inline-block mx-lg-3 mx-md-3 mb-lg-5 mb-md-5 fs-5"><img
					alt="arrow-right" width="30px" height="27px"
					src="https://www.debitam.com/wp-content/themes/debitam-uk/image/home/do-help-lidt-icon.svg"
					class="img-b me-3 lazyload">Multiple Income, etc.</li>
			</ul>
		</div>
		<!-- <a href="#ex1" rel="modal:open"
								class="book-now btn btn-primary btn-lg rounded-pill"
								style="padding: 5pt 15pt;border:none !important; background: linear-gradient(90deg, rgba(2,0,36,1) 0%, rgba(80,145,181,1) 0%, rgba(10,50,65,1) 100%);font-weight:bold;">
								Book Now</a> -->
	</section>

	<section id="how-long-it-takes" class="mb-100  clearfix">
		<div class="container">
			<div class="row align-items-center">
				<div class="col-lg-7 col-12">
					<img alt="Timeline for IT Return Filing" width="613px"
						height="429px"
						src="https://www.debitam.com/wp-content/themes/debitam-uk/image/home/how-long-it-takes.svg"
						class="img-fluid lazyload">
				</div>
				<div class="col-lg-5 col-12">
					<h2 class="h2 fw-semibold mb-4">
						Timeline for <br />IT Return Filing
					</h2>
					<p class="l-height-35">Usually the time frame depend on nature
						of ITR, if it's a basic Income Tax File then it takes 3 to 4
						working hour to complete the whole process but in case of ITR with
						multiple income and higher income, minimum 3 to 4 days required
						for Online Income Tax Return Filing.</p>
				</div>
			</div>
		</div>
		<a href="#ex1" rel="modal:open"
								class="book-now btn btn-primary btn-lg rounded-pill"
								style="padding: 5pt 15pt;border:none !important; background: linear-gradient(90deg, rgba(2,0,36,1) 0%, rgba(80,145,181,1) 0%, rgba(10,50,65,1) 100%);font-weight:bold;">
								Book Now</a>
	</section>

	<section class="wrapper bg-full" style="background: linear-gradient(90deg, rgba(2,0,36,1) 0%, rgba(11,47,67,1) 69%, rgba(9,56,73,1) 77%)">
		<div class="container">
			<div class="row " style="margin-top: 5rem;">
				<div class="col-lg-4 col-md-6 col-12">
					<div class="other-s ps-lg-4 ps-md-4">
						<h2 class="h2 fw-semibold mb-4" style="color:#ffff">
							Other services <br />we offer
						</h2>
						<a href="#" class="fs-18 fw-medium ff-poppins view-more-services" >More
							Services <img alt="arrow-right" width="18px" height="12px"
							src="https://www.debitam.com/wp-content/themes/debitam-uk/image/blue-right-arrow.svg"
							class="align-middle ms-3 lazyload">
						</a>
					</div>
				</div>

				<div class="col-lg-4 col-md-6 col-12">
					<a href="#">
						<div class="other-service-box bg-white rounded clearfix">
							<img alt="Online CA Service" width="55px" height="55px"
								src="https://www.debitam.com/wp-content/themes/debitam-uk/image/home/other-service1.svg"
								class="lazyload">
							<div class="color-black fw-semibold mb-3 mt-4 h5">Online CA Service</div>
							<p class="mb-0 color-black">Get Virtual CA for your Business.</p>
						</div>
					</a>
				</div>

				<div class="col-lg-4 col-md-6 col-12">
					<a href="#">
						<div class="other-service-box bg-white rounded clearfix">
							<img alt="Payroll" width="55px" height="55px"
								src="https://www.debitam.com/wp-content/themes/debitam-uk/image/home/other-service2.svg"
								class="lazyload">
							<div class="color-black fw-semibold mb-3 mt-4 h5">Tax Planning</div>
							<p class="mb-0 color-black">Do your tax planning in advance. </p>
						</div>
					</a>
				</div>

				<div class="col-lg-4 col-md-6 col-12">
					<a href="#">
						<div class="other-service-box bg-white rounded clearfix">
							<img alt="Bookkeeping" width="55px" height="55px"
								src="https://www.debitam.com/wp-content/themes/debitam-uk/image/home/other-service3.svg"
								class="lazyload">
							<div class="color-black fw-semibold mb-3 mt-4 h5">Incorporation  Service</div>
							<p class="mb-0 color-black">Get Company Registration services also.</p>
						</div>
					</a>
				</div>
				<div class="col-lg-4 col-md-6 col-12">
					<a href="#">
						<div class="other-service-box bg-white rounded clearfix">
							<img alt="Confirmation Statement" width="55px" height="55px"
								src="https://www.debitam.com/wp-content/themes/debitam-uk/image/home/other-service4.svg"
								class="lazyload">
							<div class="color-black fw-semibold mb-3 mt-4 h5">Income Tax Filing</div>
							<p class="mb-0 color-black">Quick ITR Filing Service for you.</p>
						</div>
					</a>
				</div>
				<div class="col-lg-4 col-md-6 col-12">
					<a href="#">
						<div class="other-service-box bg-white rounded clearfix">
							<img alt="Self-assessment Tax Return" width="55px" height="55px"
								src="https://www.debitam.com/wp-content/themes/debitam-uk/image/home/other-service5.svg"
								class="lazyload">
							<div class="color-black fw-semibold mb-3 mt-4 h5">Pvt ltd Registration</div>
							<p class="mb-0 color-black">Pvt ltd Reg. service in 7 days only.</p>
						</div>
					</a>
				</div>
				<!-- <div class="row align-items-center">
					<button class="btn btn-primary btn-sm rounded-pill" style="padding: 5pt 15pt; background: #0c3cba !important; width: 15%;margin-left: 43%;">
					Send your enquiry
					</button>
				</div> -->
			</div>
		</div>
		<!-- <a href="#ex1" rel="modal:open"
								class="book-now btn btn-primary btn-lg rounded-pill"
								style="padding: 5pt 15pt;border:none !important; background: linear-gradient(90deg, rgba(2,0,36,1) 0%, rgba(80,145,181,1) 0%, rgba(10,50,65,1) 100%);font-weight:bold;">
								Book Now</a> -->
	</section>

	<section id="faqs" class="clearfix" style="background: aliceblue">
		<div class="container mt-4">
			<div class="text-center">
				<h2 class="fw-semibold mb-4">FAQ</h2>
				<div class="card-body mb-n2" style="padding: 10pt;">
					<div class="accordion accordion-wrapper" id="accordionIcon">
						<div class="card accordion-item icon">
							<div class="card-header" id="1">
								<button class="collapsed" data-bs-toggle="collapse"
									data-bs-target="#collapse1" aria-expanded="false"
									aria-controls="collapse1">
									<span><i class="uil uil-check-circle"></i></span> Q: What is a
									tax return, and why is it important?
								</button>
							</div>

							<div id="collapse1" class="accordion-collapse collapse"
								aria-labelledby="1" data-bs-parent="#accordionIcon">
								<div class="card-body" style="text-align: left;">
									<p>A: A tax return is a document filed with the Income tax
										authorities that reports your income, deductions, and taxes
										paid for a specific period. It is essential as it helps
										determine your tax liability and ensures compliance with
										Income Tax Laws.</p>
								</div>
							</div>
						</div>
						<div class="card accordion-item icon">
							<div class="card-header" id="2">
								<button class="collapsed" data-bs-toggle="collapse"
									data-bs-target="#collapse2" aria-expanded="false"
									aria-controls="collapse2">
									<span><i class="uil uil-check-circle"></i></span> Q: How can I
									file my tax return online?
								</button>
							</div>

							<div id="collapse2" class="accordion-collapse collapse"
								aria-labelledby="2" data-bs-parent="#accordionIcon">
								<div class="card-body" style="text-align: left;">
									<p>A: You can file your tax return online by using the
										official income tax e-filing website or authorized tax filing
										portals such as LegalPillers.com. If you'r well versed in
										filing and have sound knowledge then you can file your Income
										Tax Return by yourself, otherwise we suggest to take expert
										assistance and then make it.</p>
								</div>
							</div>
						</div>
						<div class="card accordion-item icon">
							<div class="card-header" id="3">
								<button class="collapsed" data-bs-toggle="collapse"
									data-bs-target="#collapse3" aria-expanded="false"
									aria-controls="collapse3">
									<span><i class="uil uil-check-circle"></i></span> Q: What is
									the deadline for income tax return filing?
								</button>
							</div>

							<div id="collapse3" class="accordion-collapse collapse"
								aria-labelledby="3" data-bs-parent="#accordionIcon">
								<div class="card-body" style="text-align: left;">
									<p>A: The deadline for income tax return filing in India is
										typically July 31st of the assessment year. However, it may
										vary depending on specific cases and extensions granted by the
										tax department.</p>
								</div>
							</div>
						</div>
						<div class="card accordion-item icon">
							<div class="card-header" id="4">
								<button class="collapsed" data-bs-toggle="collapse"
									data-bs-target="#collapse4" aria-expanded="false"
									aria-controls="collapse4">
									<span><i class="uil uil-check-circle"></i></span> Q: Is it
									mandatory to e-file income tax returns?
								</button>
							</div>

							<div id="collapse4" class="accordion-collapse collapse"
								aria-labelledby="4" data-bs-parent="#accordionIcon">
								<div class="card-body" style="text-align: left;">
									<p>A: E-filing of income tax returns is mandatory for
										individuals with an annual income exceeding Rs. 5 lakhs. It is
										also encouraged for all taxpayers as LegalPillers.com offers
										convenience, accuracy, and faster processing in cheaper
										pricing.</p>
								</div>
							</div>
						</div>
						<div class="card accordion-item icon">
							<div class="card-header" id="5">
								<button class="collapsed" data-bs-toggle="collapse"
									data-bs-target="#collapse5" aria-expanded="false"
									aria-controls="collapse5">
									<span><i class="uil uil-check-circle"></i></span> Q: Can I file
									my income tax return without a Form 16?
								</button>
							</div>

							<div id="collapse5" class="accordion-collapse collapse"
								aria-labelledby="5" data-bs-parent="#accordionIcon">
								<div class="card-body" style="text-align: left;">
									<p>A: Yes, you can file your income tax return without a
										Form 16. You can gather the necessary information about your
										income, deductions, and taxes paid from other sources such as
										salary slips, bank statements, and investment proofs. However,
										for this I suggest taking professional advice from itr filing
										consultants so that there shall not be any discrepancy in
										filing.</p>
								</div>
							</div>
						</div>
						<div class="card accordion-item icon">
							<div class="card-header" id="6">
								<button class="collapsed" data-bs-toggle="collapse"
									data-bs-target="#collapse6" aria-expanded="false"
									aria-controls="collapse6">
									<span><i class="uil uil-check-circle"></i></span> Q: Can I file
									my income tax return after the due date?
								</button>
							</div>

							<div id="collapse6" class="accordion-collapse collapse"
								aria-labelledby="6" data-bs-parent="#accordionIcon">
								<div class="card-body" style="text-align: left;">
									<p>A: Yes, you can file your income tax return after the
										due date, which is typically July 31st. However, it may
										attract penalties, and the ability to carry forward certain
										losses or claim deductions may be limited..</p>
								</div>
							</div>
						</div>
						<div class="card accordion-item icon">
							<div class="card-header" id="7">
								<button class="collapsed" data-bs-toggle="collapse"
									data-bs-target="#collapse7" aria-expanded="false"
									aria-controls="collapse7">
									<span><i class="uil uil-check-circle"></i></span> Q: What are
									the benefits of e-filing income tax returns?
								</button>
							</div>

							<div id="collapse7" class="accordion-collapse collapse"
								aria-labelledby="7" data-bs-parent="#accordionIcon">
								<div class="card-body" style="text-align: left;">
									<p>A: E-filing income tax returns offers benefits such as
										faster processing, receipt acknowledgment, easy accessibility
										of past returns, reduced chances of errors, and quicker tax
										refunds, if eligible.
								</div>
							</div>
						</div>
						<div class="card accordion-item icon">
							<div class="card-header" id="8">
								<button class="collapsed" data-bs-toggle="collapse"
									data-bs-target="#collapse8" aria-expanded="false"
									aria-controls="collapse8">
									<span><i class="uil uil-check-circle"></i></span> Q: What is an
									ITR (Income Tax Return) form?
								</button>
							</div>

							<div id="collapse8" class="accordion-collapse collapse"
								aria-labelledby="8" data-bs-parent="#accordionIcon">
								<div class="card-body" style="text-align: left;">
									<p>A: An ITR form is a document provided by the income tax
										department that individuals and businesses use to report their
										income, deductions, and taxes paid for a particular financial
										year.</p>
								</div>
							</div>
						</div>
						<div class="card accordion-item icon">
							<div class="card-header" id="9">
								<button class="collapsed" data-bs-toggle="collapse"
									data-bs-target="#collapse9" aria-expanded="false"
									aria-controls="collapse9">
									<span><i class="uil uil-check-circle"></i></span> Q: How can I
									track the status of my filed income tax return?
								</button>
							</div>

							<div id="collapse9" class="accordion-collapse collapse"
								aria-labelledby="9" data-bs-parent="#accordionIcon">
								<div class="card-body" style="text-align: left;">
									<p>A: You can track the status of your filed income tax
										return by visiting the income tax e-filing website and using
										the "ITR-V Receipt Status" or "Refund/Demand Status" options
										by entering your PAN and relevant details.</p>
								</div>
							</div>
						</div>
						<div class="card accordion-item icon">
							<div class="card-header" id="10">
								<button class="collapsed" data-bs-toggle="collapse"
									data-bs-target="#collapse10" aria-expanded="false"
									aria-controls="collapse10">
									<span><i class="uil uil-check-circle"></i></span> Q: Are there
									any consultants or professionals who can assist with ITR
									filing?
								</button>
							</div>

							<div id="collapse10" class="accordion-collapse collapse"
								aria-labelledby="10" data-bs-parent="#accordionIcon">
								<div class="card-body" style="text-align: left;">
									<p>A: Yes, we are just awesome in managing taxes of yours.
										We have a dedicated team of Chartered Accountants, Advocates
										and other Tax Consultants who can do your IT Return Filing.
										They can provide expert guidance, ensure compliance, and help
										optimize your tax returns.</p>
								</div>
							</div>
						</div>

						<div class="card accordion-item icon">
							<div class="card-header" id="11">
								<button class="collapsed" data-bs-toggle="collapse"
									data-bs-target="#collapse11" aria-expanded="false"
									aria-controls="collapse11">
									<span><i class="uil uil-check-circle"></i></span> Q: Is it
									possible to file ITR online without visiting a tax consultant?

								</button>
							</div>

							<div id="collapse11" class="accordion-collapse collapse"
								aria-labelledby="11" data-bs-parent="#accordionIcon">
								<div class="card-body" style="text-align: left;">
									<p>A: Yes, it is possible to file ITR online without
										visiting a tax consultant. The income tax e-filing website
										provides a user-friendly interface where individuals can file
										their returns directly but a major things need to consider
										that most of person does not know about the taxes and how it
										can save. In such a situation they file wrong ITR and have to
										bear losses related to tax saving on their income. Some of
										them also get department notices for wrong filing so better to
										consult with experts and then make it file accurately.</p>
								</div>
							</div>
						</div>

						<div class="card accordion-item icon">
							<div class="card-header" id="12">
								<button class="collapsed" data-bs-toggle="collapse"
									data-bs-target="#collapse12" aria-expanded="false"
									aria-controls="collapse12">
									<span><i class="uil uil-check-circle"></i></span> Q: Can I file
									my ITR online without a digital signature?
								</button>
							</div>

							<div id="collapse12" class="accordion-collapse collapse"
								aria-labelledby="12" data-bs-parent="#accordionIcon">
								<div class="card-body" style="text-align: left;">
									<p>A: Yes, you can file your ITR online without a digital
										signature. In such cases, you need to generate an Electronic
										Verification Code (EVC) or send the signed ITR-V
										acknowledgment to the tax department.</p>
								</div>
							</div>
						</div>
						<div class="card accordion-item icon">
							<div class="card-header" id="13">
								<button class="collapsed" data-bs-toggle="collapse"
									data-bs-target="#collapse13" aria-expanded="false"
									aria-controls="collapse13">
									<span><i class="uil uil-check-circle"></i></span> Q: What are
									the consequences of missing the ITR filing last date?
								</button>
							</div>

							<div id="collapse13" class="accordion-collapse collapse"
								aria-labelledby="13" data-bs-parent="#accordionIcon">
								<div class="card-body" style="text-align: left;">
									<p>A: Missing the ITR filing last date may result in
										penalties, late filing fees, and restrictions on claiming
										certain deductions or carry forward losses. It is crucial to
										file within the stipulated deadline.</p>
								</div>
							</div>
						</div>
						<div class="card accordion-item icon">
							<div class="card-header" id="14">
								<button class="collapsed" data-bs-toggle="collapse"
									data-bs-target="#collapse14" aria-expanded="false"
									aria-controls="collapse14">
									<span><i class="uil uil-check-circle"></i></span> Q: Is it
									possible to revise an already filed ITR?
								</button>
							</div>

							<div id="collapse14" class="accordion-collapse collapse"
								aria-labelledby="14" data-bs-parent="#accordionIcon">
								<div class="card-body" style="text-align: left;">
									<p>A: Yes, it is possible to revise an already filed ITR.
										If you discover any mistakes or omissions in the original
										filing, you can file a revised return within the specified
										time frame.</p>
								</div>
							</div>
						</div>
						<div class="card accordion-item icon">
							<div class="card-header" id="15">
								<button class="collapsed" data-bs-toggle="collapse"
									data-bs-target="#collapse15" aria-expanded="false"
									aria-controls="collapse15">
									<span><i class="uil uil-check-circle"></i></span> Q: Can I file
									my income tax return online if I have multiple Form 16s from
									different employers?
								</button>
							</div>

							<div id="collapse15" class="accordion-collapse collapse"
								aria-labelledby="15" data-bs-parent="#accordionIcon">
								<div class="card-body" style="text-align: left;">
									<p>A: Yes, you can file your income tax return online if
										you have multiple Form 16s. You need to consolidate the
										details from all the Form 16s and enter the combined
										information in the online filing process.</p>
								</div>
							</div>
						</div>
						<div class="card accordion-item icon">
							<div class="card-header" id="16">
								<button class="collapsed" data-bs-toggle="collapse"
									data-bs-target="#collapse16" aria-expanded="false"
									aria-controls="collapse16">
									<span><i class="uil uil-check-circle"></i></span> Q: What is
									the process for e-filing income tax returns for senior
									citizens?
								</button>
							</div>

							<div id="collapse16" class="accordion-collapse collapse"
								aria-labelledby="16" data-bs-parent="#accordionIcon">
								<div class="card-body" style="text-align: left;">
									<p>A: The process for e-filing income tax returns for
										senior citizens is the same as for other taxpayers. However,
										they may have additional benefits or specific deductions
										applicable to them.</p>
								</div>
							</div>
						</div>
						<div class="card accordion-item icon">
							<div class="card-header" id="17">
								<button class="collapsed" data-bs-toggle="collapse"
									data-bs-target="#collapse17" aria-expanded="false"
									aria-controls="collapse17">
									<span><i class="uil uil-check-circle"></i></span> Q: Can I file
									my ITR online if I am an NRI (Non-Resident Indian)?

								</button>
							</div>

							<div id="collapse17" class="accordion-collapse collapse"
								aria-labelledby="17" data-bs-parent="#accordionIcon">
								<div class="card-body" style="text-align: left;">
									<p>A: Yes, NRIs can file their ITR online if they have
										taxable income in India. They need to use the appropriate ITR
										form based on their income sources and residential status.</p>
								</div>
							</div>
						</div>
						<div class="card accordion-item icon">
							<div class="card-header" id="18">
								<button class="collapsed" data-bs-toggle="collapse"
									data-bs-target="#collapse18" aria-expanded="false"
									aria-controls="collapse18">
									<span><i class="uil uil-check-circle"></i></span> Q: How can I
									e-file my income tax return using the income tax e-filing
									website?
								</button>
							</div>

							<div id="collapse18" class="accordion-collapse collapse"
								aria-labelledby="18" data-bs-parent="#accordionIcon">
								<div class="card-body" style="text-align: left;">
									<p>A: To e-file your income tax return using the income tax
										e-filing website, you need to register, log in, choose the
										relevant ITR form, enter the required details, verify the
										return, and submit it electronically.</p>
								</div>
							</div>
						</div>
						<div class="card accordion-item icon">
							<div class="card-header" id="19">
								<button class="collapsed" data-bs-toggle="collapse"
									data-bs-target="#collapse19" aria-expanded="false"
									aria-controls="collapse19">
									<span><i class="uil uil-check-circle"></i></span> Q: Is it
									possible to file ITR online for previous years?
								</button>
							</div>

							<div id="collapse19" class="accordion-collapse collapse"
								aria-labelledby="19" data-bs-parent="#accordionIcon">
								<div class="card-body" style="text-align: left;">
									<p>A: Yes, it is possible to file ITR online for previous
										years. The income tax e-filing website provides the option to
										select the relevant assessment year and file the return
										accordingly.</p>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</section>

	<jsp:include page="../footer2.jsp" />
	<div class="progress-wrap">
		<svg class="progress-circle svg-content" width="100%" height="100%"
			viewBox="-1 -1 102 102">
      <path d="M50,1 a49,49 0 0,1 0,98 a49,49 0 0,1 0,-98" />
    </svg>
	</div>
	<jsp:include page="footerJs.jsp" />
</body>

</html>
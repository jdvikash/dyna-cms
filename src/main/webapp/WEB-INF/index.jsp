<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="ISO-8859-1">
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="description" content="An impressive and flawless site template that includes various UI elements and countless features, attractive ready-made blocks and rich pages, basically everything you need to create a unique and professional website.">
  <meta name="keywords" content="bootstrap 5, business, corporate, creative, gulp, marketing, minimal, modern, multipurpose, one page, responsive, saas, sass, seo, startup">
  <meta name="author" content="elemis">
  <title>Home</title>
  <link rel="shortcut icon" href="/resources/assets/img/favicon.png">
  <link rel="stylesheet" href="/resources/assets/css/plugins.css">
  <link rel="stylesheet" href="/resources/assets/css/style.css">
  <link rel="preload" href="/resources/assets/css/fonts/dm.css" as="style" onload="this.rel='stylesheet'">
  <script defer src="/resources/assets/fontawesome-free-5.15.4-web/js/all.js"></script> <!--load all styles -->
  <script>
		(function(w,d,s,l,i){w[l]=w[l]||[];w[l].push({'gtm.start':
		new Date().getTime(),event:'gtm.js'});var f=d.getElementsByTagName(s)[0],
		j=d.createElement(s),dl=l!='dataLayer'?'&l='+l:'';j.async=true;j.src=
		'https://www.googletagmanager.com/gtm.js?id='+i+dl;f.parentNode.insertBefore(j,f);
		})(window,document,'script','dataLayer','GTM-MCMX8RW');
  </script>
	
  <style>
		body {
		  font-family: Arial, Helvetica, sans-serif;
		}
		
		.flip-card {
		  background-color: transparent;
		  /* width: 300px;
		  height: 300px; */
		  perspective: 1000px;
		}
		
		.flip-card-inner {
		  position: relative;
		  width: 100%;
		  height: 100%;
		  text-align: center;
		  transition: transform 0.6s;
		  transform-style: preserve-3d;
		  box-shadow: 0 4px 8px 0 rgba(0,0,0,0.2);
		}
		
		.flip-card:hover .flip-card-inner {
		  transform: rotateY(180deg);
		}
		
		.flip-card-front, .flip-card-back {
		  position: absolute;
		  width: 100%;
		  height: 100%;
		  -webkit-backface-visibility: hidden;
		  backface-visibility: hidden;
		}
		
		.flip-card-front {
		  background-color: #bbb;
		  color: black;
		}
		
		.flip-card-back {
		  background-color: #2980b9;
		  color: white;
		  transform: rotateY(180deg);
		}
		
			/* .flipRight:active > .flip-card .flip-card-inner{
			  transform: rotateY(180deg);
			  background-color:yellow;
			} */
			
	</style>
  
</head>

<body>
  <div class="content-wrapper">
  
    <jsp:include page="menubar2.jsp" />
    <!-- /header -->
    
    <jsp:include page="indexSection1.jsp" />
    
    <jsp:include page="indexSection2.jsp" />
  	
  	<jsp:include page="indexSection3.jsp" />
    
    <jsp:include page="indexSection4.jsp" />
    
    <jsp:include page="indexSection5.jsp" /> 
    
    <jsp:include page="indexSection6.jsp" /> 
	
    <jsp:include page="indexSection7.jsp" />
    
    <jsp:include page="indexSection8.jsp" />
    
    <jsp:include page="indexSection9.jsp" />
    
    
  </div>
  <!-- /.content-wrapper -->
  
  <jsp:include page="footer.jsp" />
	<!-- /footer -->
  
  <div class="progress-wrap">
    <svg class="progress-circle svg-content" width="100%" height="100%" viewBox="-1 -1 102 102">
      <path d="M50,1 a49,49 0 0,1 0,98 a49,49 0 0,1 0,-98" />
    </svg>
  </div>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-ka7Sk0Gln4gmtz2MlQnikT1wXgYsOg+OMhuP+IlRH9sENBO0LRn5q+8nbTov4+1p" crossorigin="anonymous"></script>
  <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.6.0/jquery.min.js" integrity="sha512-894YE6QWD5I59HgZOGReFYm4dnWc1Qt5NtvYSaNcOP+u1T9qYdvdihz0PPSiiqn/+/3e7Jo4EaG7TubfWGUrMQ==" crossorigin="anonymous"></script>
  <script src="/resources/assets/js/plugins.js"></script>
  <script>
  	$('.flip-card').on('click', 
		  function(){
		    $(this).toggleClass('flipped')
		  }
		)
  </script>
  <script src="/resources/assets/js/theme.js"></script>
</body>

</html>
<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Multifamily.aspx.cs" Inherits="Multifamily" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
	<meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <meta http-equiv="X-UA-Compatible" content="ie=edge"/>
  <%--<link rel="stylesheet" href="https://use.fontawesome.com/releases/v5.0.13/css/all.css" integrity="sha384-DNOHZ68U8hZfKXOrtjWvjxusGo9WQnrNx2sqG0tfsghAvtVlRW3tvkXWZh58N9jp"
    crossorigin="anonymous"/>
  <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.1.1/css/bootstrap.min.css" integrity="sha384-WskhaSGFgHYWDcbwN70/dfYBj47jz9qbsMId/iRN3ewGhXQFZCSftd1LZCfmhktB" crossorigin="anonymous"/>
  <link rel="stylesheet" href="css/StyleSheet.css"/>
 --%>

	<style type="text/css">
		.auto-style1 {
			width: 100%;
			height: 500px;
		}
		.auto-style2 {
			margin-left: 0px;
		}
		</style>
 

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
	<img src="images/iteleric-multifmly.jpg" class="img-responsive m-auto" />
    
    <div class="inter_tv text-center">
    <div class="container">
	<h2 style="font-family: Arial, Helvetica, sans-serif; font-size: xx-large; font-weight: 300; font-style: normal; color: #808080; text-align: center; vertical-align: baseline; line-height: normal">A different kind of Internet + TV</h2>
    <p class="big">Google Fiber starts with a connection that's up to 1,000 megabits per second.</p>
    <p class="big">Super fast Internet. TV like no other. And endless possibilities for your residents.</p>
    <img src="https://fiber.google.com/img/propertymanager/detail/residential-promo.png" class="img-responsive m-auto" />
    </div>
    </div>
    
    <div class="bg-grey fiber_buil">
	<div class="container">
	<h2 style="font-family: Arial, Helvetica, sans-serif; font-size: xx-large; font-weight: 300; font-style: normal; color: #808080; text-align: center; vertical-align: baseline; line-height: normal">How we deploy Fiber-optics to your building structure</h2>
	<h3>Future-proof your building with next generation technology and speeds.</h3>
    
    <!-- Tabs -->
    <div id="stl_tab">
     <ul class="nav nav-tabs">
        <li class="active"><a data-toggle="tab" href="#menu1">Existing Properties</a></li>
        <li><a data-toggle="tab" href="#menu2">New Developments</a></li>
      </ul>
    
      <div class="tab-content">
        <div id="menu1" class="tab-pane fade in active clearfix">
           <div class="col-md-3">
            <div class="circle_num">1</div>
            <h3>Service Agreement</h3>
            <p>Teleric will provide liability insurance. Sign access agreement to access building to get started.</p>
           </div>
           <div class="col-md-3">
            <div class="circle_num">2</div>
            <h3>Site Survey</h3>
            <p>Teleric engineer will survey your building and develop a fiber layout plan.</p>
           </div>
           <div class="col-md-3">
            <div class="circle_num">3</div>
            <h3>Construction</h3>
            <p>Will discuss the engineering plans with you and apply and pay for city permits for the design plans.</p>
           </div>
           <div class="col-md-3">
            <div class="circle_num">4</div>
            <h3>Installation</h3>
            <p>We'll schedule a build out at your property and  begin connecting residents.</p>
           </div>
        </div>
        <div id="menu2" class="tab-pane fade clearfix">
           <div class="col-md-3">
            <div class="circle_num">1</div>
            <h3>Service Agreement</h3>
            <p>Sign an access agreement to get started.</p>
           </div>
           <div class="col-md-3">
            <div class="circle_num">2</div>
            <h3>Building Owner / Construction</h3>
            <p>We'll provide you with microduct so you can install in the building.</p>
           </div>
           <div class="col-md-3">
            <div class="circle_num">3</div>
            <h3>Google Fiber Construction</h3>
            <p>We will install bandwidth fabric we’ll connect your property to our network.</p>
           </div>
           <div class="col-md-3">
            <div class="circle_num">4</div>
            <h3>Installation</h3>
            <p>Once your property is connected, you are on!</p>
           </div>
        </div>
      </div>
    </div>
    <!-- Tabs end -->
	</div>
    </div>
    
    <div class="resource">
    <div class="container">
	<h2 style="font-family: Arial, Helvetica, sans-serif; font-size: xx-large; font-weight: 300; font-style: normal; color: #808080; text-align: center; vertical-align: baseline; line-height: normal">Resources</h2>
    <div class="h30 clearfix"></div>
    <div class="row">
        <div class="col-md-4 r_list bg-blue">
        <div class="content">
        <p><em>Downloads</em></p>
        <p class="big"><a href="#">Getting Started with Construction for New Properties.pdf</a></p>
        <svg version="1.1" xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" x="0px" y="0px" viewBox="0 0 433.5 433.5" style="enable-background:new 0 0 433.5 433.5;" xml:space="preserve"><g><g id="file-download"><path d="M395.25,153h-102V0h-153v153h-102l178.5,178.5L395.25,153z M38.25,382.5v51h357v-51H38.25z"/></g></g></svg>
        </div>
        </div>
        <div class="col-md-4 r_list bg-dblue">
        <div class="content">
        <p><em>Downloads</em></p>
        <p class="big"><a href="#">Getting Started with Construction for Existing Properties.pdf</a></p>
        <svg version="1.1" xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" x="0px" y="0px" viewBox="0 0 433.5 433.5" style="enable-background:new 0 0 433.5 433.5;" xml:space="preserve"><g><g id="file-download"><path d="M395.25,153h-102V0h-153v153h-102l178.5,178.5L395.25,153z M38.25,382.5v51h357v-51H38.25z"/></g></g></svg>
        </div>
        </div>
        <div class="col-md-4 r_list bg-green">
        <div class="content">
        <p><em>Downloads</em></p>
        <p class="big"><a href="#">Co-Marketing Materials.pdf</a></p>
        <svg version="1.1" xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" x="0px" y="0px" viewBox="0 0 433.5 433.5" style="enable-background:new 0 0 433.5 433.5;" xml:space="preserve"><g><g id="file-download"><path d="M395.25,153h-102V0h-153v153h-102l178.5,178.5L395.25,153z M38.25,382.5v51h357v-51H38.25z"/></g></g></svg>
        </div>
        </div>
    </div>
    <div class="h30 clearfix"></div>
    </div>
    </div>
    
    <div class="ready_fiber text-center">
    <div class="container">
	<h2 style="font-family: Arial, Helvetica, sans-serif; font-size: xx-large; font-weight: 300; font-style: normal; color: #fff; text-align: center; vertical-align: baseline; line-height: normal">Ready for Fiber?</h2>
    <div class="h10 clearfix"></div>
    <p class="text-white">We're here to answer any questions you might have.</p>
    <div class="h10 clearfix"></div>
    <a href="FiberInterest.aspx" class="btn btn-white text-blue">I'M INTERESTED</a>
    <div class="h20 clearfix"></div>
    </div>
    </div>
    
		<!-- <ul class="auto-style2" style="border-style: none; border-color: inherit; border-width: 0px; list-style: none; margin: 40px auto 0px; padding: 0px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-weight: 400; font-stretch: inherit; font-size: 14px; line-height: inherit; font-family: Roboto, sans-serif; vertical-align: baseline; max-width: 500px; color: rgb(97, 97, 97); letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration-style: initial; text-decoration-color: initial;">
			<li style="margin: 0px; padding: 0px; border: 0px; font-style: inherit; font-variant: inherit; font-weight: inherit; font-stretch: inherit; font-size: inherit; line-height: inherit; font-family: Roboto, sans-serif; vertical-align: baseline; display: inline-block; width: 245px; text-align: center;"><a class="property-btn existing-properties-btn selected" data-g-action="tab click" data-g-event="property type tab" data-g-label="Existing Properties" href="javascript:void(0);" style="color: rgb(24, 145, 234); margin: 0px; padding: 0px 0px 18px; border-width: 0px 0px 5px; border-top-style: initial; border-right-style: initial; border-bottom-style: solid; border-left-style: initial; border-color: rgb(24, 145, 234); border-image: initial; font-style: inherit; font-variant: inherit; font-weight: 500; font-stretch: inherit; font-size: 18px; line-height: inherit; font-family: inherit; vertical-align: baseline; text-decoration: none; display: block;">Existing Properties</a><span>&nbsp;</span></li>
			<li style="margin: 0px; padding: 0px; border: 0px; font-style: inherit; font-variant: inherit; font-weight: inherit; font-stretch: inherit; font-size: inherit; line-height: inherit; font-family: Roboto, sans-serif; vertical-align: baseline; display: inline-block; width: 245px; text-align: center;">
				<a class="property-btn new-developments-btn" data-g-action="tab click" data-g-event="property type tab" data-g-label="New Developments" href="javascript:void(0);" style="color: rgb(144, 164, 174); margin: 0px; padding: 0px 0px 18px; border-width: 0px 0px 5px; border-top-style: initial; border-right-style: initial; border-bottom-style: solid; border-left-style: initial; border-top-color: initial; border-right-color: initial; border-bottom-color: transparent; border-left-color: initial; border-image: initial; font-style: inherit; font-variant: inherit; font-weight: inherit; font-stretch: inherit; font-size: 18px; line-height: inherit; font-family: inherit; vertical-align: baseline; text-decoration: none; display: block;">New Developments</a></li>
		</ul>
		<div class="process-container existing-properties-div active" style="margin: 0px auto; padding: 0px 0px 50px; border: 0px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-weight: 400; font-stretch: inherit; font-size: 14px; line-height: inherit; font-family: Roboto, Arial, sans-serif; vertical-align: baseline; display: block; width: 986px; background: rgb(255, 255, 255); position: relative; max-width: 986px; color: rgb(97, 97, 97); letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration-style: initial; text-decoration-color: initial;">
			<ul style="list-style: none; margin: 0px; padding: 50px 40px 0px; border: 0px; font-style: inherit; font-variant: inherit; font-weight: inherit; font-stretch: inherit; font-size: inherit; line-height: inherit; font-family: Roboto, sans-serif; vertical-align: baseline; z-index: 3; overflow: hidden;">
				<li style="margin: 0px; padding: 0px; border: 0px; font-style: inherit; font-variant: inherit; font-weight: inherit; font-stretch: inherit; font-size: inherit; line-height: inherit; font-family: Roboto, sans-serif; vertical-align: baseline; position: relative; overflow: hidden; width: 226.5px; float: left; text-align: center;"><span class="circle" style="margin: 0px 0px 0px -30px; padding: 14px 0px 0px; border: 0px; font-style: inherit; font-variant: inherit; font-weight: inherit; font-stretch: inherit; font-size: 30px; line-height: 30px; font-family: inherit; vertical-align: baseline; text-align: center; float: left; display: block; color: rgb(255, 255, 255); background: rgb(80, 174, 85); height: 46px; width: 60px; border-radius: 50%; box-shadow: rgb(60, 141, 64) -2px -2px 0px 1px inset; position: absolute; top: 0px; left: 113.25px;">1</span><div style="margin: 80px 0px 0px; padding: 0px; border: none; font: inherit; vertical-align: baseline;">
					<h3 style="margin: 0px 0px 10px; padding: 0px; border: 0px; font-style: inherit; font-variant: inherit; font-weight: 500; font-stretch: inherit; font-size: 18px; line-height: 1.25; font-family: &quot;Google Sans&quot;; vertical-align: baseline; color: rgb(33, 33, 33); text-align: center;">Service Agreement</h3>
					Teleric will provide liability insurance. Sign access agreement to access building to get started.</div>
				</li>
				<li style="margin: 0px; padding: 0px; border: 0px; font-style: inherit; font-variant: inherit; font-weight: inherit; font-stretch: inherit; font-size: inherit; line-height: inherit; font-family: Roboto, sans-serif; vertical-align: baseline; position: relative; overflow: hidden; width: 226.5px; float: left; text-align: center;"><span class="circle" style="margin: 0px 0px 0px -30px; padding: 14px 0px 0px; border: 0px; font-style: inherit; font-variant: inherit; font-weight: inherit; font-stretch: inherit; font-size: 30px; line-height: 30px; font-family: inherit; vertical-align: baseline; text-align: center; float: left; display: block; color: rgb(255, 255, 255); background: rgb(80, 174, 85); height: 46px; width: 60px; border-radius: 50%; box-shadow: rgb(60, 141, 64) -2px -2px 0px 1px inset; position: absolute; top: 0px; left: 113.25px;">2</span><div style="margin: 80px 0px 0px; padding: 0px; border: none; font: inherit; vertical-align: baseline;">
				
				<h3 style="margin: 0px 0px 10px; padding: 0px; border: 0px; font-style: inherit; font-variant: inherit; font-weight: 500; font-stretch: inherit; font-size: 18px; line-height: 1.25; font-family: &quot;Google Sans&quot;; vertical-align: baseline; color: rgb(33, 33, 33); text-align: center;">Site Survey</h3>
				<p style="margin: 0px; padding: 0px 11.325px; border: 0px; font-style: normal; font-variant: normal; font-weight: 300; font-stretch: normal; font-size: 18px; line-height: 26px; font-family: Roboto, sans-serif; vertical-align: baseline; color: rgb(97, 97, 97); -webkit-font-smoothing: antialiased;">
					Teleric engineer will survey your building and develop a fiber layout plan.</p>
					<p style="margin: 0px; padding: 0px 11.325px; border: 0px; font: 300 18px/26px Roboto, sans-serif; vertical-align: baseline; color: rgb(97, 97, 97); -webkit-font-smoothing: antialiased;">&nbsp;
						</p>
					</div>
				</li>
				<li style="margin: 0px; padding: 0px; border: 0px; font-style: inherit; font-variant: inherit; font-weight: inherit; font-stretch: inherit; font-size: inherit; line-height: inherit; font-family: Roboto, sans-serif; vertical-align: baseline; position: relative; overflow: hidden; width: 226.5px; float: left; text-align: center;"><span class="circle" style="margin: 0px 0px 0px -30px; padding: 14px 0px 0px; border: 0px; font-style: inherit; font-variant: inherit; font-weight: inherit; font-stretch: inherit; font-size: 30px; line-height: 30px; font-family: inherit; vertical-align: baseline; text-align: center; float: left; display: block; color: rgb(255, 255, 255); background: rgb(80, 174, 85); height: 46px; width: 60px; border-radius: 50%; box-shadow: rgb(60, 141, 64) -2px -2px 0px 1px inset; position: absolute; top: 0px; left: 113.25px;">3</span><div style="margin: 80px 0px 0px; padding: 0px; border: none; font: inherit; vertical-align: baseline;">
				<h3 style="margin: 0px 0px 10px; padding: 0px; border: 0px; font-style: inherit; font-variant: inherit; font-weight: 500; font-stretch: inherit; font-size: 18px; line-height: 1.25; font-family: &quot;Google Sans&quot;; vertical-align: baseline; color: rgb(33, 33, 33); text-align: center;">Construction</h3>
				<p style="margin: 0px; padding: 0px 11.325px; border: 0px; font-style: normal; font-variant: normal; font-weight: 300; font-stretch: normal; font-size: 18px; line-height: 26px; font-family: Roboto, sans-serif; vertical-align: baseline; color: rgb(97, 97, 97); -webkit-font-smoothing: antialiased;">
					Will discuss the engineering plans with you and apply and pay for city permits for the design plans.</p>
					</div>
				</li>
				<li style="margin: 0px; padding: 0px; border: 0px; font-style: inherit; font-variant: inherit; font-weight: inherit; font-stretch: inherit; font-size: inherit; line-height: inherit; font-family: Roboto, sans-serif; vertical-align: baseline; position: relative; overflow: hidden; width: 226.5px; float: left; text-align: center;"><span class="circle" style="margin: 0px 0px 0px -30px; padding: 14px 0px 0px; border: 0px; font-style: inherit; font-variant: inherit; font-weight: inherit; font-stretch: inherit; font-size: 30px; line-height: 30px; font-family: inherit; vertical-align: baseline; text-align: center; float: left; display: block; color: rgb(255, 255, 255); background: rgb(80, 174, 85); height: 46px; width: 60px; border-radius: 50%; box-shadow: rgb(60, 141, 64) -2px -2px 0px 1px inset; position: absolute; top: 0px; left: 113.25px;">4</span><div style="margin: 80px 0px 0px; padding: 0px; border: none; font: inherit; vertical-align: baseline;">
				<h3 style="margin: 0px 0px 10px; padding: 0px; border: 0px; font-style: inherit; font-variant: inherit; font-weight: 500; font-stretch: inherit; font-size: 18px; line-height: 1.25; font-family: &quot;Google Sans&quot;; vertical-align: baseline; color: rgb(33, 33, 33); text-align: center;">Installation</h3>
				<p style="margin: 0px; padding: 0px 11.325px; border: 0px; font-style: normal; font-variant: normal; font-weight: 300; font-stretch: normal; font-size: 18px; line-height: 26px; font-family: Roboto, sans-serif; vertical-align: baseline; color: rgb(97, 97, 97); -webkit-font-smoothing: antialiased;">
					We’ll schedule a build out at your property and&nbsp; begin connecting residents.</p>
					</div>
				</li>
			</ul>
		</div>
	</div>
 <%-- <script src="http://code.jquery.com/jquery-3.3.1.min.js" integrity="sha256-FgpCb/KJQlLNfOu91ta32o/NMZxltwRo8QtmkMRdAu8="    crossorigin="anonymous"></script>
  <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.3/umd/popper.min.js" integrity="sha384-ZMP7rVo3mIykV+2+9J3UJ46jBk0WLaUAdn689aCwoqbBJiSnjAK/l8WvCWPIPm49"  crossorigin="anonymous"></script>
  <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.1.1/js/bootstrap.min.js" integrity="sha384-smHYKdLADwkXOn1EmN1qk/HfnUcbVRZyYmZ4qpPea6sjB/pTJ0euyQp0Mk8ck+5T"   crossorigin="anonymous"></script>
	--%>


	
		
	<div class="process-container new-developments-div active" style="margin: 0px auto; padding: 0px 0px 50px; border: 0px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-weight: 400; font-stretch: inherit; font-size: 14px; line-height: inherit; font-family: Roboto, Arial, sans-serif; vertical-align: baseline; display: block; width: 986px; background: rgb(255, 255, 255); position: relative; max-width: 986px; color: rgb(97, 97, 97); letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration-style: initial; text-decoration-color: initial;">
		<ul style="list-style: none; margin: 0px; padding: 50px 40px 0px; border: 0px; font-style: inherit; font-variant: inherit; font-weight: inherit; font-stretch: inherit; font-size: inherit; line-height: inherit; font-family: Roboto, sans-serif; vertical-align: baseline; z-index: 3; overflow: hidden;">
			<li style="margin: 0px; padding: 0px; border: 0px; font-style: inherit; font-variant: inherit; font-weight: inherit; font-stretch: inherit; font-size: inherit; line-height: inherit; font-family: Roboto, sans-serif; vertical-align: baseline; position: relative; overflow: hidden; width: 226.5px; float: left; text-align: center;"><span class="circle" style="margin: 0px 0px 0px -30px; padding: 14px 0px 0px; border: 0px; font-style: inherit; font-variant: inherit; font-weight: inherit; font-stretch: inherit; font-size: 30px; line-height: 30px; font-family: inherit; vertical-align: baseline; text-align: center; float: left; display: block; color: rgb(255, 255, 255); background: rgb(80, 174, 85); height: 46px; width: 60px; border-radius: 50%; box-shadow: rgb(60, 141, 64) -2px -2px 0px 1px inset; position: absolute; top: 0px; left: 113.25px;">1</span><div style="margin: 80px 0px 0px; padding: 0px; border: none; font: inherit; vertical-align: baseline;">
				<h3 style="margin: 0px 0px 10px; padding: 0px; border: 0px; font-style: inherit; font-variant: inherit; font-weight: 500; font-stretch: inherit; font-size: 18px; line-height: 1.25; font-family: &quot;Google Sans&quot;; vertical-align: baseline; color: rgb(33, 33, 33); text-align: center;">Service Agreement</h3>
				<p style="margin: 0px; padding: 0px 11.325px; border: 0px; font: 300 18px/26px Roboto, sans-serif; vertical-align: baseline; color: rgb(97, 97, 97); -webkit-font-smoothing: antialiased;">
					Sign an access agreement to get started.</p>
				</div>
			</li>
			<li style="margin: 0px; padding: 0px; border: 0px; font-style: inherit; font-variant: inherit; font-weight: inherit; font-stretch: inherit; font-size: inherit; line-height: inherit; font-family: Roboto, sans-serif; vertical-align: baseline; position: relative; overflow: hidden; width: 226.5px; float: left; text-align: center;"><span class="circle" style="margin: 0px 0px 0px -30px; padding: 14px 0px 0px; border: 0px; font-style: inherit; font-variant: inherit; font-weight: inherit; font-stretch: inherit; font-size: 30px; line-height: 30px; font-family: inherit; vertical-align: baseline; text-align: center; float: left; display: block; color: rgb(255, 255, 255); background: rgb(80, 174, 85); height: 46px; width: 60px; border-radius: 50%; box-shadow: rgb(60, 141, 64) -2px -2px 0px 1px inset; position: absolute; top: 0px; left: 113.25px;">2</span><div style="margin: 80px 0px 0px; padding: 0px; border: none; font: inherit; vertical-align: baseline;">
				<h3 style="margin: 0px 0px 10px; padding: 0px; border: 0px; font-style: inherit; font-variant: inherit; font-weight: 500; font-stretch: inherit; font-size: 18px; line-height: 1.25; font-family: &quot;Google Sans&quot;; vertical-align: baseline; color: rgb(33, 33, 33); text-align: center;">BuildingOwner/ Construction</h3>
				<p style="margin: 0px; padding: 0px 11.325px; border: 0px; font: 300 18px/26px Roboto, sans-serif; vertical-align: baseline; color: rgb(97, 97, 97); -webkit-font-smoothing: antialiased;">
					We’ll provide you with microduct so you can install in the building.
				</p>
				</div>
			</li>
			<li style="margin: 0px; padding: 0px; border: 0px; font-style: inherit; font-variant: inherit; font-weight: inherit; font-stretch: inherit; font-size: inherit; line-height: inherit; font-family: Roboto, sans-serif; vertical-align: baseline; position: relative; overflow: hidden; width: 226.5px; float: left; text-align: center;"><span class="circle" style="margin: 0px 0px 0px -30px; padding: 14px 0px 0px; border: 0px; font-style: inherit; font-variant: inherit; font-weight: inherit; font-stretch: inherit; font-size: 30px; line-height: 30px; font-family: inherit; vertical-align: baseline; text-align: center; float: left; display: block; color: rgb(255, 255, 255); background: rgb(80, 174, 85); height: 46px; width: 60px; border-radius: 50%; box-shadow: rgb(60, 141, 64) -2px -2px 0px 1px inset; position: absolute; top: 0px; left: 113.25px;">3</span><div style="margin: 80px 0px 0px; padding: 0px; border: none; font: inherit; vertical-align: baseline;">
				<h3 style="margin: 0px 0px 10px; padding: 0px; border: 0px; font-style: inherit; font-variant: inherit; font-weight: 500; font-stretch: inherit; font-size: 18px; line-height: 1.25; font-family: &quot;Google Sans&quot;; vertical-align: baseline; color: rgb(33, 33, 33); text-align: center;">Google Fiber Construction</h3>
				<p style="margin: 0px; padding: 0px 11.325px; border: 0px; font: 300 18px/26px Roboto, sans-serif; vertical-align: baseline; color: rgb(97, 97, 97); -webkit-font-smoothing: antialiased;">
					We will install bandwidth fabric we’ll connect your property to our network.</p>
				</div>
			</li>
			<li style="margin: 0px; padding: 0px; border: 0px; font-style: inherit; font-variant: inherit; font-weight: inherit; font-stretch: inherit; font-size: inherit; line-height: inherit; font-family: Roboto, sans-serif; vertical-align: baseline; position: relative; overflow: hidden; width: 226.5px; float: left; text-align: center;"><span class="circle" style="margin: 0px 0px 0px -30px; padding: 14px 0px 0px; border: 0px; font-style: inherit; font-variant: inherit; font-weight: inherit; font-stretch: inherit; font-size: 30px; line-height: 30px; font-family: inherit; vertical-align: baseline; text-align: center; float: left; display: block; color: rgb(255, 255, 255); background: rgb(80, 174, 85); height: 46px; width: 60px; border-radius: 50%; box-shadow: rgb(60, 141, 64) -2px -2px 0px 1px inset; position: absolute; top: 0px; left: 113.25px;">4</span><div style="margin: 80px 0px 0px; padding: 0px; border: none; font: inherit; vertical-align: baseline;">
				<h3 style="margin: 0px 0px 10px; padding: 0px; border: 0px; font-style: inherit; font-variant: inherit; font-weight: 500; font-stretch: inherit; font-size: 18px; line-height: 1.25; font-family: &quot;Google Sans&quot;; vertical-align: baseline; color: rgb(33, 33, 33); text-align: center;">Installation</h3>
				<p style="margin: 0px; padding: 0px 11.325px; border: 0px; font: 300 18px/26px Roboto, sans-serif; vertical-align: baseline; color: rgb(97, 97, 97); -webkit-font-smoothing: antialiased;">
					Once your property is connected, you are on!</p>

				<p>Useful resource</p>
				<div>Marketing materials.pdf</div>
				<div>FAQ's</div>

				<div>Ready for Fiber Revolution? Click link below </div>

				</div>
				<br />
				
					<p style="margin: 0px auto; font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; font-size: 16px; max-width: 600px; padding: 40px 0px 15px; color: rgb(153, 153, 153); font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration-style: initial; text-decoration-color: initial;">
						Thank you for your interest in Teleric Fiber.</p>
					<fieldset style="border: 0px; margin: 15px 0px 40px; padding: 0px; font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;">
						<ul style="margin: 10px 0px; font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; list-style: none; padding: 0px; max-width: 600px;">
							<li id="f-container-company" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; margin: 10px 0px;">
								<label for="f-company" style="display: block; margin: 0px 0px 3px; font-weight: 400; font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; color: rgb(85, 85, 85); font-size: 16px;">
								Ownership entity *</label><input id="f-company" name="company" style="font-family: arial, sans-serif; font-size: 16px; -webkit-font-smoothing: antialiased; width: 600px; background: transparent; border-top: none; border-right: none; border-left: none; border-image: initial; border-bottom: 1px solid rgb(153, 153, 153); border-radius: 0px; color: rgb(68, 68, 68); display: block; height: 40px; line-height: normal; outline: none; max-width: 600px; margin-bottom: 40px; padding: 6px 10px; box-sizing: border-box;" type="text" /></li>
							<li id="f-container-00Nd0000007J6PD" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; margin: 10px 0px;">
								<label for="f-00Nd0000007J6PD" style="display: block; margin: 0px 0px 3px; font-weight: 400; font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; color: rgb(85, 85, 85); font-size: 16px;">
								Property Name *</label><input id="f-00Nd0000007J6PD" name="00Nd0000007J6PD" style="font-family: arial, sans-serif; font-size: 16px; -webkit-font-smoothing: antialiased; width: 600px; background: transparent; border-top: none; border-right: none; border-left: none; border-image: initial; border-bottom: 1px solid rgb(153, 153, 153); border-radius: 0px; color: rgb(68, 68, 68); display: block; height: 40px; line-height: normal; outline: none; max-width: 600px; margin-bottom: 40px; padding: 6px 10px; box-sizing: border-box;" type="text" /></li>
							<li id="f-container-00Nd0000008A2P0" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; margin: 10px 0px;">
								<label for="f-00Nd0000008A2P0" style="display: block; margin: 0px 0px 3px; font-weight: 400; font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; color: rgb(85, 85, 85); font-size: 16px;">
								Street *</label><input id="f-00Nd0000008A2P0" name="00Nd0000008A2P0" style="font-family: arial, sans-serif; font-size: 16px; -webkit-font-smoothing: antialiased; width: 600px; background: transparent; border-top: none; border-right: none; border-left: none; border-image: initial; border-bottom: 1px solid rgb(153, 153, 153); border-radius: 0px; color: rgb(68, 68, 68); display: block; height: 40px; line-height: normal; outline: none; max-width: 600px; margin-bottom: 40px; padding: 6px 10px; box-sizing: border-box;" type="text" /></li>
							<li id="f-container-00Nd0000008A2Ou" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; margin: 10px 0px;">
								<label for="f-00Nd0000008A2Ou" style="display: block; margin: 0px 0px 3px; font-weight: 400; font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; color: rgb(85, 85, 85); font-size: 16px;">
								City *</label><input id="f-00Nd0000008A2Ou" name="00Nd0000008A2Ou" style="font-family: arial, sans-serif; font-size: 16px; -webkit-font-smoothing: antialiased; width: 600px; background: transparent; border-top: none; border-right: none; border-left: none; border-image: initial; border-bottom: 1px solid rgb(153, 153, 153); border-radius: 0px; color: rgb(68, 68, 68); display: block; height: 40px; line-height: normal; outline: none; max-width: 600px; margin-bottom: 40px; padding: 6px 10px; box-sizing: border-box;" type="text" /></li>
							<li id="f-container-00Nd0000008A2Oy" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; margin: 10px 0px;">
								<label for="f-00Nd0000008A2Oy" style="display: block; margin: 0px 0px 3px; font-weight: 400; font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; color: rgb(85, 85, 85); font-size: 16px;">
								State *</label><select id="f-00Nd0000008A2Oy" name="00Nd0000008A2Oy" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; background: transparent; border-top: none; border-right: none; border-left: none; border-image: initial; border-bottom: 1px solid rgb(153, 153, 153); border-radius: 0px; color: rgb(84, 84, 84); display: block; font-size: 16px; height: 40px; line-height: 40px; outline: none; max-width: 600px; width: 600px; margin-bottom: 40px;">
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="Please select">Please select</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="AK">AK</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="AL">AL</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="AR">AR</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="AZ">AZ</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="CA">CA</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="CO">CO</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="CT">CT</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="DE">DE</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="FL">FL</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="GA">GA</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="HI">HI</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="IA">IA</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="ID">ID</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="IL">IL</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="IN">IN</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="KS">KS</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="KY">KY</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="LA">LA</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="MA">MA</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="MD">MD</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="ME">ME</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="MI">MI</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="MN">MN</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="MO">MO</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="MS">MS</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="MT">MT</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="NC">NC</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="ND">ND</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="NE">NE</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="NH">NH</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="NJ">NJ</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="NM">NM</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="NV">NV</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="NY">NY</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="OH">OH</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="OK">OK</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="OR">OR</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="PA">PA</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="RI">RI</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="SC">SC</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="SD">SD</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="TN">TN</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="TX">TX</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="UT">UT</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="VA">VA</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="VT">VT</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="WA">WA</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="WI">WI</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="WV">WV</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="WY">WY</option>
								</select></li>
							<li id="f-container-00Nd0000008A2P2" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; margin: 10px 0px;">
								<label for="f-00Nd0000008A2P2" style="display: block; margin: 0px 0px 3px; font-weight: 400; font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; color: rgb(85, 85, 85); font-size: 16px;">
								Postal or zip code *</label><input id="f-00Nd0000008A2P2" name="00Nd0000008A2P2" style="font-family: arial, sans-serif; font-size: 16px; -webkit-font-smoothing: antialiased; width: 600px; background: transparent; border-top: none; border-right: none; border-left: none; border-image: initial; border-bottom: 1px solid rgb(153, 153, 153); border-radius: 0px; color: rgb(68, 68, 68); display: block; height: 40px; line-height: normal; outline: none; max-width: 600px; margin-bottom: 40px; padding: 6px 10px; box-sizing: border-box;" type="text" /></li>
							<li id="f-container-00Nd0000007J6Uc" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; margin: 10px 0px;">
								<label for="f-00Nd0000007J6Uc" style="display: block; margin: 0px 0px 3px; font-weight: 400; font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; color: rgb(85, 85, 85); font-size: 16px;">
								Number of units/suites *</label><input id="f-00Nd0000007J6Uc" name="00Nd0000007J6Uc" style="font-family: arial, sans-serif; font-size: 16px; -webkit-font-smoothing: antialiased; width: 600px; background: transparent; border-top: none; border-right: none; border-left: none; border-image: initial; border-bottom: 1px solid rgb(153, 153, 153); border-radius: 0px; color: rgb(68, 68, 68); display: block; height: 40px; line-height: normal; outline: none; max-width: 600px; margin-bottom: 40px; padding: 6px 10px; box-sizing: border-box;" type="text" /></li>
							<li id="f-container-00Nd0000007iKvI" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; margin: 10px 0px;">
								<label for="f-00Nd0000007iKvI" style="display: block; margin: 0px 0px 3px; font-weight: 400; font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; color: rgb(85, 85, 85); font-size: 16px;">
								Type of building you manage *</label><select id="f-00Nd0000007iKvI" name="00Nd0000007iKvI" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; background: transparent; border-top: none; border-right: none; border-left: none; border-image: initial; border-bottom: 1px solid rgb(153, 153, 153); border-radius: 0px; color: rgb(84, 84, 84); display: block; font-size: 16px; height: 40px; line-height: 40px; outline: none; max-width: 600px; width: 600px; margin-bottom: 40px;">
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="Please select">Please select</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="Residential">Residential</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="Commercial">Commercial</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="Mixed use">Mixed use</option>
								</select></li>
							<li id="f-container-00Nd0000007ivlP" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; margin: 10px 0px;">
								<label for="f-00Nd0000007ivlP" style="display: block; margin: 0px 0px 3px; font-weight: 400; font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; color: rgb(85, 85, 85); font-size: 16px;">
								Is your property fully built? *</label><select id="f-00Nd0000007ivlP" name="00Nd0000007ivlP" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; background: transparent; border-top: none; border-right: none; border-left: none; border-image: initial; border-bottom: 1px solid rgb(153, 153, 153); border-radius: 0px; color: rgb(84, 84, 84); display: block; font-size: 16px; height: 40px; line-height: 40px; outline: none; max-width: 600px; width: 600px; margin-bottom: 40px;">
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="Please select">Please select</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="Yes">Yes</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="No">No</option>
								</select></li>
							<li id="f-container-00Nd0000007iwVX" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; margin: 10px 0px;">
								<label for="f-00Nd0000007iwVX" style="display: block; margin: 0px 0px 3px; font-weight: 400; font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; color: rgb(85, 85, 85); font-size: 16px;">
								Is there anything else we should know about this property?</label><textarea id="f-00Nd0000007iwVX" cols="40" name="00Nd0000007iwVX" rows="10" style="font-family: Roboto, sans-serif; font-size: 16px; -webkit-font-smoothing: antialiased; display: block; max-width: 600px; width: 600px; color: rgb(84, 84, 84); line-height: 20px; padding: 6px 10px; box-sizing: border-box; background: transparent; border-top: none; border-right: none; border-left: none; border-image: initial; border-bottom: 1px solid rgb(153, 153, 153); border-radius: 0px; height: 60px; outline: none; margin-bottom: 40px;"></textarea></li>
							<li id="f-container-00Nd0000008A2O1" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; margin: 10px 0px;">
								<label for="f-00Nd0000008A2O1" style="display: block; margin: 0px 0px 3px; font-weight: 400; font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; color: rgb(85, 85, 85); font-size: 16px;">
								Your relationship to property</label><select id="f-00Nd0000008A2O1" name="00Nd0000008A2O1" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; background: transparent; border-top: none; border-right: none; border-left: none; border-image: initial; border-bottom: 1px solid rgb(153, 153, 153); border-radius: 0px; color: rgb(84, 84, 84); display: block; font-size: 16px; height: 40px; line-height: 40px; outline: none; max-width: 600px; width: 600px; margin-bottom: 40px;">
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="Please select">Please select</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="Property Owner">Property Owner</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="Property Manager">Property Manager</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="Leasing Company">Leasing Company</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="Tenant">Tenant</option>
									<option style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased;" value="Other">Other</option>
								</select></li>
							<li id="f-container-first_name" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; margin: 10px 0px;">
								<label for="f-first_name" style="display: block; margin: 0px 0px 3px; font-weight: 400; font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; color: rgb(85, 85, 85); font-size: 16px;">
								First Name *</label><input id="f-first_name" name="first_name" style="font-family: arial, sans-serif; font-size: 16px; -webkit-font-smoothing: antialiased; width: 600px; background: transparent; border-top: none; border-right: none; border-left: none; border-image: initial; border-bottom: 1px solid rgb(153, 153, 153); border-radius: 0px; color: rgb(68, 68, 68); display: block; height: 40px; line-height: normal; outline: none; max-width: 600px; margin-bottom: 40px; padding: 6px 10px; box-sizing: border-box;" type="text" /></li>
							<li id="f-container-last_name" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; margin: 10px 0px;">
								<label for="f-last_name" style="display: block; margin: 0px 0px 3px; font-weight: 400; font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; color: rgb(85, 85, 85); font-size: 16px;">
								Last Name *</label><input id="f-last_name" name="last_name" style="font-family: arial, sans-serif; font-size: 16px; -webkit-font-smoothing: antialiased; width: 600px; background: transparent; border-top: none; border-right: none; border-left: none; border-image: initial; border-bottom: 1px solid rgb(153, 153, 153); border-radius: 0px; color: rgb(68, 68, 68); display: block; height: 40px; line-height: normal; outline: none; max-width: 600px; margin-bottom: 40px; padding: 6px 10px; box-sizing: border-box;" type="text" /></li>
							<li id="f-container-email" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; margin: 10px 0px;">
								<label for="f-email" style="display: block; margin: 0px 0px 3px; font-weight: 400; font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; color: rgb(85, 85, 85); font-size: 16px;">
								Email *</label><input id="f-email" name="email" style="font-family: arial, sans-serif; font-size: 16px; -webkit-font-smoothing: antialiased; width: 600px; background: transparent; border-top: none; border-right: none; border-left: none; border-image: initial; border-bottom: 1px solid rgb(153, 153, 153); border-radius: 0px; color: rgb(68, 68, 68); display: block; height: 40px; line-height: normal; outline: none; max-width: 600px; margin-bottom: 40px; padding: 6px 10px; box-sizing: border-box;" type="text" /></li>
							<li id="f-container-phone" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; margin: 10px 0px;">
								<label for="f-phone" style="display: block; margin: 0px 0px 3px; font-weight: 400; font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; color: rgb(85, 85, 85); font-size: 16px;">
								Phone number *</label><input id="f-phone" name="phone" style="font-family: arial, sans-serif; font-size: 16px; -webkit-font-smoothing: antialiased; width: 600px; background: transparent; border-top: none; border-right: none; border-left: none; border-image: initial; border-bottom: 1px solid rgb(153, 153, 153); border-radius: 0px; color: rgb(68, 68, 68); display: block; height: 40px; line-height: normal; outline: none; max-width: 600px; margin-bottom: 40px; padding: 6px 10px; box-sizing: border-box;" type="text" /></li>
							<li id="f-container-lead_source" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; margin: 10px 0px;"></li>
							<li id="f-container-retURL" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; margin: 10px 0px;"></li>
							<li id="f-container-recordType" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; margin: 10px 0px;"></li>
							<li id="f-container-rating" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; margin: 10px 0px;"></li>
							<li id="f-container-companyname" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; margin: 10px 0px;"></li>
							<li id="f-container-contactname" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; margin: 10px 0px;"></li>
							<li id="f-container-parentcompany" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; margin: 10px 0px;"></li>
							<li id="f-container-siteurl" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; margin: 10px 0px;"></li>
							<li id="f-container-currency" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; margin: 10px 0px;"></li>
							<li id="f-container-oid" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; margin: 10px 0px;"></li>
							<li id="f-container-00Nd00000089X9y" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; margin: 10px 0px;"></li>
							<li id="f-container-token" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; margin: 10px 0px;"></li>
							<li id="f-container-token0" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; margin: 10px 0px;">
								<input id="collects-pii-spii-checkbox" class="f-min" name="collects-pii-spii-checkbox" onclick="formbox.ToggleSubmit();" style="font-family: Roboto, sans-serif; font-size: 16px; -webkit-font-smoothing: antialiased; width: auto; background: transparent; border-top: none; border-right: none; border-left: none; border-image: initial; border-bottom: 1px solid rgb(153, 153, 153); border-radius: 0px; color: rgb(84, 84, 84); display: inline-block; height: 14px; line-height: 20px; outline: none; max-width: 600px; margin-bottom: 0px; vertical-align: top;" type="checkbox" value="True" /><span>&nbsp;<span style="color: rgb(68, 68, 68); font-family: Roboto, sans-serif; font-size: 13px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: left; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; background-color: rgb(255, 255, 255); text-decoration-style: initial; text-decoration-color: initial; display: inline !important; float: none;">I 
								accept Teleric&#39;s&nbsp;</span><a href="#" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; text-decoration: none; color: rgb(120, 71, 178); font-size: 13px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: left; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; background-color: rgb(255, 255, 255);" target="_blank">Terms and Conditions</a><span style="color: rgb(68, 68, 68); font-family: Roboto, sans-serif; font-size: 13px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: left; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; background-color: rgb(255, 255, 255); text-decoration-style: initial; text-decoration-color: initial; display: inline !important; float: none;">&nbsp;and 
								acknowledge that my information will be used in accordance with Teleic&#39;s&nbsp;</span><a href="#" style="font-family: Roboto, sans-serif; -webkit-font-smoothing: antialiased; text-decoration: none; color: rgb(120, 71, 178); font-size: 13px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: left; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; background-color: rgb(255, 255, 255);" target="_blank">Privacy Policy</a><span style="color: rgb(68, 68, 68); font-family: Roboto, sans-serif; font-size: 13px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: left; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; background-color: rgb(255, 255, 255); text-decoration-style: initial; text-decoration-color: initial; display: inline !important; float: none;">.</span></span></li>
						</ul>
					</fieldset>			</li>
		</ul> -->
</asp:Content>


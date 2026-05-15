<%@ Page Language="C#" AutoEventWireup="true" CodeFile="product.aspx.cs" Inherits="product" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
 <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <title>.:: teleric ::.</title>

    <link rel="stylesheet" href="css/animate.css" />
    <link rel="stylesheet" href="css/bootstrap.min.css" />
    <link rel="stylesheet" href="css/formValidation.min.css" />
    <link rel="stylesheet" href="css/font-awesome.min.css" />
    <link rel="stylesheet" href="css/webfont.css" />
    <link rel="stylesheet" href="css/owl.carousel.min.css" />
    <link rel="stylesheet" href="css/owl.theme.min.css" />
    <link rel="stylesheet" href="css/fonts.css" />
    <link rel="stylesheet" href="css/style.css" />
</head>
<body class="dummy-cls">
       <form id="form1" runat="server">
     <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <div class="grid_sys hidden" style="background-image:url('#'); position:fixed; left:0;right:0;top:0;bottom:0; width:100%;z-index:9999999999999999999999999999999;min-height:1024px; background-position:center center;"></div>
    <div class="loader">
        <div class="loader-brand">

            <svg viewBox="0 0 600 300">
                <!-- Symbol-->
                <symbol id="s-text">
                    <text text-anchor="middle" x="50%" y="50%" dy=".35em">
                        <tspan class="bold">T</tspan>EL<tspan class="bold">ERIC</tspan>
                    </text>
                </symbol>
                <!-- Duplicate symbols-->
                <use class="text" xlink:href="#s-text"></use>
                <use class="text" xlink:href="#s-text"></use>
                <use class="text" xlink:href="#s-text"></use>
                <use class="text" xlink:href="#s-text"></use>
                <use class="text" xlink:href="#s-text"></use>
            </svg>

        </div>
    </div>

    <!-- Modal -->
    <div class="login_pop">
        <div class="modal fade" id="myModal" role="dialog">
            <div class="modal-dialog">
                <!-- Modal content-->
                <div class="modal-content">
                    <div class="modal-header">
                        <button type="button" class="close" data-dismiss="modal">&times;</button>
                        <img src="images/logo/iteleric.png" class="img-responsive" alt="logo">
                    </div>
                    <div class="modal-body">
                        <div class="login_sec">
                            <h3>Login to Iteleric</h3>
                      
                                <div class="form-group">
                                    <asp:TextBox ID="TextBox4" runat="server" class="form-control"></asp:TextBox>
                                    <cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender4" runat="server" TargetControlID="TextBox4" WatermarkText="Username or Email"></cc1:TextBoxWatermarkExtender>
                                   <%-- <input type="text" placeholder="Username or Email" class="form-control">--%>
                                </div>
                                <div class="form-group">
                                      <asp:TextBox ID="TextBox5" runat="server" class="form-control"></asp:TextBox>
                                    <cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender5" runat="server" TargetControlID="TextBox5" WatermarkText="password"></cc1:TextBoxWatermarkExtender>
                                   <%-- <input type="password" placeholder="password" class="form-control">--%>
                                </div>
                                <div class="form-group">
                                       <asp:Button ID="Button2" runat="server" Text="Login"  class="form-control" />
                                    <%--<input type="submit" value="Login" class="form-control">--%>
                                </div>
                         
                                <div class="form-group">
                                    <a href="#" class="go_password">Forgot Your Password?</a>
                                    <p>Don't have any account? <a href="register.html">Sign Up</a> </p>
                                </div>
                           
                        </div>


                        <div class="forgot_sec">
                            <h3>Forgot your Password</h3>
                       <%--     <form>--%>
                                <div class="form-group">
                                  <asp:TextBox ID="TextBox6" runat="server" class="form-control"></asp:TextBox>
                                    <cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender6" runat="server" TargetControlID="TextBox6" WatermarkText="Username or Email"></cc1:TextBoxWatermarkExtender>
                                </div>

                                <div class="form-group">
                                      <asp:Button ID="Button3" runat="server" Text="Login"  class="form-control" />
                                </div>
                                <div class="form-group">

                                    <p>Back to login? <a href="#" class="back_login">Sign Up</a> </p>
                                </div>
                          <%--  </form>--%>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
   

    <header class="header">

        <div class="top-container">
            <div class="header_top">
                <div class="container">
                    <ul class="pull-right">
                        <li><p class="">Call Us: 630-382-8601</p></li>
                        <li>
                            <a href="#" class="search-icon"><i class="ficon dripicons-search"></i></a>

                        </li>
                        <div class="search_open_box">
                            <asp:TextBox ID="TextBox11" runat="server"></asp:TextBox>
                            <cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender11" runat="server" TargetControlID="TextBox11" WatermarkText="Search"></cc1:TextBoxWatermarkExtender>
                            <asp:Button ID="Button5" runat="server" Text="Go" />
                            <%--<input type="text" placeholder="Search">--%>
                         <%--   <button>Go</button>--%>
                        </div>
                    </ul>

                </div>

            </div>
            <div class="navbar-primary affixnav" data-spy="affix" data-offset-top="100">
                <div class="container">
                    <div class="navbar-header">
                        <button type="button" class="navbar-toggle collapsed" data-toggle="collapse" data-target="#navbar-collapse">
                            <span class="sr-only">Toggle navigation</span>
                            <span class="icon-bar"></span>
                            <span class="icon-bar"></span>
                            <span class="icon-bar"></span>
                        </button>
                        <div class="logo-image">
                            <a href="#" class="brand js-target-scroll">
                                <img src="images/logo/logo_white.png" alt="logo-image" class="logo-normal" /> <span><span class="bold"></span><span class="bold"></span></span>
                                <!-- <img src="images/logo-hover.png" alt="logo-image" class="logo-hover" />-->
                            </a>

                            <a href="#" class="brand js-target-scroll logo2">

                                <img src="images/logo/logo_black.png" alt="logo-image" class="logo-hover" />
                                <span><span class="bold">TELERIC</span><span class="bold"></span></span>
                            </a>
                        </div>
                    </div>





                    <!--login Model-->
                    <div class="collapse navbar-collapse" id="navbar-collapse">

                        <ul class="nav navbar-nav navbar-right underline">
                            <li class="active dropdown">
                                <a href="#" class="js-target-scroll">Order</a>
                            </li>
                            <li>
                                <a href="#" class="js-target-scroll" data-toggle="modal" data-target="#myModal">Sign In</a>
                            </li>

                            <li><a href="support.aspx" class="js-target-scroll">Support</a></li>
                            <li><a href="support-details.aspx" class="js-target-scroll">Business</a></li>


                            <!--<li class="dropdown">
                                <a href="#" class="js-target-scroll dropdown-toggle" data-toggle="dropdown" role="button" aria-haspopup="true" aria-expanded="false">Deployment Plans <span class="caret"></span></a>
                                <ul class="dropdown-menu">
                                    <li><a href="#">Naperville</a></li>
                                    <li><a href="#">Oakbrook</a></li>
                                    <li><a href="#">Warrenville</a></li>

                                </ul>
                            </li>-->
                            <!--<li><a href="#" class="js-target-scroll"></a></li>-->
                            <!--<li>
                                <a href="#" class="js-target-scroll">CONTACT US</a>
                            </li>-->
                            <!--<li class="search-icon">
                                <a href="contact.html" class="js-target-scroll hidden-md hidden-sm hidden-xs"><i class="ficon dripicons-search"></i></a>
                            </li>-->
                        </ul>
                        <ul class="nav navbar-nav navbar-right underline menu_2">
                            <li class="dropdown">
                                <a href="product.aspx" class="js-target-scroll dropdown-toggle" data-toggle="dropdown" role="button" aria-haspopup="true" aria-expanded="false">Products <span class="caret"></span></a>
                                <ul class="dropdown-menu">
                                    <li><a href="#">Internet</a></li>
                                    <li><a href="#">TV</a></li>
                                    <li><a href="#">Phone</a></li>
                                    <li><a href="#">TV Phone</a></li>
                                    <li><a href="#">Home Automation</a></li>
                                </ul>
                            </li>

                            <li class="dropdown">
                                <a href="#" class="js-target-scroll dropdown-toggle" data-toggle="dropdown" role="button" aria-haspopup="true" aria-expanded="false">Bundles <span class="caret"></span></a>
                                <ul class="dropdown-menu">
                                    <li><a href="#">All Deals</a></li>
                                    <li><a href="#">Triple Plan</a></li>
                                    <li><a href="#">Double Plan</a></li>
                                    <li><a href="#">Latino Package</a></li>
                                </ul>
                            </li>
                            <li class="dropdown">
                                <a href="#" class="js-target-scroll dropdown-toggle" data-toggle="dropdown" role="button" aria-haspopup="true" aria-expanded="false">Technology <span class="caret"></span></a>
                                <!--<ul class="dropdown-menu">
                                    <li><a href="#">My Account</a></li>
                                    <li><a href="#">Add Services</a></li>
                                    <li><a href="#">Move Services</a></li>
                                   <li><a href="#">Our Guarantee</a></li>
                                </ul>-->
                            </li>
                            <li class="dropdown">
                                <a href="#" class="js-target-scroll dropdown-toggle" data-toggle="dropdown" role="button" aria-haspopup="true" aria-expanded="false">Accounts <span class="caret"></span></a>
                                <ul class="dropdown-menu">
                                    <li><a href="#">My Account</a></li>
                                    <li><a href="#">Add Services</a></li>
                                    <li><a href="#">Move Services</a></li>
                                    <li><a href="#">Our Guarantee</a></li>
                                </ul>
                            </li>
                            <a href="javascript:void(0)" class="check_avaliability">Check Avaliability</a>
                        </ul>
                        <div class="check_avaliability_in transition">
                            
  
                           <%-- <form >--%>
                                <div class="col-sm-5 no_padding">
                                    <label>Street Address</label>
                                    <asp:TextBox ID="TextBox1" runat="server" class="form-control"></asp:TextBox>
                                         <cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender1" runat="server" WatermarkText="Street Address" TargetControlID="TextBox1"></cc1:TextBoxWatermarkExtender>
                                   <%-- <input class="form-control" placeholder="Street Address" type="text">--%>
                                </div>
                                <div class="col-sm-3 no_padding">
                                    <label>Suite/Apartment</label>
                                      <asp:TextBox ID="TextBox2" runat="server" class="form-control"></asp:TextBox>
                                     <cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender2" runat="server" WatermarkText="Apt/Unit/Suite" TargetControlID="TextBox2"></cc1:TextBoxWatermarkExtender>
                                  <%--  <input class="form-control" placeholder="Apt/Unit/Suite" type="text">--%>
                                </div>
                                <div class="col-sm-2 no_padding">
                                 
                                    <label>Zip Code</label>
                                      <asp:TextBox ID="TextBox3" runat="server" class="form-control"></asp:TextBox>
                                      <cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender3" runat="server" WatermarkText="ZipCode" TargetControlID="TextBox3"></cc1:TextBoxWatermarkExtender>
                                  <%--  <input class="form-control" placeholder="ZipCode" type="text">--%>
                                </div>
                                <div class="col-sm-2">
                                    <label>Avalibility</label>
                                    <asp:Button ID="Button1" runat="server" Text="Submit" class="form-control" />
                                  <%--  <input class="form-control" value="Submit" type="submit">--%>
                                </div>
                         
                        </div>
                    </div>

                </div>
            </div>
        </div>
    </header>
            <div class="content">
        <!-- banner starts -->
        <section id="banner" class="banner">
            <div class="layer">
                <div class="container">
                    <div class="row">
                        <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12  text-center">
                            <div class="blog-text">
                                <h1 class="banner_heading">Products</h1>
                               <!-- <h6 class="slider-sub-heading gettoknow">GET TO KNOW AS</h6>-->
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- banner ends -->
        <main class="main">
            <!-- what we do -->
            
            <section id="creative_content" class="creative_content">
                <div class="container">
                    <div class="row">
                        <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                            <div class="servive_creative_content-text ">
                                <h6>Offers</h6>
                                <h1>Shop For</h1>
                                <hr class="hr-bg bg9">
                                <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Aliquam vehicula mollis urna vel dignissim. Integer tincidunt viverra est.</p>
                            </div>
                        </div>
                    </div>
                    <!--<div class="row">
                        <div class="col-xs-6 col-sm-3 col-md-3 col-lg-2">
                            <a href="#"><img src="images/creative-concepts-wp-1.jpg" class="img-responsive" alt="creative_content_1">
							<span>Internet</span></a>
                        </div>
                        <div class="col-xs-6 col-sm-3 col-md-3 col-lg-2">
                            <img src="images/creative-concepts-wp-2.jpg" class="img-responsive" alt="creative_content_2">
							<span>TV</span>
                        </div>
                        <div class="col-xs-6 col-sm-3 col-md-3 col-lg-2">
                            <img src="images/creative-concepts-wp-3.jpg" class="img-responsive" alt="creative_content_3">
							<span>Phone</span>
                        </div>
                        <div class="col-xs-6 col-sm-3 col-md-3 col-lg-2">
                            <img src="images/creative-concepts-wp-4.jpg" class="img-responsive" alt="creative_content_4">
							<span>TV Phone</span>
                        </div>
                        <div class="col-xs-6 col-sm-3 col-md-3 col-lg-2">
                            <img src="images/creative-concepts-wp-5.jpg" class="img-responsive" alt="creative_content_5">
							<span>Home Automation</span>
                        </div>
                        
                    </div>-->
					
					<div class="row">
						<div class="products_offers">
						<ul class="nav nav-tabs">
							<li class="active"><a href="#internet" data-toggle="tab">Internet</a></li>
							<li><a href="#tv" data-toggle="tab">TV</a></li>
							<li><a href="#phone" data-toggle="tab">Phone</a></li>
							<li><a href="#tvphone" data-toggle="tab">TV Phone</a></li>
							<li><a href="#home_automation" data-toggle="tab">Home Automation</a></li>
						</ul>
						<div class="tab-content">
							<div class="tab-pane fade in active" id="internet">
								<div class="table-responsive">
									<table class="table table-striped">
										 <thead class="thead-inverse">
											<tr>
												<td>Sno</td>
												<td>Plan</td>
												<td>Price</td>
												<td>Internet Speed</td>
												<td>Uploading </td>
												<td>Downloading </td>
											</tr>
										</thead>
										<tbody>
											<tr>
												<td>1</td>
												<td>Basic Plan</td>
												<td>200/-</td>
												<td>10Mbps</td>
												<td>Unlimited</td>
												<td>Unlimited</td>
											</tr>
											<tr>
												<td>2</td>
												<td>Normal Plan</td>
												<td>500/-</td>
												<td>50Mbps</td>
												<td>Unlimited</td>
												<td>Unlimited</td>
											</tr>
											<tr>
												<td>3</td>
												<td>Basic Plan</td>
												<td>200/-</td>
												<td>10Mbps</td>
												<td>Unlimited</td>
												<td>Unlimited</td>
											</tr>
											<tr>
												<td>4</td>
												<td>Basic Plan</td>
												<td>200/-</td>
												<td>10Mbps</td>
												<td>Unlimited</td>
												<td>Unlimited</td>
											</tr>
											<tr>
												<td>5</td>
												<td>Golden Plan</td>
												<td>2000/-</td>
												<td>100Mbps</td>
												<td>Unlimited</td>
												<td>Unlimited</td>
											</tr>
										</tbody>
									</table>
								</div>
							</div>
							<div class="tab-pane fade" id="tv">
								<p>Hai.</p>
							</div>
						</div>
						</div>
					</div>
                </div>
            </section>
            
            <!-- clients starts -->
            
        </main>
    </div>
    <!-- footer starts -->
    <section id="footer" class="footer">
        <div class="container foote-btm">
            <div class="row">
                <div class="col-xs-12 col-sm-6 col-md-6 col-lg-3 footer-responsive-media">
                    <div class="logo-image">
                        <a href="#"><img src="images/logo.png" alt="logo-image" /> 
                        </a>
                    </div>
                    <div class="booss-details">
                        <p class="footer-logo-info">Lorem ipsum dolor sit amet, consectetur adipiscing elit. Aliquam vehicula mollis urna vel dignissim. <a href="#">Read More</a></p>
						
                    </div>
					<ul class="quick_links clearfix">
						<li><a href="#">Orders</a></li>
						<li><a href="#">Sign Up</a></li>
						
						
					</ul>
                </div>
                <div class="col-xs-12 col-sm-6 col-md-6 col-lg-3 footer-responsive-media">
                    <h6 class="creative-sub-heading">Quick Links</h6>
					<ul class="quick_links clearfix">
						<li><a href="#">Support</a></li>
						<li><a href="#">History</a></li>
						<li><a href="#">Contact Us</a></li>
						<li><a href="#">Plans</a></li>
						
					</ul>
                    
                </div>
                <div class="col-xs-12 col-sm-6 col-md-6 col-lg-3 footer-responsive-media">
                    <h6 class="creative-sub-heading">Quick Links</h6>
                    <ul class="quick_links clearfix">
						<li><a href="#">Franchise Opportunities</a></li>
						<li><a href="#">Why Speed Matters</a></li>
						<li><a href="#">Expansion Plans</a></li>
						<li><a href="#">Residental</a></li>
						<li><a href="#">Business</a></li>
					</ul>
                </div>
                <div class="col-xs-12 col-sm-6 col-md-6 col-lg-3">
                    <h6 class="creative-sub-heading">Quick Links</h6>
                    <ul class="quick_links clearfix">
						<li><a href="#">Commericial Manager</a></li>
						<li><a href="#">Blog</a></li>
						<li><a href="#">Work for Us</a></li>
						<li><a href="#">Privacy & Terms</a></li>
						<li><a href="#">Pricing</a></li>
					</ul>
                </div>
            </div>
        </div>
        <div class="copyright-container">
            <div class="container">
                <div class="row">
                    <div class="col-xs-12 col-sm-9 col-md-9 col-lg-9">
                        <p class="copyrights boss-slider-info">&copy; 2017.All rights reserved.</p>
                    </div>
                    <div class="col-xs-12 col-sm-3 col-md-3 col-lg-3">
                        <div class="footer-social-icons">
                            <a href="#" class="footer-icon-link facebook"><i class="fa fa-facebook " aria-hidden="true"></i></a>
                            <a href="#" class="footer-icon-link twitter"><i class="fa fa-twitter" aria-hidden="true"></i></a>
                            <a href="#" class="footer-icon-link google-plus"><i class="fa fa-google-plus" aria-hidden="true"></i></a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <script src="js/jquery.min.js"></script>
    <script type="text/javascript" src="js/formValidation.min.js"></script>
    <script type="text/javascript" src="js/bootstrap.min.js"></script>
    <script src="js/wow.min.js"></script>
    <script src="js/imagesloaded.pkgd.js"></script>
    <script src="js/isotope.pkgd.min.js"></script>
    <script type="text/javascript" src="js/packery-mode.pkgd.min.js"></script>
    <script type="text/javascript" src="js/owl.carousel.min.js"></script>
    <script type="text/javascript" src="js/sliders.js"></script>
	<script>
		$(document).ready(function(){
			$('.search-icon').click(function(){
				$('body').toggleClass('search_box')
				$('body').removeClass('check_avaliability_box')
			});
			$('.check_avaliability').click(function(){
				$('body').toggleClass('check_avaliability_box')
				$('body').removeClass('search_box')
			});
			
			$('.go_password').click(function(){
				$('.login_sec').hide();
				$('.forgot_sec').show();
			});
			$('.back_login').click(function(){
				$('.login_sec').show();
				$('.forgot_sec').hide();
			});
			
		});
	</script>
    </form>
</body>
</html>

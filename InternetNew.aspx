<%@ Page Language="C#" MasterPageFile="~/NewTheme.master" AutoEventWireup="true" CodeFile="InternetNew.aspx.cs" Inherits="InternetNew" %>
<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="Server">
    <title>Internet</title>
    
    <!-- PAGE LEVEL SCRIPTS -->
	<link href="assets/css/color_scheme/blue.css" rel="stylesheet" type="text/css" />
	<link href="assets/css/header-1.css" rel="stylesheet" type="text/css" />
	<link href="assets/css/pack-realestate.css" rel="stylesheet" type="text/css" />
	<link href="assets/css/custom-forms-v2.css" rel="stylesheet" type="text/css" />

   

</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="body" runat="Server">
	
<div class="internet">
    <!-- FULLSCREEN MAP -->
	<div id="map-fullscreen">
		<button><i class="fa fa-remove"></i> </button>
		<div id="gmap-init"></div>
	</div><!-- /FULLSCREEN MAP -->


	<!-- wrapper -->
	<div id="wrapper">
<section>
			<div class="container">
                <div class="availability-checker">
                    <div class="availability-checker-container">
                        <div class="availability-checker-title">
                            <span>Your internet for anything</span> 
                            <span>And Everything.</span>
								</div>
								<div class="availability-checker-subtitle">
									<span>Giggy speed, no data limits, and customer service that’s here to serve <br />And serve with a smile!</span>
								</div>
								<div class="availability-checker-inputs">
								<div class="availability-checker-address">
								   <%-- <input type="text" value="" placeholder="Your Stree Address" />--%>
									<asp:TextBox ID="txtStreetAddress" required runat="server"  placeholder="Your Stree Address" ></asp:TextBox>
								 </div>
								 <div class="availability-checker-unit">
									<%--<input type="text" value="" placeholder="Unit #"/>--%>
									<asp:TextBox ID="txtUnit" required runat="server"  placeholder="Unit #" ></asp:TextBox>
								</div>
								<div class="availability-checker-zip">
								   <%-- <input type="text" value="" placeholder="ZIP" />--%>
									<asp:TextBox ID="txtZip" required runat="server"  placeholder="ZIP" ></asp:TextBox>
								</div>
								<div class="availability-checker-submit">
                                
								<asp:Button ID="btnAvaiability" runat="server" Text="Check availability" placeholder="Check availability" OnClick="btnAvaiability_Click" />
								
                            </div>

                        </div>
                    </div>

                </div>
				<%--<div class="fullwidthbanner" data-height="600" data-shadow="0" data-navigationStyle="preview2">
					<ul class="hide">

		
						<li data-transition="fade" data-slotamount="7" data-masterspeed="300" data-saveperformance="off"
							data-title="Slide 3">
							<img src="assets/images/_smarty/1x1.png" data-lazyload="demo_files/images/wall2.jpg" alt=""
								data-bgfit="cover" data-bgposition="left top" data-bgrepeat="no-repeat" />

							<div class="tp-caption lfr" data-x="left" data-hoffset="60" data-y="85" data-speed="1500" data-start="500"
								data-easing="easeOutExpo" data-elementdelay="0.1" data-endelementdelay="0.1" data-endspeed="300"
								style="z-index: 2;">
								<img src="assets/images/_smarty/1x1.png" data-lazyload="demo_files/images/ipad.png" alt="" />
							</div>

							<div class="tp-caption block_black sft" data-x="right" data-hoffset="-70" data-y="137" data-speed="750"
								data-start="1100" data-easing="easeOutExpo" data-splitin="none" data-splitout="none"
								data-elementdelay="0.1" data-endelementdelay="0.1" data-endspeed="300"
								style="z-index: 3; max-width: auto; max-height: auto; white-space: nowrap;">Smarty Template
							</div>

							<div class="tp-caption block_black sfb" data-x="right" data-hoffset="-70" data-y="176" data-speed="750"
								data-start="1400" data-easing="easeOutExpo" data-splitin="none" data-splitout="none"
								data-elementdelay="0.1" data-endelementdelay="0.1" data-endspeed="300"
								style="z-index: 4; max-width: auto; max-height: auto; white-space: nowrap;">100% Fully Responisve
							</div>

							<div class="tp-caption block_theme_color sft" data-x="right" data-hoffset="-70" data-y="239"
								data-speed="750" data-start="1700" data-easing="easeOutExpo" data-splitin="none" data-splitout="none"
								data-elementdelay="0.1" data-endelementdelay="0.1" data-endspeed="300"
								style="z-index: 5; max-width: auto; max-height: auto; white-space: nowrap;">With Incredible
							</div>

							<div class="tp-caption block_theme_color sfb" data-x="right" data-hoffset="-70" data-y="278"
								data-speed="750" data-start="2000" data-easing="easeOutExpo" data-splitin="none" data-splitout="none"
								data-elementdelay="0.1" data-endelementdelay="0.1" data-endspeed="300"
								style="z-index: 6; max-width: auto; max-height: auto; white-space: nowrap;">Additions &amp;
								Optimizations
							</div>

							<div class="tp-caption block_black sft" data-x="right" data-hoffset="-70" data-y="340" data-speed="750"
								data-start="2300" data-easing="easeOutExpo" data-splitin="none" data-splitout="none"
								data-elementdelay="0.1" data-endelementdelay="0.1" data-endspeed="300"
								style="z-index: 7; max-width: auto; max-height: auto; white-space: nowrap;">For Your Next Projects
							</div>
						</li>

						
						<li data-transition="fade" data-slotamount="1" data-masterspeed="1000" data-saveperformance="off"
							data-title="Slide 6">

							<img src="assets/images/_smarty/1x1.png" data-lazyload="demo_files/images/video/back.jpg" alt="video"
								data-bgposition="center center" data-bgfit="cover" data-bgrepeat="no-repeat">

							<div class="tp-caption tp-fade fadeout fullscreenvideo" data-x="0" data-y="50" data-speed="1000"
								data-start="1100" data-easing="Power4.easeOut" data-elementdelay="0.01" data-endelementdelay="0.1"
								data-endspeed="1500" data-endeasing="Power4.easeIn" data-autoplay="true"
								data-autoplayonlyfirsttime="false" data-nextslideatend="true" data-volume="mute" data-forceCover="1"
								data-aspectratio="16:9" data-forcerewind="on" style="z-index: 2;">

								<div class="tp-dottedoverlay twoxtwo">
								
								</div>

								<video class="" preload="none" style="widt:100%;height:100%" poster="demo_files/images/video/back.jpg">
									<source src="demo_files/images/video/back.webm" type="video/webm" />
									<source src="demo_files/images/video/back.mp4" type="video/mp4" />
								</video>

							</div>

							<div class="tp-caption customin ltl tp-resizeme text_white" data-x="center" data-y="155"
								data-customin="x:0;y:150;z:0;rotationZ:0;scaleX:1;scaleY:1;skewX:0;skewY:0;opacity:0;transformPerspective:200;transformOrigin:50% 0%;"
								data-speed="800" data-start="1000" data-easing="easeOutQuad" data-splitin="none" data-splitout="none"
								data-elementdelay="0.01" data-endelementdelay="0.1" data-endspeed="1000" data-endeasing="Power4.easeIn"
								style="z-index: 3;">
								<span class="fw-300">DEVELOPMENT / MARKETING / DESIGN / PHOTO</span>
							</div>
						</li>

					</ul>

					<div class="tp-bannertimer">
						<!-- progress bar -->
					</div>
				</div>--%>
			</div>

		</section>

		<section class="section-sm">
			<div class="container">
				<div class="row property-item-list">

					<div class="col-12 col-md-4">

						<div class="property-item property-item-box ">

							<a>
								<img class="img-fluid" src="assets/images/ManRunning.jpg" alt=""/>
							</a>
							<hr /><!-- mobile and boxed separator -->


							<!-- DETAILED LOCATION -->
							<h3 class="text-center"><strong>
									Hard &amp; Harder to match <br />Speed.
								</strong>
							</h3>
							<hr /><!-- mobile and boxed separator -->
							<p class="text-center">Gigabits up and <br>

								Gigabits down <br>Equal speed</p>
							<!-- BUTTONS -->
							<div class="property-item-btn">
								<a href="custompackage.aspx">VIEW OFFER</a>

							</div>

						</div>

					</div>

					<div class="col-12 col-md-4">

						<div class="property-item property-item-box">

							<a>
								<img class="img-fluid" src="assets/images/Gibralter.jpg" alt=""/>
							</a>
							<hr/>
							<!-- SMALL DESCRIPTION -->
							<!-- DETAILED LOCATION -->
							<h3 class="text-center"><strong>
									Reliable &amp; always solid <br />Reliability.
								</strong>
							</h3>
							<hr /><!-- mobile and boxed separator -->
							<p class="text-center">From our fiber network <br>

								Through WiFi throughout your home<br> Every nook &amp; corner</p>
							<!-- BUTTONS -->
							<div class="property-item-btn">
								<a href="custompackage.aspx">VIEW OFFER</a>
							</div>
						</div>
					</div>

					<div class="col-12 col-md-4">

						<div class="property-item property-item-box">

							<a>
								<img class="img-fluid" src="assets/images/HiddenCost.jpg" alt=""/>
							</a>
							<hr/>


							<!-- SMALL DESCRIPTION -->




							<!-- DETAILED LOCATION -->
							<h3 class="text-center"><strong>
									No hidden surprises &amp;<br />Costs.
								</strong>
							</h3>
							<hr /><!-- mobile and boxed separator -->
							<p class="text-center">Straight forward pricing <br>

								Published pricing for all packages <br>Inclusive of all taxes &amp; fee</p>
							<!-- BUTTONS -->
							<div class="property-item-btn">
								<a href="custompackage.aspx">VIEW OFFER</a>

							</div>

						</div>

					</div>

					<div class="col-12 col-md-4">
						<div class="property-item property-item-box">
							<a>
								<img class="img-fluid" src="assets/images/DataCaps.png" alt="Data caps"/>
							</a>
							<hr/>
							<!-- DETAILED LOCATION -->
							<h3 class="text-center"><strong>
									Never and forever<br />No data cap.
								</strong>
							</h3>
							<hr /><!-- mobile and boxed separator -->
							<p class="text-center">Stream 7/25/365 <br>

								You are welcome to download all you can<br>
								no limitations</p>
							<!-- BUTTONS -->
							<div class="property-item-btn">
								<a href="custompackage.aspx">VIEW OFFER</a>

							</div>

						</div>

					</div>

					<div class="col-12 col-md-4">

						<div class="property-item property-item-box">

							<a>
								<img class="img-fluid" src="assets/images/noStringsattached.jpg" alt=""/>
								<!-- Photo by Robert Anasch on Unsplash -->
							</a>
							<hr/>

							<h3 class="text-center"><strong>
									No strings attached &amp; no <br>To get stringed.
								</strong>
							</h3>
							<hr /><!-- mobile and boxed separator -->
							<p class="text-center">Month to month billing <br/>

								No annual contracts &amp; No visit fee<br/>For all the services</p>
							<!-- BUTTONS -->
							<div class="property-item-btn">
								<a href="custompackage.aspx">VIEW OFFER</a>

							</div>

						</div>

					</div>


					<div class="col-12 col-md-4">

						<div class="property-item property-item-box">

							<a>
								<img class="img-fluid" src="assets/images/Connected.jpg" alt="UNCONNECTED"/>
								<!--Photo by Christian Wagner on Unsplash-->
							</a>
							<hr/>

							<h3 class="text-center"><strong>
									Connect &amp; get connected to <br />Everybody.
								</strong>
							</h3>
							<hr /><!-- mobile and boxed separator -->
							<p class="text-center">Sufficient &amp; enough bandwith <br>

								For everybody in the house<br>To connect to anything</p>

							<!-- BUTTONS -->
							<div class="property-item-btn">
								<a href="custompackage.aspx">VIEW OFFER</a>

							</div>

						</div>

					</div>
				</div>
			</div>

	</section>

	<div class="alert alert-default bordered-bottom text-center m-6 subscribe">
		<div class="container">

			<h1 class="text-center">WHAT CAN YOU DO WITH GIGABIT INTERNET SPEED?</h1>
				<h3 class="text-center text-green"><strong>A WHOLE LOT OF WORK AND FUN!</strong></h3>


				<form class="mt-30 wow fadeIn" method="post" action="#">
					<input  class="form-control text-center p-15 fs-20" type="email" name="email"
						placeholder="TYPE YOUR EMAIL" />
					<button class="btn btn-lg btn-block p-20 fs-16 bg-black text-white mt-10" type="submit">YES! SUBSCRIBE
						ME!</button>
				</form>

		</div>
	</div>


	<section id="services" class="services">
		<div class="container">
			<div class="row homev1-services">
				<div class="col-xs-12 col-sm-6 col-md-6 col-lg-6 responsive-col1-change">
					<div class="services-text text-justify">
						<h3 class="sub-heading">KEEPING EVERYONE CONNECTED</h3>
						<hr class="hr-bg bg2 hidden-xs">

						<p class="text-justify">Everyone can do their own internet stuff without buffering or slowing down,
							meaning video chatting, playing video games, studying online, working out, and all simaltenously.</p>

						<h4 class="sub-heading">MAKEING WFH PAINLESS</h4>
						<P class="text-justify">With gigabit uploads, and downloadsyou will never be late for meeting or work
							getting intrrupted.</p>

						<h4 class="sub-heading">STAY IN TOUCH</h4>
						<P class="text-justify">Real life like video conferencing without interruption or freezing is happening,
							where you can enjoy love ones.
						</p>
					</div>
				</div>
				<div class="col-xs-12 col-sm-6 col-md-6 col-lg-6 text-right service-mediaquery"><br><br><br>

					<img class="img-responsive " src="assets/images/Girlonlaptop700X400.jpg" alt="GLT" />
				</div>

			</div>
			<br>
			<div class="row homev1-services">
				<div class="col-xs-12 col-sm-6 col-md-6 col-lg-6 service-mediaquery"><br>
					<img class="img-responsive " src="assets/images/smartHome.jpg" alt="TV" />
					<!--Photo by Sebastian Scholz (Nuki) on Unsplash-->
				</div>
				<div class="col-xs-12 col-sm-6 col-md-6 col-lg-6 responsive-col1-change">
					<div class="services-text  text-justify"><br>
						<h2 class="sub-heading">CONNECT &amp; MAKE YOUR HOME SMART</h2>
						<hr class="hr-bg bg2 stock-bg2 hidden-xs">
						<P class="TEXT-JUSTIFY">When you have multiple giga of internet, it is enough for your smart doorbell, 
							all smart TV's in your house, a smart bike, a smart fridge, smart security devices and cameras, a voice-activated light system, some tablets, 
							a smart temperature thermostat, smart locks to work smoothly. </p>
						<h2 class=""></h2>
						</div>
				</div>
			</div>
			<div class="row homev1-services">
				<div class="col-xs-12 col-sm-6 col-md-6 col-lg-6 responsive-col1-change">
					<div class="services-text text-justify"><br><br>
						<h2 class="sub-heading">WIN MORE WITH LESS LAG.</h2>
						<hr class="hr-bg bg2 hidden-xs">

						<p class="text-justify"> Call it fast action, least lag? Whether you’re flying F-18 in a combat or virtual gardening,
							giga internet is natural fit for gaming. </p>
					</div>
				</div>
				<div class="col-xs-12 col-sm-6 col-md-6 col-lg-6 text-right service-mediaquery"><br><br>
					<img class="img-responsive " src="assets/images/videogame.jpg" alt="vg" />
					<!--Photo by David Švihovec on Unsplash-->
				</div>
			</div>
			<br>
		</div>
	</section>
</div>

   <%-- <!-- PAGE LEVEL SCRIPT -->
	<script async src="assets/js/view/pack_realestate.js"></script>--%>
</div>
		
</asp:Content>

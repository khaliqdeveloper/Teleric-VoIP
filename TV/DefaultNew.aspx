<%@ Page Language="C#" MasterPageFile="~/TV/MasterPageTV.master" AutoEventWireup="true" CodeFile="DefaultNew.aspx.cs" Inherits="TV_DefaultNew" %>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="Server">
    <title>Aawaz</title>

    <!-- PAGE LEVEL SCRIPTS -->
    <link href="assets/css/header-1.css" rel="stylesheet" type="text/css" />
    <link href="assets/css/color_scheme/green.css" rel="stylesheet" type="text/css" id="color_scheme" />
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="body" runat="Server">
    <form id="form1" runat="server">
        <!-- wrapper -->
        <div id="wrapper">
            <!-- REVOLUTION SLIDER -->
            <div class="slider fullwidthbanner-container roundedcorners">

                <div class="fullwidthbanner" data-height="600" data-shadow="0" data-navigationstyle="preview2">
                    <ul class="hide">
                        <li data-transition="fade" data-slotamount="1" data-masterspeed="1000" data-saveperformance="off"
                            data-title="Slide 6">

                            <img src="assets/images/_smarty/1x1.png" data-lazyload="demo_files/images/video/back.jpg" alt="video"
                                data-bgposition="center center" data-bgfit="cover" data-bgrepeat="no-repeat">

                            <div class="tp-caption tp-fade fadeout fullscreenvideo" data-x="0" data-y="50" data-speed="1000"
                                data-start="1100" data-easing="Power4.easeOut" data-elementdelay="0.01" data-endelementdelay="0.1"
                                data-endspeed="1500" data-endeasing="Power4.easeIn" data-autoplay="true"
                                data-autoplayonlyfirsttime="false" data-nextslideatend="true" data-volume="mute" data-forcecover="1"
                                data-aspectratio="16:9" data-forcerewind="on" style="z-index: 2;">

                                <div class="tp-dottedoverlay twoxtwo">
                                    <!-- dotted overlay -->
                                </div>

                                <video class="" preload="none" style="width: 100%; height: 100%" poster="demo_files/images/video/back.jpg">
                                    <source src="assets/images/videos/back.webm" type="video/webm" />
                                    <source src="assets/images/videos/back.mp4" type="video/mp4" />
                                </video>

                            </div>

                            <div class="tp-caption customin ltl tp-resizeme text_white" data-x="center" data-y="155"
                                data-customin="x:0;y:150;z:0;rotationZ:0;scaleX:1;scaleY:1;skewX:0;skewY:0;opacity:0;transformPerspective:200;transformOrigin:50% 0%;"
                                data-speed="800" data-start="1000" data-easing="easeOutQuad" data-splitin="none" data-splitout="none"
                                data-elementdelay="0.01" data-endelementdelay="0.1" data-endspeed="1000" data-endeasing="Power4.easeIn"
                                style="z-index: 3;">
                                <span class="fw-300">LIVE NEWS / TOP SHOWS / AND MORE</span>
                            </div>

                            <div class="tp-caption customin ltl tp-resizeme large_bold_white" data-x="center" data-y="205"
                                data-customin="x:0;y:150;z:0;rotationZ:0;scaleX:1;scaleY:1;skewX:0;skewY:0;opacity:0;transformPerspective:200;transformOrigin:50% 0%;"
                                data-speed="800" data-start="1200" data-easing="easeOutQuad" data-splitin="none" data-splitout="none"
                                data-elementdelay="0.01" data-endelementdelay="0.1" data-endspeed="1000" data-endeasing="Power4.easeIn"
                                style="z-index: 3;">
                                WELCOME TO AAWAZ TV
                            </div>

                            <div class="tp-caption customin ltl tp-resizeme small_light_white font-lato" data-x="center" data-y="295"
                                data-customin="x:0;y:150;z:0;rotationZ:0;scaleX:1;scaleY:1;skewX:0;skewY:0;opacity:0;transformPerspective:200;transformOrigin:50% 0%;"
                                data-speed="800" data-start="1400" data-easing="easeOutQuad" data-splitin="none" data-splitout="none"
                                data-elementdelay="0.01" data-endelementdelay="0.1" data-endspeed="1000" data-endeasing="Power4.easeIn"
                                style="z-index: 3; width: 100%; max-width: 750px; white-space: normal; text-align: center; font-size: 20px;">
                                100+ channels with local sports, news, Cloud DVR included<br>
                                No contracts or hidden fees. Only $54.99/mo.
                            </div>

                            <div class="tp-caption customin ltl tp-resizeme" data-x="center" data-y="363"
                                data-customin="x:0;y:150;z:0;rotationZ:0;scaleX:1;scaleY:1;skewX:0;skewY:0;opacity:0;transformPerspective:200;transformOrigin:50% 0%;"
                                data-speed="800" data-start="1550" data-easing="easeOutQuad" data-splitin="none" data-splitout="none"
                                data-elementdelay="0.01" data-endelementdelay="0.1" data-endspeed="1000" data-endeasing="Power4.easeIn"
                                style="z-index: 3;">
                                <a href="#purchase" class="btn btn-default btn-lg">
                                    <span>START FREE TRIAL</span>
                                </a>
                            </div>
                        </li>
                    </ul>

                    <div class="tp-bannertimer">
                        <!-- progress bar -->
                    </div>
                </div>
            </div>
            <!-- /REVOLUTION SLIDER -->


            <!-- INFO BAR -->
            <section class="info-bar info-bar-clean">
                <div class="container">

                    <div class="row">

                        <div class="col-sm-4">
                            <i class="glyphicon glyphicon-globe"></i>
                            <h3><a href="TVPackagesNew.aspx?menu=packagesmenu">ALL PACKAGES</h3>
                            <p>Packages for all needs </a></p>
                        </div>

                        <div class="col-sm-4">
                            <i class="glyphicon glyphicon-film"></i>
                            <h3><a href="TVPackagesNew.aspx?menu=channelsmenu">CHANNEL LIST</h3>
                            <p>Stations we broadcast</a></p>
                        </div>

                        <div class="col-sm-4">
                            <i class="glyphicon glyphicon-flag"></i>
                            <h3><a href="TVPackagesNew.aspx?menu=themepackmenu">THEME PACKS</h3>
                            <p>Children, sports, fiction</a></p>
                        </div>

                    </div>

                </div>
            </section>
            <!-- /INFO BAR -->


            <!-- / -->

            <!-- RECENT NEWS -->

            <section>
                <div class="text-center">
                    <ul class="pagination">
                        <li class="page-item"><a class="page-link btnpopshows" href="#">POPULAR SHOWS</a></li>
                        <li class="page-item"><a class="page-link btnmovies" href="#">MOVIES</a></li>
                        <li class="page-item"><a class="page-link btnsports" href="#">SPORTS + 4K</a></li>
                        <li class="page-item"><a class="page-link btnnews" href="#">NEWS</a></li>

                    </ul>
                </div>
                <div class="container">

                    <header class="text-center mb-60 popshows">
                        <h1 class="fw-300">Popular Shows</h1>
                        <h2 class="fw-300 letter-spacing-1 fs-13"><span></span></h2>
                    </header>


                    <div class="owl-carousel owl-padding-10 buttons-autohide controlls-over"
                        data-plugin-options='{"singleItem": false, "items":"4", "autoPlay": 4000, "navigation": true, "pagination": false}'>
                        <div class="img-hover">
                            <a href="https://www.nbc.com/americas-got-talent">
							<img class="img-fluid" src="assets/images/AmericaGotTalent.jpg" alt="">
						</a>
						<h4 class="text-center mt-20"><a href="https://www.nbc.com/americas-got-talent">America's Got Talent</a>
						</h4>

                        </div>
                        <div class="img-hover">
						<a href="https://www.tlc.com/tv-shows/90-day-fiance/">
							<img class="img-fluid" src="assets/images/90DayFiancee.jpg" alt="">
						</a>
						<h4 class="text-center mt-20"><a href="https://www.tlc.com/tv-shows/90-day-fiance/">90 Day Fiancé</a></h4>
					</div>

					<div class="img-hover">
						<a href="https://www.nbc.com/this-is-us/video/strangers-part-two/4135315">
							<img class="img-fluid" src="assets/images/ThisIsUs.jpg" alt="">
						</a>
						<h4 class="text-center mt-20"><a href="https://www.nbc.com/this-is-us/video/strangers-part-two/4135315">This
								is US</a></h4>
					</div>

					<div class="img-hover">
						<a href="http://www.mtv.com/shows/jersey-shore-family-vacation">
							<img class="img-fluid" src="assets/images/JerseyShore.jpg" alt="">
						</a>
						<h4 class="text-center mt-20"><a href="http://www.mtv.com/shows/jersey-shore-family-vacation">Jersey Shore
								Family</a></h4>
					</div>

					<div class="img-hover">
						<a href="https://www.hgtv.com/shows/property-brothers/videos">
							<img class="img-fluid" src="assets/images/PropertyBrothers.jpg" alt="">
						</a>
						<h4 class="text-center mt-20"><a href="https://www.hgtv.com/shows/property-brothers/videos">Property
								Brothers</a></h4>
					</div>

					<div class="img-hover">
						<a href="https://www.hgtv.com/shows/house-hunters/videos">
							<img class="img-fluid" src="assets/images/HouseHunters.jpg" alt="">
						</a>
						<h4 class="text-center mt-20"><a href="https://www.hgtv.com/shows/house-hunters/videos">House Hunters</a>
						</h4>
					</div>

					<div class="img-hover">
						<a href="https://www.aetv.com/shows/live-pd"></a>
						<img class="img-fluid" src="assets/images/LivePD.jpg" alt="">
						</a>
						<h4 class="text-center mt-20"><a href="https://www.aetv.com/shows/live-pd">Live PD</a></h4>
					</div>

                    </div>

                </div>
                <div class="container">

                    <header class="text-center mb-60 movies">
                        <h1 class="fw-300">Movies</h1>
                        <h2 class="fw-300 letter-spacing-1 fs-13"><span></span></h2>
                    </header>


                    <div class="owl-carousel owl-padding-10 buttons-autohide controlls-over"
                        data-plugin-options='{"singleItem": false, "items":"4", "autoPlay": 4000, "navigation": true, "pagination": false}'>
                      <div class="img-hover">
						<a
							href="https://www.bing.com/videos/search?q=western+movies&docid=608048497056156801&mid=C8EAE7396D08BB398324C8EAE7396D08BB398324&view=detail&FORM=VIRE">
							<img class="img-fluid" src="assets/images/WildWest.jpg" alt="">
						</a>
						<h4 class="text-center mt-20"><a
								href="https://www.bing.com/videos/search?q=western+movies&docid=608048497056156801&mid=C8EAE7396D08BB398324C8EAE7396D08BB398324&view=detail&FORM=VIRE">Western</a>
						</h4>

					</div>
                       <div class="img-hover">
						<a href="https://www.imdb.com/video/vi3034233625?playlistId=tt1211837&ref_=vp_rv_3">
							<img class="img-fluid" src="assets/images/DoctorStrange.jpg" alt="">
						</a>
						<h4 class="text-center mt-20"><a
								href="https://www.imdb.com/video/vi3034233625?playlistId=tt1211837&ref_=vp_rv_3">Doctor Strange</a></h4>
					</div>

					<div class="img-hover">
						<a href="https://www.imdb.com/video/vi1489877529?playlistId=tt4633694&ref_=tt_ov_vi">
							<img class="img-fluid" src="assets/images/Spiderman.jpg" alt="">
						</a>
						<h4 class="text-center mt-20"><a
								href="https://www.imdb.com/video/vi1489877529?playlistId=tt4633694&ref_=tt_ov_vi">Spiderman</a></h4>
					</div>

					<div class="img-hover">
						<a href="https://www.imdb.com/title/tt0302886/">
							<img class="img-fluid" src="assets/images/OldSchool.jpg" alt="">
						</a>
						<h4 class="text-center mt-20"><a href="https://www.imdb.com/title/tt0302886/">Old School</a></h4>
					</div>

					<div class="img-hover">
						<a href="https://www.marvel.com/">
							<img class="img-fluid" src="assets/images/GuardiansGalaxy.jpg" alt="">
						</a>
						<h4 class="text-center mt-20"><a href="https://www.marvel.com/">Guardians of Galaxy</a></h4>
					</div>

					<div class="img-hover">
						<a href="https://toystory.disney.com/toy-story-2">
							<img class="img-fluid" src="assets/images/ToyStories.jpg" alt="">
						</a>
						<h4 class="text-center mt-20"><a href="https://toystory.disney.com/toy-story-2">Toy Stories</a></h4>
					</div>


                    </div>

                </div>
                <div class="container">

                    <header class="text-center mb-60 sports">
                        <h1 class="fw-300">Sports + 4K</h1>
                        <h2 class="fw-300 letter-spacing-1 fs-13"><span></span></h2>
                    </header>


                    <div class="owl-carousel owl-padding-10 buttons-autohide controlls-over"
                        data-plugin-options='{"singleItem": false, "items":"4", "autoPlay": 4000, "navigation": true, "pagination": false}'>
                        <div class="img-hover">
						<a
							href="https://www.nascar.com/video/franchise/enascar/north-wilkesboro-recap-hamlin-hangs-another-virtual-banner/?minutetv=true">
							<img class="img-fluid" src="assets/images/Nascar.jpg" alt="">
						</a>
						<h4 class="text-center mt-20"><a
								href="https://www.nascar.com/video/franchise/enascar/north-wilkesboro-recap-hamlin-hangs-another-virtual-banner/?minutetv=true">Nascar</a>
						</h4>

					</div>
					<div class="img-hover">
						<a
							href="https://www.nba.com/video/2020/05/10/20200510-magic-johnson-1990-all-star-game-mvp-presentation-his-mom">
							<img class="img-fluid" src="assets/images/nba.jpg" alt="">
						</a>
						<h4 class="text-center mt-20"><a
								href="https://www.nba.com/video/2020/05/10/20200510-magic-johnson-1990-all-star-game-mvp-presentation-his-mom">NBA
								League</a></h4>
					</div>

					<div class="img-hover">
						<a href="https://www.pgatour.com/video.html">
							<img class="img-fluid" src="assets/images/PGA.jpg" alt="">
						</a>
						<h4 class="text-center mt-20"><a href="https://www.pgatour.com/video.html">PGA</a></h4>
					</div>

					<div class="img-hover">
						<a href="https://www.ligue1.com/en">
							<img class="img-fluid" src="assets/images/league.jpg" alt="">
						</a>
						<h4 class="text-center mt-20"><a href="https://www.ligue1.com/en">Ligue 1</a></h4>
					</div>

					<div class="img-hover">
						<a href="https://ligamx.net/">
							<img class="img-fluid" src="assets/images/LigaMx.jpg" alt="">
						</a>
						<h4 class="text-center mt-20"><a href="https://ligamx.net/">Liga MX</a></h4>
					</div>

					<div class="img-hover">
						<a href="https://www.premierleague.com/video/single/1337055">
							<img class="img-fluid" src="assets/images/PremierLeague.jpg" alt="">
						</a>
						<h4 class="text-center mt-20"><a href="https://www.premierleague.com/video/single/1337055">EPL</a></h4>
					</div>

					<div class="img-hover">
						<a href="https://www.premierleague.com/video/single/1337055">
							<img class="img-fluid" src="assets/images/MLB.jpg" alt="">
						</a>
						<h4 class="text-center mt-20"><a
								href="https://www.mlb.com/video/nats-win-tight-game-1-of-2019-ws-1008?t=mlb-at-home">MLB</a></h4>
					</div>


                    </div>

                </div>
                <div class="container">

                    <header class="text-center mb-60 news">
                        <h1 class="fw-300">News</h1>
                        <h2 class="fw-300 letter-spacing-1 fs-13"><span></span></h2>
                    </header>


                    <div class="owl-carousel owl-padding-10 buttons-autohide controlls-over"
                        data-plugin-options='{"singleItem": false, "items":"4", "autoPlay": 4000, "navigation": true, "pagination": false}'>
                        	<div class="img-hover">
						<a href="https://www.cnn.com/">
							<img class="img-fluid" src="assets/images/cnn.jpg" alt="">
						</a>
						<h4 class="text-center mt-20"><a href="https://www.cnn.com/">CNN NEWS</a></h4>

					</div>
					<div class="img-hover">
						<a href="https://www.nbc.com/">
							<img class="img-fluid" src="assets/images/nbc.jpg" alt="">
						</a>
						<h4 class="text-center mt-20"><a href="https://www.nbc.com/">NBC NEWS</a></h4>
					</div>

					<div class="img-hover">
						<a href="https://abc.com">
							<img class=" img-fluid" src="assets/images/abc.jpg" alt="">
						</a>
						<h4 class="text-center mt-20"><a href="https://abc.com">ABC NEWS</a></h4>
					</div>

					<div class="img-hover">
						<a href="https://www.telemundo.com/">
							<img class="img-fluid" src="assets/images/telemundo.jpg" alt="">
						</a>
						<h4 class="text-center mt-20"><a href="https://www.telemundo.com/">TELEMUNDO</a></h4>
					</div>

					<div class="img-hover">
						<a href="https://www.aljazeera.com/">
							<img class="img-fluid" src="assets/images/aljazeera.jpg" alt="">
						</a>
						<h4 class="text-center mt-20"><a href="https://www.aljazeera.com/">AL JAZEERA</a></h4>
					</div>

					<div class="img-hover">
						<a href="http://www.chinanews.com/">
							<img class="img-fluid" src="assets/images/chinaNews.jpg" alt="">
						</a>
						<h4 class="text-center mt-20"><a href="http://www.chinanews.com/">CHINA NEWS</a></h4>
					</div>

					<div class="img-hover">
						<a href="https://www.wsj.com/">
							<img class="img-fluid" src="assets/images/wsj.jpg" alt="">
						</a>
						<h4 class="text-center mt-20"><a href="https://www.wsj.com/">WALL STREET JOURNAL</a></h4>
					</div>

                    </div>

                </div>
            </section>

        </div>
    </form>


    <script>
        $(".btnpopshows").click(function () {
            $([document.documentElement, document.body]).animate({
                scrollTop: $(".popshows").offset().top - 50
            }, 2000);
        });
        $(".btnmovies").click(function () {
            $([document.documentElement, document.body]).animate({
                scrollTop: $(".movies").offset().top - 50
            }, 2000);
        });
        $(".btnsports").click(function () {
            $([document.documentElement, document.body]).animate({
                scrollTop: $(".sports").offset().top - 50
            }, 2000);
        });
        $(".btnnews").click(function () {
            $([document.documentElement, document.body]).animate({
                scrollTop: $(".news").offset().top - 50
            }, 2000);
        });
    </script>
</asp:Content>

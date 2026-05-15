<%@ Page Language="C#" MasterPageFile="~/NewTheme.master" AutoEventWireup="true" CodeFile="Index.aspx.cs" Inherits="Index" %>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="Server">
    <title>Index</title>
    <style>
        .col-sm-6.no_padding {
    width: 100%;
    margin: 1%;
}
    </style>
    <!-- PAGE LEVEL SCRIPTS -->
    <link href="assets/css/header-1.css" rel="stylesheet" type="text/css" />
    <link href="assets/css/color_scheme/green.css" rel="stylesheet" type="text/css" id="color_scheme" />
    <link rel="stylesheet" type="text/css" href="regrow-trees.com/css_root/flaticon.css" />
        <!-- JQUERY SCRIPTS -->
    <script src="Scripts/jquery-3.0.0.js"></script>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="body" runat="Server">
<div class="index">

    
    <!-- HOME -->
    <section id="slider" class="fullheight" data-background-delay="3500" data-background-fade="1000"
      data-background="
           demo_files/images/packs/hotel/cover/banner-big-518-min.jpg
          ,demo_files/images/packs/hotel/cover/banner-family.jpg">

      <!-- Backstretch Navigation -->
      <a class="bs-next" href="#"></a>
      <a class="bs-prev" href="#"></a>


      <div class="display-table">
        <div class="display-table-cell vertical-align-middle">

          <div class="container text-center">
            <h1 class="fw-300 mt-30 mb-0 wow fadeIn animated" data-wow-delay="0.6s">Welcome to Teleric</h1><br>
            <h3> Pioneers in delivering next Generation Immersive Internet experience!</h3>
            <h4>Where speed begins from a Gigabit to Twenty Gigabits and beyond. </h4>

          </div>

        </div>
      </div>

      <span class="raster overlay dark-3 z-index-0">
        <!-- dark|light overlay [0 to 9 opacity] --></span>


    </section>
    <!-- /HOME -->

    <!-- FEATURES -->
    <section id="features">
      <div class="container">

        <header class="text-center mb-60">
          <h2>Our Offerings</h2>
          <p class="lead font-lato">Like No Other!</p>
          <hr />
        </header>

        <!-- FEATURED BOXES 3 -->
        <div class="row">
          <div class="col-md-3 col-6">
            <div class="text-center">
                <a href="/InternetNew.aspx" style="color:black !important">
                    <i class="ico-light ico-lg ico-rounded ico-hover et-dribbble"></i>
                    <h4>Internet</h4>
                    <p>Blazing fast for immersive experience.</p>
                </a>             
            </div>
          </div>
          <div class="col-md-3 col-6">
            <div class="text-center">
				<a href="/TV/DefaultNew.aspx" style="color:black !important">
              <i class="ico-light ico-lg ico-rounded ico-hover et-video"></i>
              <h4>TV</h4>
              <p>On fiber cable, Why change the way you watch. All home TV's.</p>
            </div>
          </div>
          <div class="col-md-3 col-6">
            <div class="text-center">
				<a href="/TV/DefaultNew.aspx" style="color:black !important">
              <i class="ico-light ico-lg ico-rounded ico-hover fa fa-tv"></i>
              <h4>TV</h4>
              <p>On Giga Internet for gaming.<br> For all devices.</p>
            </div>
          </div>
          <div class="col-md-3 col-6">
            <div class="text-center">
				<a href="/htmlpage.html" style="color:black !important">
              <i class="ico-light ico-lg ico-rounded ico-hover et-desktop"></i>
              <h4>TV Phone</h4>
              <p>Talk to your loved ones and friends using your TV and a remote.</p>
            </div>
          </div>

        </div>
        <!-- /FEATURED BOXES 3 -->

        <!-- FEATURED BOXES 3 -->

        <div class="row">
          <div class="col-md-3 col-6">
            <div class="text-center">
				<a href="~/IoT/Default.aspx" style="color:black !important">
              <i class="ico-light ico-lg ico-rounded ico-hover et-gears"></i>
              <h4>Smart Home</h4>
              <p>Free <strong>Smart Home</strong> platform and hardware installation.</p>
            </div>
          </div>
          <div class="col-md-3 col-6">
            <div class="text-center">
				<a href="Phone/Default.aspx" style="color:black !important">
              <i class="ico-light ico-lg ico-rounded ico-hover et-dial"></i>
              <h4>VoIP Phone</h4>
              <p>As a home phone with incoming calls <strong>For Ever Free</strong> . </p>
            </div>
          </div>
          <div class="col-md-3 col-6">
            <div class="text-center">
				<a href="/custompackage.aspx" style="color:black !important">
              <i class="ico-light ico-lg ico-rounded ico-hover et-tools"></i>
              <h4>Customizable</h4>
              <p>You can bundle or customize however you want!</p>
            </div>
          </div>
          <div class="col-md-3 col-6">
            <div class="text-center">
				<a href="/Support.aspx" style="color:black !important">
              <i class="ico-light ico-lg ico-rounded ico-hover et-happy"></i>
              <h4>Service</h4>
              <p>Unconditional <strong>Service with a Smile, Any time, Every Time.</strong></p>
            </div>
          </div>
        </div>
        <!-- /FEATURED BOXES 3 -->

      </div>
    </section>
    <!-- /FEATURES -->


    <!-- PRICING -->
    <section id="pricing">
      <div class="container">

        <header class="text-center mb-60">
          <h2>Explore</h2>
          <p class="lead font-lato">Our products and services</p>
          <hr />
        </header>

        <div class="row">

          <div class="col-md-3 col-sm-3">

            <div class="price-clean">
              <h4>
                Internet
              </h4>
              <h5> and Packages </h5>
              <hr />
              <p>All packages with pricing.<br> For young and old and in between.</p>
              <hr />
              <a href="/InternetNew.aspx" class="btn btn-3d btn-teal">Learn More</a>
            </div>

          </div>

          <div class="col-md-3 col-sm-3">

            <div class="price-clean">
              <h4>
                TV
              </h4>
              <h5> Every where </h5>
              <hr />
              <p>For all devices.<br> For different tastes and viewing preferences.</p>
              <hr />
              <a href="/TV/Defaultnew.aspx" class="btn btn-3d btn-teal">Learn More</a>
            </div>

          </div>

          <div class="col-md-3 col-sm-3">

            <div class="price-clean price-clean-popular">
              <div class="ribbon">
                <div class="ribbon-inner">POPULAR</div>
              </div>

              <h4>
                Smart
              </h4>
              <h5> home </h5>
              <hr />
              <p>Free installation<br> On sensors, devices and Security.
              </p>
              <hr />
              <a href="/IoT/Default.aspx" class="btn btn-3d btn-primary">Learn More</a>
            </div>

          </div>

          <div class="col-md-3 col-sm-3">

            <div class="price-clean">
              <h4>
                Phone
              </h4>
              <h5> VoIP </h5>
              <hr />
              <p>Home phone for 911 emergency, for kids at home.<br> Forever free incoming calls.</p>
              <hr />
              <a href="/Phone/HomePhone.aspx" class="btn btn-3d btn-teal">Learn More</a>
            </div>

          </div>

        </div>

      </div>
    </section>
    <!-- /PRICING -->

    <!-- Teleric Vision-->
    <section>
      <div class="container">

        <div class="row">

          <div class="col-lg-4">

            <div class="heading-title heading-border-bottom">
              <h3>Teleric Vision</h3>
            </div>

            <div class="toggle toggle-transparent-body toggle-accordion">

              <div class="toggle active">
                <label>Who we are?</label>
                <div class="toggle-content">
                  <p class="tect justify">We are first, a technology company and have developed entire data transport
                    platform for
                    telecommunications which has enabled 400 Gb bandwidth capacity for home and business connection.
                  </p>
                </div>
              </div>

              <div class="toggle">
                <label>Our long-term vison</label>
                <div class="toggle-content">
                  <p class="tect justify">Standardize 10 Gb bandwidth capacity and delivery for every internet
                    connection for every home and
                    business in the country.</p>
                </div>
              </div>

              <div class="toggle">
                <label>Our long-term strategy</label>
                <div class="toggle-content">
                  <p class="tect justify">We have massively brought down fiberoptic deployment cost which makes it
                    possible to achieve 10 Gb
                    port speed.</p>
                </div>
              </div>

            </div>

          </div>

          <div class="col-lg-4">

            <div class="heading-title heading-border-bottom">
              <h3>Teleric Skills</h3>
            </div>

            <div class="progress progress-lg">
              <!-- progress bar -->
              <div class="progress-bar progress-bar-info progress-bar-striped active text-left" role="progressbar"
                aria-valuenow="100" aria-valuemin="0" aria-valuemax="100" style="width: 100%; min-width: 2em;">
                <span>BUSINESS MANAGEMENT SKILLS 100%</span>
              </div>
            </div><!-- /progress bar -->

            <div class="progress progress-lg">
              <!-- progress bar -->
              <div class="progress-bar progress-bar-warning progress-bar-striped active text-left" role="progressbar"
                aria-valuenow="100" aria-valuemin="0" aria-valuemax="100" style="width: 100%; min-width: 2em;">
                <span>HARDWARE ENGINEERING 100%</span>
              </div>
            </div><!-- /progress bar -->

            <div class="progress progress-lg">
              <!-- progress bar -->
              <div class="progress-bar progress-bar-success progress-bar-striped active text-left" role="progressbar"
                aria-valuenow="100" aria-valuemin="0" aria-valuemax="100" style="width: 100%; min-width: 2em;">
                <span>SOFTWARE ENGINEERING 100%</span>
              </div>
            </div>

            <div class="progress progress-lg">
              <!-- progress bar -->
              <div class="progress-bar progress-bar-danger progress-bar-striped active text-left" role="progressbar"
                aria-valuenow="100" aria-valuemin="0" aria-valuemax="100" style="width: 100%; min-width: 2em;">
                <span>FIBEROPTIC CABLE MANUFACTURING 100%</span>
              </div>
            </div><!-- /progress bar -->

            <div class="progress progress-lg">
              <!-- progress bar -->
              <div class="progress-bar progress-bar-success progress-bar-striped active text-left" role="progressbar"
                aria-valuenow="100" aria-valuemin="0" aria-valuemax="100" style="width: 100%; min-width: 2em;">
                <span>FIBEROPTIC DEPLOYMENT 100%</span>
              </div>
            </div><!-- /progress bar -->

            <div class="progress progress-lg">
              <!-- progress bar -->
              <div class="progress-bar progress-bar-success progress-bar-striped active text-left" role="progressbar"
                aria-valuenow="100" aria-valuemin="0" aria-valuemax="100" style="width: 100%; min-width: 2em;">
                <span>CUSTOMER SERVICE 100%</span>
              </div>
            </div><!-- /progress bar -->



          </div>

          <div class="col-lg-4">

            <div class="heading-title heading-border-bottom">
              <h3>Teleric Special</h3>
            </div>

            <p class="tect justify">Please register for internet connection on our website, for a guranteed 3 year
              low price.
              Teleric will provide free internet installation and free hardware. If you like our quality of service and
              speed we will take over your existing internet provider contract. This will eliminate your existing
              service liability.
            </p>

            <a id="btnjoinus" class="btn btn-default btn-block btn-lg">Join Us Now</a>

          </div>

        </div>

      </div>
    </section>
    <!-- /Teleric Vision -->



    <!--Join Us -->
    <section class="alternate" id="joinus">
      <div class="container">

        <div class="text-center">
          <h2 class="wow fadeInUp m-0" data-wow-delay="0.3s">PLEASE CLICK THE LINK BELOW TO REGISTER FOR TELERIC
            SERVICES</h2>

          <p class="lead font-lato fs-30 wow fadeInUp mb-60" data-wow-delay="0.5s">Enjoy next generation internet now
          </p>

          <div class="mt-30">
            <a href="FreeTrial.aspx" class="btn btn-3d btn-lg wow fadeInUp btn-teal trigger-iframe" data-wow-delay="0.7"><i
                class="glyphicon glyphicon-th-large"></i>FREE TRIAL</a>
            <span class="fs-17 hidden-xs-down wow fadeInUp" data-wow-delay="1s">&nbsp; OR &nbsp;</span>
            <a href="NewsLetter.aspx" class="btn btn-3d btn-lg wow fadeInUp btn-red trigger-iframe" data-wow-delay="0.59"><i
                class="glyphicon glyphicon-user"></i>REGISTER FOR A FREE NEWS LETTER</a>
          </div>
        </div>

      </div>
    </section>
    <!-- / -->


</div>
    <script>
    $("#btnjoinus").click(function () {
        $([document.documentElement, document.body]).animate({
            scrollTop: $("#joinus").offset().top - 100
        }, 2000);
    });
</script>
</asp:Content>



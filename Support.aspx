<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Support.aspx.cs" Inherits="Support" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
       <div class="content">
              
        <!-- banner ends -->
        <main class="main"/>
            <!-- what we do -->
            <section id="support">
                <div class="container">
                    <div class="row">
                        <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12 text-center">
                            <div class="about_what_we_do-text fadeInDown wow" data-wow-duration="1s">
                                   <%-- <img src="images/video.jpg" class="img-responsive"/>--%>
                                   <h1>HELP &amp; SUPPORT</h1>
                                <hr class="hr-bg bg3"/>
                                <p class="col-xs-12 col-sm-12 col-md-7 col-lg-6 no-padding float-none center-block">What Do You Need Support for Today</p>
                            </div>
                        </div>
                    </div>
                    <div class="what_we_do_points">
                        <div class="row">
                            <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12 fadeInLeft wow" data-wow-duration="1s">
                                <div class="row">
                                    <div class="col-xs-12 col-sm-6 col-md-4 col-lg-4">
                                        <div class="creative_design">
                                            <a href="#"><i class="icon dripicons-monitor"></i></a>
                                               <h1 class="services-heading"> INTERNET</h1>
                                                  <hr class="home2-hr"/>
                                                     <p>For connectivity issues, you can either use self-help faq or call us
                                                          at <a>630-382-8601.</a> 
                                                               <a href="supportInt1.aspx" class="read_more">Read More..</a> </p>
                                                                  </div>
                                                               </div>
                                                          <div class="col-xs-12 col-sm-6 col-md-4 col-lg-4">
                                                      <div class="creative_design">
                                                 <a href="#"><i class="icon dripicons-device-desktop"></i></a>
                                           <h1 class="services-heading">TV</h1>
                                     <hr class="home2-hr"/>
                               <p>To set up remote control, you can either use self-help faq or call us at
                         <a>630-382-8601.</a>  <a href="supportTv.aspx" class="read_more">Read More..</a> </p>
                    </div>
                         </div>
                              <div class="col-xs-12 col-sm-6 col-md-4 col-lg-4">
                                    <div class="creative_design">
                                          <a href="#"><i class="icon dripicons-phone"></i></a>
                                               <h1 class="services-heading">PHONE HOME</h1>
                                                  <hr class="home2-hr"/>
                                                  <p> You can either use self-help faq or call<br /> us at 630-382-8601. <a href="supportVoIP.aspx" class="read_more">Read More..</a> </p>
                                            </div>
                                      </div>
                               
                                    <div class="col-xs-12 col-sm-6 col-md-4 col-lg-4">
                                        <div class="creative_design">
                                            <a href="#"><i class="icon dripicons-alarm"></i></a>
                                            <h1 class="services-heading">TV PHONE </h1>
                                            <hr class="home2-hr"/>
                                            <p>Teleric offers free software based video conferencing solution and TV Phone. Hardware is plug and play. If you do not get video please call Teleric Support.<br />
											<a href="SupportTV.aspx" class="read_more">Read More..</a></p>
                                        </div>
                                    </div>

                                     <div class="col-xs-12 col-sm-6 col-md-4 col-lg-4">
                           <div class="creative_design">
                                            <a href="#"><i class="icon dripicons-gear"></i></a>
                                            <h1 class="services-heading">HOME &amp; AUTOMATION</h1>
                                            <hr class="home2-hr"/>
                                            <p>Teleric's technicians will install any home automation device and connect it to teleric home.. <br /><br /><br /> <a href="supportIoT.aspx" class="read_more">Read More...</a></p>
                                        </div>
                                 </div>

                              <div class="col-xs-12 col-sm-6 col-md-4 col-lg-4">
                                        <div class="creative_design">
                                            <a href="#"><i class="icon dripicons-thumbs-up"></i></a>
                                            <h1 class="services-heading">ACCESSIBILITY</h1>
                                            <hr class="home2-hr"/>
                                            <p>Teleric systems offers accessibility to individuals with disability.<br /><br /><br /><a href="Accessibility.aspx" class="read_more">Read More..</a> </p>
                                        </div>
                                    </div>

									<div class="col-xs-12 col-sm-6 col-md-4 col-lg-4">
                           <div class="creative_design">
                                            <a href="#"><i class="icon dripicons-graph-bar"></i></a>
                                            <h1 class="services-heading">Cellular Phone</h1>
                                            <hr class="home2-hr"/>
                                            <p>Please call 630-382-8601 to purchase and activate your SIM card or unlock your phone.<br /><br /><br /> <a href="#" class="read_more">..</a></p>
                                        </div>
                                 </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>
            <script type="text/javascript">
var $zoho=$zoho || {};$zoho.salesiq = $zoho.salesiq || 
{widgetcode:"d0bfbadb13744bab894e1d49ec0768b6f314c27008f88856fbf7c853d3ce90fb88e6a8dcb7e0245d96217b808f6766cf", values:{},ready:function(){}};
var d=document;s=d.createElement("script");s.type="text/javascript";s.id="zsiqscript";s.defer=true;
s.src="https://salesiq.zoho.com/widget";t=d.getElementsByTagName("script")[0];t.parentNode.insertBefore(s,t);d.write("<div id='zsiqwidget'></div>");
</script>
     </div>
</asp:Content>


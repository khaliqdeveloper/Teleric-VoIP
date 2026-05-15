<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="SupportInt1.aspx.cs" Inherits="SupportInt" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<div class="content">
        <!-- banner starts -->
        <section id="banner">
            <div class="layer">
                <div class="container">
                    <div class="row">
                        <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12  text-center">
                            <div class="blog-text">
                                <h1 class="banner_heading">Support </h1>
                                <h6 class="slider-sub-heading gettoknow" style="color: #808080">GET TO KNOW US</h6>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- banner ends -->
        <main class="main">
            <!-- what we do -->
            <!-- faq starts -->
            <section id="faq" class="faq">
                <div class="container">
                    <div class="row">
                        <div class="col-xs-12 col-sm-12">
                            <h1>Internet Support</h1>
                        </div>
                        <div class="col-xs-12 col-sm-12 col-md-6 col-lg-6 pull-right">
                            <img src="images/attachments/5.png" class="img-responsive"/>
                        </div>
                        <div class="col-xs-12 col-sm-12 col-md-6 col-lg-6  pull-left">

                            <div class="panel-group" id="accordion">
                                <div class="panel panel-default">
                                    <div class="panel-heading active">
                                        <h3 class="panel-title">
                                            <a class="accordion-toggle" data-toggle="collapse" data-parent="#accordion" href="#collapseOne">Getting Started/Activation<i class="icon dripicons-chevron-up pull-right"></i></a>
                                        </h3>
                                    </div>
                                    <div id="collapseOne" class="panel-collapse collapse in">
                                        <div class="panel-body">
                                            <p>Activation process: create a username, this will be an entry point into Teleric portal. This is where you can request support for any issues you have.</p>
                                        </div>
                                    </div>
                                </div>
                                <div class="panel panel-default">
                                    <div class="panel-heading">
                                        <h3 class="panel-title">
                                            <a class="accordion-toggle" data-toggle="collapse" data-parent="#accordion" href="#collapseTwo">Installation<i class="icon dripicons-chevron-down pull-right"></i></a>
                                        </h3>
                                    </div>
                                    <div id="collapseTwo" class="panel-collapse collapse">
                                        <div class="panel-body"> 
                                            <p>Teleric offers free on-site support to configure and connect your computer to the network! Log into your account using your smart phone to setup an appointment for service request. Another option is to call 630-382-8601 to schedule an appointment. If you need immediate help, Teleric can walk through step by step over the phone assistance to resolve issues that can be resolved over the phone.
                                                <br />Phone support is available from 6 a.m. to 11 p.m. local time.
</p>
                                        </div>
                                    </div>
                                </div>
                                <div class="panel panel-default">
                                    <div class="panel-heading">
                                        <h3 class="panel-title">
                                            <a class="accordion-toggle" data-toggle="collapse" data-parent="#accordion" href="#collapseThree">Reset My Password<i class="icon dripicons-chevron-down pull-right"></i></a>
                                        </h3>
                                    </div>
                                    <div id="collapseThree" class="panel-collapse collapse">
                                        <div class="panel-body">
                                            <p>Go to the Login page and select forgot password. Insert the email address used to setup your account and follow the guidelines provided.</p>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                     </div>
                    <br>
                    <div class="row">
                        <div class="col-xs-12 col-sm-12 ">
                            <h1>What Trending</h1>
                        </div>
                        <div class="col-xs-12 col-sm-12 col-md-6 col-lg-6">
                            <img src="images/attachments/5.png" class="img-responsive"/>
                        </div>
                        <div class="col-xs-12 col-sm-12 col-md-6 col-lg-6 ">

                          <div class="panel-group" id="accordion1">
                              <%--  <div class="panel panel-default">
                                    <div class="panel-heading active">
                                        <h3 class="panel-title">
                                            <a class="accordion-toggle" data-toggle="collapse" data-parent="#accordion1" href="#collapse_One">Pay My Bill?<i class="icon dripicons-chevron-up pull-right"></i></a>
                                        </h3>
                                    </div>
                                    <div id="collapse_One" class="panel-collapse collapse in">
                                        <div class="panel-body">
                                            <p>Phasellus pulvinar iaculis nunc at placerat. Sed porta sollicitudin eros, vel sagittis turpis consequat nec. Donec ac viverra ligula, in scelerisque leo. Proin massa quam, ornare in porta quis. Phasellus pulvinar iaculis nunc at placerat. Sed porta sollicitudin eros, vel sagittis turpis consequat nec.</p>
                                        </div>
                                    </div>
                                </div>
                            <div class="panel panel-default">
                                    <div class="panel-heading">
                                        <h3 class="panel-title">
                                            <a class="accordion-toggle" data-toggle="collapse" data-parent="#accordion1" href="#collapse_Two">Set up User Name<i class="icon dripicons-chevron-down pull-right"></i></a>
                                        </h3>
                                    </div>
                                    <div id="collapse_Two" class="panel-collapse collapse">
                                        <div class="panel-body">
                                            <p>Phasellus pulvinar iaculis nunc at placerat. Sed porta sollicitudin eros, vel sagittis turpis consequat nec. Donec ac viverra ligula, in scelerisque leo. Proin massa quam, ornare in porta quis. Phasellus pulvinar iaculis nunc at placerat. Sed porta sollicitudin eros, vel sagittis turpis consequat nec.</p>
                                        </div>
                                    </div>
                                </div>--%>
                                <div class="panel panel-default">
                                    <div class="panel-heading">
                                        <h3 class="panel-title">
                                            <a class="accordion-toggle" data-toggle="collapse" data-parent="#accordion1" href="#collapse_Three">Software & Firmware <i class="icon dripicons-chevron-down pull-right"></i></a>
                                        </h3>
                                    </div>
                                    <div id="collapse_Three" class="panel-collapse collapse">
                                        <div class="panel-body">
                                            <p>At Teleric we’re continuously striving to deliver the best service we possibly can.
                                                 Teleric switches goes through regular software and firmware upgrades and changes to help ensure that our users get the best possible experience from our services. Firmware is automatically updated. Follow this link to review release notice archive.</p>
                                        </div>
                                    </div>
                                </div>
                                <div class="panel panel-default">
                                    <div class="panel-heading">
                                        <h3 class="panel-title">
                                            <a class="accordion-toggle" data-toggle="collapse" data-parent="#accordion1" href="#collapse_fore">Check My Internet Speed<i class="icon dripicons-chevron-down pull-right"></i></a>
                                        </h3>
                                    </div>
                                    <div id="collapse_fore" class="panel-collapse collapse">
                                        <div class="panel-body">
                                            <p>Visit any third party internet speed test provider to test speed.</p>
                                            
                                        </div>
                                    </div>
                                </div>

                            </div>
                        </div>

                    </div>
                    <br/>
                    <div class="row need_speak">
                        <div class="col-xs-12 col-sm-12">
                            <h1>Contact Us</h1>
                        </div>
                        <div class="col-xs-12 col-sm-12 col-md-6 col-lg-6">
                            <div class="faq-text text-center">
                                <h1 class="faq-side-head">Need to speak with an Agent Call US at ?</h1>
                                <h6 class="faq-side-sub-head"></h6>
                                <div class="row">
                                    <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                                        <a href="#" class="btn btn-next">+630-382-8601</a>
                                    </div>

                                </div>
                            </div>
                        </div>

                        <div class="col-xs-12 col-sm-12 col-md-6 col-lg-6">
                            <div class="faq-text text-center">
                                <h1 class="faq-side-head">Chat with an Agent Email US at </h1>
                                <h6 class="faq-side-sub-head"></h6>
                                <div class="row">
                                    <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                                        <a href="#" class="btn btn-next">support@iteleric.com</a>
                                    </div>

                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>
            <!-- work process starts -->

        </main>
    <script type="text/javascript">
var $zoho=$zoho || {};$zoho.salesiq = $zoho.salesiq || 
{widgetcode:"d0bfbadb13744bab894e1d49ec0768b6f314c27008f88856fbf7c853d3ce90fb88e6a8dcb7e0245d96217b808f6766cf", values:{},ready:function(){}};
var d=document;s=d.createElement("script");s.type="text/javascript";s.id="zsiqscript";s.defer=true;
s.src="https://salesiq.zoho.com/widget";t=d.getElementsByTagName("script")[0];t.parentNode.insertBefore(s,t);d.write("<div id='zsiqwidget'></div>");
</script>
    </div>
</asp:Content>


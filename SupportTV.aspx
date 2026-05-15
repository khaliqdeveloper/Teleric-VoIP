<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="SupportTV.aspx.cs" Inherits="SupportTV" %>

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
                               <h1 class="banner_heading"></h1>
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
                            <h1>TV Support</h1>
                        </div>
                        <div class="col-xs-12 col-sm-12 col-md-6 col-lg-6 pull-right">
                            <img src="images/attachments/5.png" class="img-responsive"/>
                        </div>
                        <div class="col-xs-12 col-sm-12 col-md-6 col-lg-6  pull-left">

                            <div class="panel-group" id="accordion">
                                <div class="panel panel-default">
                                    <div class="panel-heading active">
                                        <h3 class="panel-title">
                                            <a class="accordion-toggle" data-toggle="collapse" data-parent="#accordion" href="#collapseOne">Reset Your Receiver<i class="icon dripicons-chevron-up pull-right"></i></a>
                                        </h3>
                                    </div>
                                    <div id="collapseOne" class="panel-collapse collapse in">
                                        <div class="panel-body">
                                            <p>Instructions will be available soon.</p>
                                        </div>
                                    </div>
                                </div>
                                <div class="panel panel-default">
                                    <div class="panel-heading">
                                        <h3 class="panel-title">
                                            <a class="accordion-toggle" data-toggle="collapse" data-parent="#accordion" href="#collapseTwo">Remote Setup<i class="icon dripicons-chevron-down pull-right"></i></a>
                                        </h3>
                                    </div>
                                    <div id="collapseTwo" class="panel-collapse collapse">
                                        <div class="panel-body">
                                             <p>Teleric offers free on-site support to configure and connect your TV and DVR to your Switch! We also offer TV, IPTV, and internet through our State of the Art Fiber just like your regular cable provider. Log-in into your account using your smartphone to setup an appointment for service inquiries. Or you can call our office number: 630-382-8601 to schedule an appointment. If you need immediate help, Teleric customer service can walk you through step by step instructions over the phone.<br /> Customer Service support is available from 6 a.m.-11 p.m. CST</p>
                                        </div>
                                    </div>
                                </div>
                                <div class="panel panel-default">
                                    <div class="panel-heading">
                                        <h3 class="panel-title">
                                            <a class="accordion-toggle" data-toggle="collapse" data-parent="#accordion" href="#collapseThree">Reset Password<i class="icon dripicons-chevron-down pull-right"></i></a>
                                        </h3>
                                    </div>
                                    <div id="collapseThree" class="panel-collapse collapse">
                                        <div class="panel-body">
                                            <p>Login to page And select forgot password. Insert email address and setup an account. Follow the instructions on the page.</p>
                                        </div>
                                    </div>
                                </div>
                                <%--<div class="panel panel-default">
                                    <div class="panel-heading">
                                        <h3 class="panel-title">
                                            <a class="accordion-toggle" data-toggle="collapse" data-parent="#accordion" href="#collapsefore"> Up Remote Control<i class="icon dripicons-chevron-down pull-right"></i></a>
                                        </h3>
                                    </div>
                                    <div id="collapsefore" class="panel-collapse collapse">
                                        <div class="panel-body">
                                            <p>Phasellus pulvinar iaculis nunc at placerat. Sed porta sollicitudin eros, vel sagittis turpis consequat nec. Donec ac viverra ligula, in scelerisque leo. Proin massa quam, ornare in porta quis. Phasellus pulvinar iaculis nunc at placerat. Sed porta sollicitudin eros, vel sagittis turpis consequat nec.</p>
                                        </div>
                                    </div>
                                </div>--%>

                            </div>
                        </div>

                    </div>

                    <br>
                    <div class="row">
                        <div class="col-xs-12 col-sm-12 ">
                            <h1>Support Differently</h1>
                        </div>
                        <div class="col-xs-12 col-sm-12 col-md-6 col-lg-6">
                            <img src="images/attachments/5.png" class="img-responsive"/>
                        </div>
                        <div class="col-xs-12 col-sm-12 col-md-6 col-lg-6 ">

                            <div class="panel-group" id="accordion1">
                                <div class="panel panel-default">
                                    <div class="panel-heading active">
                                        <h3 class="panel-title">
                                            <a class="accordion-toggle" data-toggle="collapse" data-parent="#accordion1" href="#collapse_One">On Demand & Pay-Per-View<i class="icon dripicons-chevron-up pull-right"></i></a>
                                        </h3>
                                    </div>
                                    <div id="collapse_One" class="panel-collapse collapse in">
                                        <div class="panel-body">
                                            <p>Teleric On-Demand feature have up to date TV shows and movies! You can use the remote to search any type of genre you want or movie on your TV!! Pre-Order your favorite movies and TV shows before they are available anywhere.
                                            </p>
                                        </div>
                                    </div>
                                </div>
                                <%--<div class="panel panel-default">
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
                                            <p> Teleric continuously strives to deliver the best service possible. Our company switches your regular firmware and software to our fiber network. This helps confirm we give the best possible experience. </p>
                                        </div>
                                    </div>
                                </div>
                                <%--<div class="panel panel-default">
                                    <div class="panel-heading">
                                        <h3 class="panel-title">
                                            <a class="accordion-toggle" data-toggle="collapse" data-parent="#accordion1" href="#collapse_fore">Check my internet Speed<i class="icon dripicons-chevron-down pull-right"></i></a>
                                        </h3>
                                    </div>
                                    <div id="collapse_fore" class="panel-collapse collapse">
                                        <div class="panel-body">
                                            <p>Please visit the third party link to test the speed.</p>
                                            <hyperlink=" http://www.speedtest.net/ "></hyperlink>
                                        </div>
                                    </div>
                                </div>--%>

                            </div>
                        </div>

                    </div>
                    <br>
                    <div class="row need_speak">
                        <div class="col-xs-12 col-sm-12">
                            <h1>Contact Us</h1>
                        </div>
                        <div class="col-xs-12 col-sm-12 col-md-6 col-lg-6">
                            <div class="faq-text text-center">
                                <h1 class="faq-side-head">Need To Speak?</h1>
                                <h6 class="faq-side-sub-head">CALL US</h6>
                                <div class="row">
                                    <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                                        <a href="#" class="btn btn-next">+630-382-8601</a>
                                    </div>

                                </div>
                            </div>
                        </div>

                        <div class="col-xs-12 col-sm-12 col-md-6 col-lg-6">
                            <div class="faq-text text-center">
                                <h1 class="faq-side-head">Chat with Agent</h1>
                                <h6 class="faq-side-sub-head">EMAIL US</h6>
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
    </div>
</asp:Content>



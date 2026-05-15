<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Pricing.aspx.cs" Inherits="Pricing" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
      <div class="content">
        <!-- banner starts -->
        <section id="banner" class="banner">
            <div class="layer">
                <div class="container">
                    <div class="row">
                        <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12  text-center">
                            <div class="blog-text">
                                <h1 class="banner_heading">Pricing</h1>

                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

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
                                <p></p>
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
												<td>$35/-</td>
												<td>250Mbps</td>
												<td>Unlimited</td>
												<td>Unlimited</td>
											</tr>
											<tr>
												<td>2</td>
												<td>Normal Plan</td>
												<td> $50/-</td>
												<td>500Mbps</td>
												<td>Unlimited</td>
												<td>Unlimited</td>
											</tr>
											<tr>
												<td>3</td>
												<td>Basic Plan</td>
												<td>$75 /-</td>
												<td>750Mbps</td>
												<td>Unlimited</td>
												<td>Unlimited</td>
											</tr>
											<tr>
												<td>4</td>
												<td>Basic Plan</td>
												<td>$99 /-</td>
												<td>1000Mbps</td>
												<td>Unlimited</td>
												<td>Unlimited</td>
											</tr>
											<tr>
												<td>5</td>
												<td>Golden Plan</td>
												<td>$300/-</td>
												<td>2000Mbps</td>
												<td>Unlimited</td>
												<td>Unlimited</td>
											</tr>
                                            <tr>
												<td>5</td>
												<td>Daimond Plan</td>
												<td>$1,000/-</td>
												<td>10,000Mbps</td>
												<td>Unlimited</td>
												<td>Unlimited</td>
											</tr>
										</tbody>
									</table>
								</div>
							</div>
							<div class="tab-pane fade" id="tv">
								<div class="table-responsive">
									<table class="table table-striped">
										 <thead class="thead-inverse">
											<tr>
												<td>Sno</td>
												<td>Plan</td>
												<td>Price</td>
												<td>Channels</td>
												
											</tr>
										</thead>
										<tbody>
											<tr>
												<td>1</td>
												<td>Basic Plan</td>
												<td>$75/-</td>
												<td>All Channels including prime and sports.</td>
											
											</tr>
                                            	<tr>
												<td>2</td>
												<td>Basic Plan</td>
												<td>$50/-</td>
												<td>Prime channels (Includes available free and local channels).</td>
											
											</tr>
                                            <tr>
												<td>3</td>
												<td>Basic Plan</td>
												<td>$50/-</td>
												<td> for Sports channels (Includes available free and local channels).</td>
											
											</tr>
                                                <tr>
												<td>4</td>
												<td>Basic Plan</td>
												<td>$30/-</td>
												<td>  for all free to air and regular local channels. </td>
											
											</tr>

                                            </tbody>
									</table>
								</div>
							</div>
                            	<div class="tab-pane fade" id="phone">
								<div class="table-responsive">
									<table class="table table-striped">
										 <thead class="thead-inverse">
											<tr>
												<td>Sno</td>
												<td>Plan</td>
											
											</tr>
										</thead>
										<tbody>
											<tr>
												<td>1</td>
												<td>  VoIP $30 per line.</td>
											
											
											</tr>
                                            	<tr>
												<td>2</td>
												<td>VoIP $25 per fax line.</td>
											
											
											</tr>
                                            <tr>
												<td>3</td>
												<td>  Free Cloud PBX for 5 lines and up.</td>
											
											</tr>
										

                                            </tbody>
									</table>
								</div>
							</div>

                            <div class="tab-pane fade" id="tvphone">
								<div class="table-responsive">
									<table class="table table-striped">
										 <thead class="thead-inverse">
											<tr>
												<td>Sno</td>
												<td>Plan</td>
											
											</tr>
										</thead>
										<tbody>
											<tr>
												<td>1</td>
												<td>    TV Phone or Video Conferencing Solution Free for first to  500,000 connections.</td>
											
											
											</tr>
                                            
										

                                            </tbody>
									</table>
								</div>
							</div>

                                <div class="tab-pane fade" id="home_automation">
								<div class="table-responsive">
									<table class="table table-striped">
										 <thead class="thead-inverse">
											<tr>
												<td>Sno</td>
												<td>Plan</td>
											
											</tr>
										</thead>
										<tbody>
											<tr>
												<td>1</td>
												<td>Home Automation free for first year, $30 monthly charge.</td>
											
											
											</tr>
                                            
										

                                            </tbody>
									</table>
								</div>
							</div>
						</div>
						</div>
					</div>
                </div>
            </section>
            
            <!-- clients starts -->
            
        </main>





</div>
</asp:Content>

<%--1.              Internet $35 for 250 Mbps.
2.              Internet $50 for 500 Mbps.
3.              Internet $75 for 750 Mbps.
4.              Internet $99 for 1000 Mbps.
5.              Internet $300 for 2000 Mbps.
6.              Internet $10,000 for 10,000Mbps.
 
7.              TV $75 All Channels including prime and sports.
8.              TV $50 for Prime channels (Includes available free and local channels).
9.              TV $50 for Sports channels (Includes available free and local channels).
10.           TV $30 for all free to air and regular local channels.
 
11.           VoIP $30 per line.
12.           VoIP $25 per fax line.
13.           Free Cloud PBX for 5 lines and up.
 
14.           TV Phone or Video Conferencing Solution Free for first to  500,000 connections.
 
15.           Home Automation free for first year, $30 monthly charge.--%>
<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Products.aspx.cs" Inherits="Products" %>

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
                 <section id="about_what_we_do" class="about_what_we_do prdt">
                <div class="container">
                    <div class="row">
                        <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12 text-center">
                            <div class="about_what_we_do-text fadeInDown wow" data-wow-duration="1s">
                                <h6>OUR</h6>
                                <h1>Products</h1>
                                <hr class="hr-bg bg3">
                                <p class="col-xs-12 col-sm-12 col-md-7 col-lg-6 no-padding float-none center-block">Select any Package to Avail Offers...!</p>
                            </div>
                        </div>
                    </div>
                    
                    <div class="what_we_do_points">
                       
                        <div class="row">
                        	<div class="products_list">
                        		<ul>
                        			<li class="active">
                        			<a href="javascript:void(0)">
                        				<i class="icon dripicons-network-3"></i>
                        				<h1>Internet</h1>
                        			</a>
                        			</li>
                                    <li>
                                        <a href="javascript:void(0)">
                                            <i class="icon dripicons-device-desktop"></i>
                                            <h1>Tv</h1>
                                        </a>
                                    </li>
                        			<li>
                        			<a href="javascript:void(0)">
                        				<i class="icon dripicons-phone"></i>
                        				<h1>Phone</h1>
                        			</a>
                        			</li>
                        			<li>
                        			<a href="javascript:void(0)">
                        				<i class="icon dripicons-home"></i>
                        				<h1>Home Security</h1>
                        			</a>
                        			</li>
                        			<li>
                        			<a href="product-details.html">
                        				
                        				<h1>Shop Offers</h1>
                        			</a>
                        			</li>
                        		</ul>
                        	</div>
                        </div>
                    </div>
                </div>
            </section>
        <%--    <section id="creative_content" class="creative_content">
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
            </section>--%>
            
            <!-- clients starts -->
            
        </main>
    </div>
</asp:Content>


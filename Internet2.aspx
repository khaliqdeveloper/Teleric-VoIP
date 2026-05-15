<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage3.master" AutoEventWireup="true" CodeFile="Internet.aspx.cs" Inherits="Internet" %>
   <%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
     <main class="main">
            <!-- what we do -->

            <div class="check_avaliability2_in transition">
                       <%--<div id="checkavailable">--%>
                                <div class="col-sm-5 no_padding">
                                    <label>Street Address</label>
                                    <asp:TextBox ID="TextBox1" runat="server" class="form-control"></asp:TextBox>
                                         <cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender4" runat="server" WatermarkText="Street Address" TargetControlID="TextBox1"></cc1:TextBoxWatermarkExtender>
                              <%--    <input class="form-control" placeholder="Street Address" type="text">--%>
                                </div>
                                <div class="col-sm-3 no_padding">
                                    <label>Suite/Apartment</label>
                                      <asp:TextBox ID="TextBox2" runat="server" class="form-control"></asp:TextBox>
                                     <cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender5" runat="server" WatermarkText="Apt/Unit/Suite" TargetControlID="TextBox2"></cc1:TextBoxWatermarkExtender>
                                 <%--  <input class="form-control" placeholder="Apt/Unit/Suite" type="text">--%>
                                </div>
                                <div class="col-sm-2 no_padding">
                                 
                                    <label>Zip Code</label>
                                      <asp:TextBox ID="TextBox3" runat="server" class="form-control"></asp:TextBox>
                                      <cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender6" runat="server" WatermarkText="ZipCode" TargetControlID="TextBox3"></cc1:TextBoxWatermarkExtender>
                                <%--   <input class="form-control" placeholder="ZipCode" type="text">---%>
                                </div>
                                <div class="col-sm-2">
                                    <label>Avalibility</label>
                                    <asp:Button ID="Button2" runat="server" Text="Submit" class="form-control" />
                                <%--    <input class="form-control" value="Submit" type="submit">--%>
                                </div>
                         
                        </div>
            <!-- what we do -->
            
          <section id="creative_content" class="creative_content" style="background:#eef1f3">
                <div class="container">
                    <div class="row">
                        <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                            <div class="servive_creative_content-text ">
                                <h6>Offers</h6>
                                <h1>INTERNET</h1>
                                <hr class="hr-bg bg9">
                                <p>FREE INSTALLATION ON ALL ORDERS FOR A LIMITED TIME</p>
                            </div>
                        </div>
                    </div>
                   
         
                   <div class="row">
                   		<div class="product_offers">
                   			<div class="col-sm-11 ">
                   			<div class="product_head">
                   				<div class="col-sm-10">
                   					<div class="row">
                   						
                   							<ul class="clearfix">
                   								<li class="col-xs-3">INTERNET</li>
                   								<!--<li class="col-xs-3">TV</li>
                   								<li class="col-xs-3">VOICE</li>
                   								<li class="col-xs-3 br_last">HOME</li>-->
                   							</ul>
                   						</div>
                   					</div>
                   				</div>
                   				<div class="clearfix"></div>
                                       <asp:DataList ID="DataList1" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" CellPadding="2" 
        DataKeyField="PackageId" GridLines="Both" Height="300px" HorizontalAlign="Justify" RepeatColumns="1"  >
   
     <ItemTemplate>
                   				<div class="col-sm-12">
                   					<div class="row">
                   						<div class="product_body">
                   						<div class="col-sm-9">
                   							<div class="row">
                   							<div class="product_content">
                   								<div class="col-sm-12">
                   								<h2><%# Eval("PackageName ") %> </h2>
                   								<p>Upload & Download</p>
                   							</div>
                   							<!--<div class="col-sm-3">
                   								<h2>140+</h2>
                   								<p>Channels</p>
                   								<a href="#">View Channels</a>
                   							</div>
                   							<div class="col-sm-3">
                   								
                   								<p>Unlimited National calling</p>
                   								
                   							</div>
                   							<div class="col-sm-3 br_last">
                   								
                   								<p>XF TRIPLE Home Secure</p>
                   								
                   							</div>-->
                   							</div>
                   							<div class="clearfix"></div>
                   							<div class="product_info">
                   								<div class="col-xs-12">
                   									<h2>INTERNET STARTER WITH NO OPTIONS:</h2>
                   								<ul class="clearfix">
                                                       <li>Good for all the devices simultaneously</li>
                   									<li>Upgrade to Blast!® speeds included for 12 months</li>
                   									<li>Talk as much as you want to nearly half the world</li>
                   									
                   								</ul>
                   								</div>
                   							</div>
                   							</div>
                   						</div>
                   						<div class="col-sm-3">
                   							<div class="product_rght">
                   								<div class="price_mth text-center">
                   									<h2><i class="fa fa-usd" aria-hidden="true"></i> <%# Eval(" InternetPrice", "{0:,00}") %><sup>.00/mo</sup></h2>
                   								</div>
                   								<div class="ch_avail_btn text-center">
                   									<a href="javascript:void(0)" class="check_avaliability2">Check Availability</a>
                   								</div>
                   							</div>
                   						</div>
                   					</div>
                   						<!--completed -->
                   						<%--<div class="product_body">
                   						<div class="col-sm-9">
                   							<div class="row">
                   							<div class="product_content">
                   								<div class="col-sm-3">
                   								<h2>Up to 200 Mbps </h2>
                   								<p>Download Speeds</p>
                   							</div>
                   							<div class="col-sm-3">
                   								<h2>140+</h2>
                   								<p>Channels</p>
                   								<a href="#">View Channels</a>
                   							</div>
                   							<div class="col-sm-3">
                   								
                   								<p>Unlimited National calling</p>
                   								
                   							</div>
                   							<div class="col-sm-3 br_last">
                   								
                   								<p>XF TRIPLE Home Secure</p>
                   								
                   							</div>
                   							</div>
                   							<div class="clearfix"></div>
                   							<div class="product_info">
                   								<div class="col-xs-12">
                   									<h2>STARTER XF TRIPLE PLAY + SPEED INCREASE TO BLAST!® INTERNET INCLUDES:</h2>
                   								<ul class="clearfix">
                   									<li>Upgrade to Blast!® speeds included for 12 months</li>
                   									<li>Good for 8+ devices at the same time</li>
                   									<li>Talk as much as you want to nearly half the world</li>
                   									
                   								</ul>
                   								</div>
                   							</div>
                   							</div>
                   						</div>
                   						<div class="col-sm-3">
                   							<div class="product_rght">
                   								<div class="price_mth text-center">
                   									<h2><i class="fa fa-usd" aria-hidden="true"></i> 80 <sup>.99/mo</sup></h2>
                   								</div>
                   								<div class="ch_avail_btn text-center">
                   									<a href="#">Check Availability</a>
                   								</div>
                   							</div>
                   						</div>
                   					</div>--%>
                   					</div>
                   				</div>
           </ItemTemplate> </asp:DataList>
                   			</div>
                   		</div>
                   </div>
                   <br>
					<style>
 #internet p{margin: 0px 0 6px; font-size: 16px; position: relative; padding-left: 10px;}
#internet p i{font-size: 13px; position: static; left: 3px;top: 3px; color: #ff5252;}
#internet a{background: red; padding: 5px 10px; color: #fff; display: inline-block;}
					</style>
				
                </div>
            </section>
            
        </main>
</asp:Content>


<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Internetx.aspx.cs" Inherits="Internet" %>
   <%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
     <main class="main">
            <!-- what we do -->

       
            <!-- what we do -->
            
          <section id="creative_content" class="creative_content" style="background: #eef1f3">
            <div class="container">
                <div class="row">
                    <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                        <div class="servive_creative_content-text ">
                            <h6>Offers</h6>
                            <h1>NO NONSENCE INTERNET</h1>
                            <hr class="hr-bg bg9">
                            <p>FREE ISTALLATION ON ALL ORDERS FOR A LIMITED TIME</p>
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
                                DataKeyField="PackageId" GridLines="Both" Height="300px" HorizontalAlign="Justify" RepeatColumns="1">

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
                                                                <%-- <p><a href='planDetail1.aspx?Package_Id=<%# Eval("PackageId") %>' style="text-decoration: none"> View offer details</a></p>--%>

                                                                <p>
                                                                    <a href="javascript:window.open('planDetail1.aspx?Package_Id=<%# Eval("PackageId") %>', 'width=300,height=200,scrollbars=yes')">View offer details</a>
                                                                </p>
                                                                <%-- // javascript:window.open();--%>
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
                                                                <h2>INTERNET Package One</h2>
                                                                <ul class="clearfix">
                                                                    <li>Good for all the devices simultaneously</li>
                                                                    <li>Full speed upload & download</li>
                                                                    <li>Unlimited Data usage</li>

                                                                </ul>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-sm-3">
                                                    <div class="product_rght">
                                                        <div class="price_mth text-center">
                                                            <h2><i class="fa fa-usd" aria-hidden="true"></i><%# Eval("Price", "{0:,00}") %><sup>.00/mo</sup></h2>
                                                        </div>
                                                        <div class="ch_avail_btn text-center">
                                                            <a class="trigger-iframe" href='CheckAvailability.aspx?cartid=<%# Eval("PackageId") %>&type=I&url=internet.aspx'>Add to Cart</a>
                                                        </div>

                                                    </div>
                                                </div>
                                            </div>
                                            <!--completed -->

                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:DataList>
                        </div>
                    </div>
                </div>
                <!-- Modal -->
               
                <!--End Modal -->
                <br>
                <style>
                    #internet p {
                        margin: 0px 0 6px;
                        font-size: 16px;
                        position: relative;
                        padding-left: 10px;
                    }

                        #internet p i {
                            font-size: 13px;
                            position: static;
                            left: 3px;
                            top: 3px;
                            color: #ff5252;
                        }

                    #internet a {
                        background: red;
                        padding: 5px 10px;
                        color: #fff;
                        display: inline-block;
                    }
                </style>

            </div>
        </section>
            
        </main>
</asp:Content>


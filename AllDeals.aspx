<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="AllDeals.aspx.cs" Inherits="AllDeals" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        .checkbox {
            position: relative;
            display: block;
            margin-top: 10px;
            margin-bottom: 10px;
            margin-left: 20px;
            font-size: 16px;
            left: 0;
        }

            .checkbox input[type="checkbox"] {
                margin-left: 50px;
                border: 1px solid #ccc;
				height:16px;
            }

        .b {
            color: #0d3858;
            font-weight: bold;
        }

        .b1 {
            font-family: 'oswald_regularregular';
            font-size: 18px;
            color: #5a6b66;
        }

        .border {
            border-left: 1px solid #eee;
        }

        .bar {
            height: 100px;
        }

        .ul {
            margin-left: 0px;
            list-style-type: circle;
            padding: 0;
        }

            .ul li {
                float: left;
                padding: 2px;
                font-size: 12px;
                width: 50%;
                color: #808080;
            }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="content pt-5 pb-5 bg-card">
        <!-- banner starts -->
      <%--  <section id="banner" class="banner">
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
        </section>--%>
        
        <!-- banner ends -->
        <main class="main">
            <!-- what we do -->
            <section id="about_what_we_do" class="about_what_we_do prdt">
                <div class="container">
                    <div class="row">
                        <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12 text-center">
                            <div class="about_what_we_do-text fadeInDown wow" data-wow-duration="1s">
                               <h1>Our Offers</h1>
                                <hr class="hr-bg bg3">                                
                            </div>
                        </div>
                    </div>
                </div>
            </section>
            <section class="container">
                <div class="row">
                    <div class="col-md-3">
                        <div class="box-white">
                            <h4>Our Combo Package</h4>
                            <asp:CheckBoxList ID="chkServices" runat="server" CssClass="checkbox" CellPadding="0" Height="100px" AutoPostBack="True" OnSelectedIndexChanged="chkServices_SelectedIndexChanged">
                                <asp:ListItem Value="Internet" Selected>Internet</asp:ListItem>
                                <asp:ListItem Value="TV" Selected>TV</asp:ListItem>
                                <asp:ListItem Value="Phone">Phone</asp:ListItem>
                                <asp:ListItem Value="HomeSecurity">Home Security</asp:ListItem>
                            </asp:CheckBoxList>
                        </div>
                    </div>
                    <div class="col-md-9">
                        <div id="dv">
                            <div class="row">
                                    <asp:ListView ID="ListView1" runat="server" DataKeyNames="id" >
                                        <EmptyDataTemplate>
                                            <div class="alert alert-danger">
                                                <b>No such package available now.</b>
                                            </div>
                                        </EmptyDataTemplate>
                                        <ItemTemplate>
                                            <div class="col-md-12">
                                                <div class="off_list">
                                                    <div class="col-md-9">
                                                        <div>
                                                            <div class="col-md-3 bar"><span class="b1"><%# Eval("Internet") %></span></div>
                                                            <div class="col-md-3 bar border"><span class="b1"><%# Eval("TV") %></span><br />
                                                                Channel</div>
                                                            <div class="col-md-3 bar border"><%# Eval("Phone") %></div>
                                                            <div class="col-md-3 bar border"><%# Eval("HomeSecurity") %></div>
                                                            <div class="clearfix"></div>
                                                        </div>
                                                        <div id="dvfeature" class="off_feat">
                                                            <ul class="ul">
                                                                <li>Limited Time FREE Professional Installation</li>
                                                                <li>Speed good for up to 8 devices at the same time</li>
                                                                <li>24/7 Security & Professional Monitoring</li>
                                                                <li>Special discount on long term subscription</li>
                                                    <div class="clearfix"></div>
                                                            </ul>
                                                        </div>
                                                    </div>

                                                    <div class="col-md-3 border">
                                                        <div class="product_rght">
                                                            <div class="price_mth text-center">
                                                                <h2><i class="fa fa-usd" aria-hidden="true"></i><%# Eval("Price", "{0:,00}") %><sup>.00/mo</sup></h2>
                                                            </div>
                                                            <div class="ch_avail_btn text-center">
                                                                <a class="trigger-iframe" href='CheckAvailability.aspx?cartid=<%# Eval("Id") %>&type=O&url=alldeals.aspx'>Add to Cart</a>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="clearfix"></div>
                                                </div>
                                            </div>
                                        </ItemTemplate>
                                        <LayoutTemplate>
                                            <div class="col-md-12" id="itemPlaceholderContainer" runat="server">
                                                <div class="off_head">
                                                    <div class="col-md-9">
                                                        <div class="col-md-3 b">Internet</div>
                                                        <div class="col-md-3 b border">TV</div>
                                                        <div class="col-md-3 b border">Phone</div>
                                                        <div class="col-md-3 b border">Home Security</div>
                                                        <div class="clearfix"></div>
                                                    </div>
                                                    <div class="col-md-3">
                                                        &nbsp;
                                                    </div>
                                                    <div class="clearfix"></div>
                                                </div>
                                            </div>
                                            <div class="row" id="itemPlaceholder" runat="server">
                                            </div>
                                            <%--<div class="row">
                                                <div class="col-md-12 pull-right">
                                                    <asp:DataPager ID="DataPager1" runat="server">
                                                        <Fields>
                                                            <asp:NextPreviousPagerField ButtonType="Button" ShowFirstPageButton="True" ShowNextPageButton="False" ShowPreviousPageButton="False" />
                                                            <asp:NumericPagerField />
                                                            <asp:NextPreviousPagerField ButtonType="Button" ShowLastPageButton="True" ShowNextPageButton="False" ShowPreviousPageButton="False" />
                                                        </Fields>
                                                    </asp:DataPager>
                                                </div>
                                            </div>--%>
                                        </LayoutTemplate>
                                    </asp:ListView>
                                    <%--<asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:iteleric1ConnectionString2 %>" SelectCommand="SELECT [id], [Internet], [TV], [Phone], [HomeSecurity], [Price], [st] FROM [ComboOffer] ORDER BY [id]"></asp:SqlDataSource>--%>
                            </div>
                        </div>
                    </div>
                    <div class="clearfix"></div>
                </div>
            </section>
        </main>
    </div>


    <script>
        var selInternet, selTV, selPhone, selHome;
        selInternet = selTV = selPhone = selHome = "no";

        function setSelection(me, sel) {
            var cls = me.parentNode.className;
            if (cls == "active")
                me.parentNode.classList.remove("active");
            else
                me.parentNode.classList.add("active");
            if (sel == "I") selInternet = (cls === "active" ? "no" : "yes");
            if (sel == "T") selTV = (cls === "active" ? "no" : "yes");
            if (sel == "P") selPhone = (cls === "active" ? "no" : "yes");
            if (sel == "H") selHome = (cls === "active" ? "no" : "yes");
        }


    </script>
</asp:Content>


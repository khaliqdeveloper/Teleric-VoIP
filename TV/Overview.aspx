<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage2.master" AutoEventWireup="true" CodeFile="Overview.aspx.cs" Inherits="Overview" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div>
          <main class="main">
            <!-- what we do -->
            <!-- faq starts -->
            <section id="faq" class="faq">
                <div class="container">
                    <div class="row">
                        <div class="col-xs-6 col-sm-6">
                            <h1>Bill Pay</h1>
                            
                        </div>
                        <div class="col-xs-12 col-sm-12 col-md-6 col-lg-6 pull-right">
                        
                              <div class="product_rght">

                                        <div class="ch_avail_btn text-center">
                                             
                                            <a class="trigger-iframe" href="">Check Your Email</a><%--'CheckAvailability1.aspx?cartid=<%# Eval("PackageId") %>'--%><br /><br />
                                    
                                            <a class="trigger-iframe" href="">Manage Settings</a><%--'CheckAvailability1.aspx?cartid=<%# Eval("PackageId") %>'--%><br /><br />
                                              <a class="trigger-iframe" href="">Move or TransferService</a><%--'CheckAvailability1.aspx?cartid=<%# Eval("PackageId") %>'--%><br /><br />
                                    
                                            <a class="trigger-iframe" href="">Search Help & Support</a><%--'CheckAvailability1.aspx?cartid=<%# Eval("PackageId") %>'--%>
                                        </div>
                                    </div>  
                        </div>

                        <div class="col-xs-12 col-sm-12 col-md-6 col-lg-6  pull-left">
                            <table  ><tr><td class="text-center"  >Welcome to My Account,  <asp:Label ID="lblName" runat="server" Text="Label"></asp:Label></td></tr></table>
                             <div class="product_rght">

                                        <div class="ch_avail_btn text-center">
                                             
                                            <a class="trigger-iframe" href="">View Billing</a><%--'CheckAvailability1.aspx?cartid=<%# Eval("PackageId") %>'--%>
                                    
                                            <a class="trigger-iframe" href="">Make a Payment</a><%--'CheckAvailability1.aspx?cartid=<%# Eval("PackageId") %>'--%>
                                        </div>
                                    </div>  
                      
                        </div>

                    </div>

                    <br>
      
                            </div>
                      

                  
       </section>
            <!-- work process starts -->

        </main>
    </div>

    




</asp:Content>


<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage2.master" AutoEventWireup="true" CodeFile="Billing.aspx.cs" Inherits="Billing" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div><br /><br />
        <div class="row speed">
                            <div class="col-xs-12 col-sm-8 col-md-5 col-lg-7 col-md-offset-1" >
                                <h4>Summary</h4>
                                <div class="creative_design text-center">
                                     <table><tr><td align="left">Previous Balance</td><td></td></tr>
                                         <tr><td align="left">New Charges</td><td></td></tr>
                                         <tr><td align="left">Payments and Credits</td><td></td></tr>
                                         <tr><td align="left">Credit Balance</td><td></td></tr>
                                     </table><br />
                                 
                                  
                                    <div class="clearfix"></div>
                                   <div class="product_rght">

                                        <div class="ch_avail_btn text-center">
                                           
                                            <a class="trigger-iframe" href="">View Bill Details</a>
                                    
                                            <a class="trigger-iframe" href="">Make a Payment</a>
                                        </div>
                                    </div>  
                                    <br /><br />
                                    Eco Bill <a href="#">ON</a> | Auto Pay is <a href="#">ON</a>
                                </div>
                            </div>
                            <div class="col-xs-12 col-sm-4 col-md-3 col-lg-3 " >
                                  <h4>Common Solutions</h4>
                                <div class="creative_design text-center"><br />
                                    <div align="center">
                                 <table border="0.5" style=" width:350px; ">
                                     <tr><td><h4><a href="#">    <img alt="" src="icons/bill1.png" width="25px"  height="25px"/>&nbsp; &nbsp;Bill and Payment Settings</a></h4></td></tr>
                                     <tr><td> <h4> <a href="#"><img alt="" src="icons/billhistory.jpg" width="25px"  height="25px"/>&nbsp; &nbsp;View bill history</a></h4></td></tr>
                                     <tr><td><h4> <a href="#"><img alt="" src="icons/Schedule.png" width="25px"  height="25px"/>&nbsp; &nbsp;Schedule Payment</a></h4></td></tr>
                                     <tr><td>   <h4><a href="#"><img alt="" src="icons/ModifyPlan.png" width="25px"  height="25px"/>&nbsp; &nbsp;Modify Service Plan</a></h4></td></tr>
                                 </table> 
                           <br /></div>
                                </div>
                            </div>


                <div class="col-xs-12 col-sm-10 col-md-9 col-lg-10 col-md-offset-1" >
                                 <h4>Up Coming and Pending Payments </h4>
                   
                                <div class="creative_design text-left">
                                
                              
                           <br />     <br />
                                  
                                 
                                   
                                    
                                </div>
                            </div>
              <div class="col-xs-12 col-sm-10 col-md-9 col-lg-10 col-md-offset-1" >
                                 <h4>Recent Payments and Credits </h4>
                   
                                <div class="creative_design text-left">
                                <p>Payments towards your current bill will appear here as you make them along with any credits applied.</p>
                              
                     
                                 
                                   
                                    
                                </div>
                            </div>

              <div class="col-xs-12 col-sm-10 col-md-9 col-lg-10 col-md-offset-1" >
                                 <h4>Recent Charges </h4>
                   
                                <div class="creative_design text-left">
                                
                              
                           <br />     <br />
                                  
                                 
                                   
                                    
                                </div>
                            </div>
            </div></div>
</asp:Content>


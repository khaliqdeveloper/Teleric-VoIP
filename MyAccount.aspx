<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage2.master" AutoEventWireup="true" CodeFile="MyAccount.aspx.cs" Inherits="MyAccount" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
	<style type="text/css">
		.auto-style1 {
			color: #FF0000;
		}
	</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
 
    <div><br /><br />
        <div class="row speed">
                            <div class="col-xs-12 col-sm-8 col-md-5 col-lg-7 col-md-offset-1" >
                                <h4>Bill Pay - <span class="auto-style1">Your subscription does not exists. Please purchase services.</span></h4>
                                <div class="creative_design text-center">
                                      <img alt="" src="icons/bill.png" width="60px"  height="60px"/>
                                    <h2 >Welcome to My Account <asp:Label ID="lblName" runat="server" Text="Label"></asp:Label> !!!  </h2>
                                    <hr class="home2-hr" />
                                    <div class="clearfix"></div>
                                   <div class="product_rght">

                                        <div class="ch_avail_btn text-center">
                                           
                                            <a class="trigger-iframe" href="">View Billing</a>
                                    
                                            <a class="trigger-iframe" href="">Make a Payment</a>
                                        </div>
                                    </div>  
                                    
                                </div>
                            </div>
                            <div class="col-xs-12 col-sm-4 col-md-3 col-lg-3 " >
                                  <h4>Common Solutions</h4>
                                <div class="creative_design text-center"><br />
                                    <div align="center">
                                 <table border="0.5" style=" width:350px; ">
                                     <tr><td><h4><a href="#">    <img alt="" src="icons/emailicon.jpg" width="25px"  height="25px"/>&nbsp; &nbsp;Check Your Email</a></h4></td></tr>
                                     <tr><td> <h4> <a href="#"><img alt="" src="icons/Settings.jpg" width="25px"  height="25px"/>&nbsp; &nbsp;Manage Settings</a></h4></td></tr>
                                     <tr><td><h4> <a href="#"><img alt="" src="icons/Transfer.png" width="25px"  height="25px"/>&nbsp; &nbsp;Move or Transfer Service</a></h4></td></tr>
                                     <tr><td>   <h4><a href="#"><img alt="" src="icons/Search.jpg" width="25px"  height="25px"/>&nbsp; &nbsp;Search Help & Support</a></h4></td></tr>
                                 </table> 
                           <br /></div>
                                </div>
                            </div>

            <div class="col-xs-12 col-sm-10 col-md-9 col-lg-10 col-md-offset-1" >
                               
                                <div class="creative_design text-left">
                                
                               <p>Your Self-Install Kit is on its way</p>
                             <p>Your device should arrive soon <a href="#">Prepare for installation</a></p>
                                    
                                </div>
                            </div>
            <div>
                <div class="col-xs-12 col-sm-4 col-md-3 col-lg-3 col-md-offset-1" >
                                <h4>Services</h4>
                                <div class="creative_design text-center">
                                    <img alt="" src="icons/Internet_Line-07-128.png" />
                                    <p>Internet</p>
                              <a href="#">Manage Internet</a><br /><br />
                                  
                                   
                             
                                    
                                </div>
                            </div>
                            <div class="col-xs-12 col-sm-4 col-md-3 col-lg-3 " >
                                  <br /> <br />
                                <div class="creative_design text-center">
                                   <img alt="" src="icons/Services.png" />
                                 <p>Add Services</p>
                              <a href="#">Shop for Addational Servces</a><br /><br />
                                  
                                </div>
                            </div>
                   <div class="col-xs-12 col-sm-4 col-md-3 col-lg-3 " >
                                  <br /> <br />
                                <div class="creative_design text-center">
                                   <img alt="" src="icons/manageplan.png" width="128px"  height="128px"/>
                                 <p>Add Plans</p>
                              <a href="#">Manage your Plans</a><br /><br />
                                  
                                </div>
                            </div>
            </div>
          
                <div class="col-xs-12 col-sm-10 col-md-9 col-lg-10 col-md-offset-1" >
                                 <h4>Recent Activity</h4>
                      <p>View your recent account events.<a href="#">see allactivity</a></p>
                                <div class="creative_design text-left">
                                
                              
                           <br />     <br />
                                  
                                 
                                   
                                    
                                </div>
                            </div>
            <%--<div>
                <div class="col-xs-12 col-sm-3 col-md-2 col-lg-2 col-md-offset-1" >
                                <h4>Need to Change Something</h4>
                                <div class="creative_design text-center">
                                    <img alt="" src="icons/manageplan.png" width="60px"  height="60px" /><br />
                                   
                              <a href="#">Manage Plan</a><br /><br />
                                  
                                   
                             
                                    
                                </div>
                            </div>
                            <div class="col-xs-12 col-sm-3 col-md-2 col-lg-2" >
                                  <br /> <br />
                                <div class="creative_design text-center">
                                   <img alt="" src="icons/Alert.png"width="60px"  height="60px"  /><br />
                                
                              <a href="#">Alerts & Add Preferences</a><br /><br />
                                  
                                </div>
                            </div>
              <div class="col-xs-12 col-sm-3 col-md-2 col-lg-2" >
                                  <br /> <br />
                                <div class="creative_design text-center">
                                   <img alt="" src="icons/Swap.jpg" width="60px"  height="60px" /><br />
                                
                              <a href="#">Swap or  Add Equipment</a><br /><br />
                                  
                                </div>
                            </div>
            </div>--%>

                        </div>

        




    </div>
</asp:Content>


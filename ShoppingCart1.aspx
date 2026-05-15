<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ShoppingCart1.aspx.cs" Inherits="ShoppingCart1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>.:: teleric ::.</title>
    <link rel="stylesheet" href="css/animate.css" />
    <link rel="stylesheet" href="css/formValidation.min.css" />
    <link rel="stylesheet" href="css/font-awesome.min.css" />
    <link rel="stylesheet" href="css/webfont.css" />
    <link rel="stylesheet" href="css/owl.carousel.min.css" />
    <link rel="stylesheet" href="css/owl.theme.min.css" />
    <link rel="stylesheet" href="css/fonts.css" />
    <link rel="stylesheet" href="css/style.css" />
    <link rel="stylesheet" href="css/bootstrap.min.css" />
</head>
<body>
    <form id="form1" runat="server">
       <div style="padding:20px;">
               <div class="row">
                   <div class="col-sm-12">
                      
                       <div style="border: solid 1px #ccc; padding: 20px; margin: 10px 10px 20px 10px;">
                           <h4>Address</h4>
                           <div>
                               <div class="col-sm-4"><b>Street: </b><%Response.Write(Session["Street"]);%></div>
                               <div class="col-sm-4"><b>Unit: </b><%Response.Write(Session["Unit"]);%> </div>
                               <div class="col-sm-4"><b>Zipcode: </b><%Response.Write(Session["zipcode"]);%></div>                              
                           </div>
                       </div>
                   </div>
               </div>
               <div class="row">
                   <div class="col-sm-6">
                      <div style="border: 1px solid #ccc; padding: 10px; margin: 10px;">
                          <h4>Order Details / Plan Details</h4>
                          <asp:Label ID="Label1" runat="server" Text="Label"></asp:Label>
                          <asp:Label ID="Label2" runat="server" Text="Label"></asp:Label>
                          <asp:Label ID="Label3" runat="server" Text="Label"></asp:Label>
                          <asp:Label ID="Label7" runat="server" Text="Label" Visible="false"></asp:Label>
                      </div>
                   </div>
                   <div class="col-sm-6">
                       <div style="border: 1px solid #ccc; padding:10px; margin: 10px;">
                           <b>Price:</b>
                           <asp:Label ID="Label5" runat="server" Text="Monthly Plan $"></asp:Label>
                           <asp:Label ID="Label4" runat="server" Text="Label"></asp:Label>
                       </div>
                   </div>
                   <div class="clearfix"></div>
               </div>
               <div class="row">
                   <div class="col-md-6 pull-left">
                     <%--  <button onclick="Javascript:parent.history.back();" class="btn btn-primary" >Add More Package</button>--%>
                   </div>
                   <div class="col-md-6 pull-right">
                       <button onclick="Go();" class="btn btn-primary" >Checkout & Proceed</button>
                   </div>
               </div>
           </div>
    </form>
<script>    
    function Go() {
        window.parent.location.href = "Modem.aspx";
    }
</script>
</body>
</html>

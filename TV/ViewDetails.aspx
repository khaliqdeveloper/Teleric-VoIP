<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ViewDetails.aspx.cs" Inherits="TV_ViewDetails" %>
  <%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
 <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <title>.:: teleric ::.</title>

    <link rel="stylesheet" href="css/animate.css" />
    <link rel="stylesheet" href="css/bootstrap.min.css" />
    <link rel="stylesheet" href="css/formValidation.min.css" />
    <link rel="stylesheet" href="css/font-awesome.min.css" />
    <link rel="stylesheet" href="css/webfont.css" />
    <link rel="stylesheet" href="css/owl.carousel.min.css" />
    <link rel="stylesheet" href="css/owl.theme.min.css" />
    <link rel="stylesheet" href="css/fonts.css" />
    <link rel="stylesheet" href="css/style.css" />
</head><body>
    <form id="form1" runat="server">
      
     <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <div style="height: 303px; width:500px; margin-left: 200px;">
    <h1 >Channel Details</h1>
   
    <asp:Label ID="Label1" runat="server" Text="Label" Visible="false"></asp:Label>
    <asp:DataList ID="DataList1" runat="server">
        
   
     <ItemTemplate>
         <div class="col-xs-12 col-md-3">
     <asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ChannelImage") %>'  />
      </div>
      <div class="col-xs-12 col-md-9">
      <p><%# Eval("ChannelDescription") %> </p>
         
  <%--   <a href="#"> <%# Eval("ChannelHttpsLink") %></a>--%>

          <asp:HyperLink ID="HyperLink1" runat="server"

                NavigateUrl='<%# Eval("ChannelHttpsLink") %>'

                Text='<%# Eval("ChannelHttpsLink") %>'></asp:HyperLink>
      </div>

         

        </ItemTemplate>
    </asp:DataList>
        <a href="TVPackages.aspx" >Close</a>
  </div>
    </form>

</body>
</html>

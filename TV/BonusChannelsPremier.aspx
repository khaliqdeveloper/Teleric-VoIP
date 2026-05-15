<%@ Page Language="C#" AutoEventWireup="true" CodeFile="BonusChannelsPremier.aspx.cs" Inherits="TV_BonusChannelsPremier" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
 <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <title>Teleric</title>

    <link rel="stylesheet" href="css/animate.css" />
    <link rel="stylesheet" href="css/bootstrap.min.css" />
    <link rel="stylesheet" href="css/formValidation.min.css" />
    <link rel="stylesheet" href="css/font-awesome.min.css" />
    <link rel="stylesheet" href="css/webfont.css" />
    <link rel="stylesheet" href="css/owl.carousel.min.css" />
    <link rel="stylesheet" href="css/owl.theme.min.css" />
    <link rel="stylesheet" href="css/fonts.css" />
    <link rel="stylesheet" href="css/style.css" />
     <link rel="stylesheet" href="css/modal.css" />
   
</head>
<body>
    <form id="form1" runat="server">
        
           <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    
     <div class="container">
           <div class="h30 clearfix"></div>
  <h2>Channel List</h2>
      <div class="tb_full_list">
      <h4>Bonus Channels</h4>
      <p>Included Channels</p>
    <%--  <ul class="ch_list">
      <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/espn2hd.png" /></a></li>
      <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/espndeportes.png" /></a></li>
      <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/foxdeportes.png" /></a></li>
      </ul>--%>
       
      <asp:DataList ID="DataList2" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" HorizontalAlign="Justify" RepeatColumns="5">
     
           <ItemTemplate> 
         <div>
             <table><tr><td>
                 <div style="padding-right: 20px;"><a href='ViewDetails.aspx?Channel_Id=<%# Eval("CID") %>&type=I&url=default3.aspx' class="thumbnail"><asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ChannelImage") %>'  /></a></div></td></tr></table>
             
         </div>
          
        </ItemTemplate>
        
      </asp:DataList>
      
      </div>
      
      
    
 </div>
    </form>
</body>
</html>


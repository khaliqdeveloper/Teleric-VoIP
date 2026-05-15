<%@ Page Language="C#" AutoEventWireup="true" CodeFile="CheckAvailability.aspx.cs" Inherits="CheckAvailability" %>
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
</head>
<body>
    <form id="form1" runat="server">
        <asp:HiddenField ID="packageid" runat="server" />
        <asp:HiddenField ID="Url" runat="server" />
           <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <div style="border:solid 1px #008b8b; margin:10px; width: 900px;">
         <div style="padding: 20px;">
                            <h2>Check availability of our service in your area</h2>
  
                       <%--<div id="checkavailable">--%>
                                <div class="col-sm-5 no_padding">
                                    <label>Suite/Apartment</label>
                                    <asp:TextBox ID="TextBox1" runat="server" class="form-control"></asp:TextBox>
                                         <cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender4" runat="server" WatermarkText="Street Address" TargetControlID="TextBox1"></cc1:TextBoxWatermarkExtender>
                              <%--    <input class="form-control" placeholder="Street Address" type="text">--%>
                                </div>
                                <div class="col-sm-3 no_padding">
                                    <label>Unit</label>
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
                                    <asp:Button ID="Button2" runat="server" Text="Submit" class="form-control" OnClick="Button2_Click1" />
                                <%--    <input class="form-control" value="Submit" type="submit">--%>
                                </div>
                         <div class="clearfix"></div>
                        </div>
        
    </div>
       

    </form>
</body>
</html>

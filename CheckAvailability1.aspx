<%@ Page Language="C#" AutoEventWireup="true" CodeFile="CheckAvailability1.aspx.cs" Inherits="CheckAvailability" %>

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
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
        <div style="border: solid 1px #008b8b; margin: 10px; width: 900px;">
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
                    <asp:Button ID="Button2" runat="server" Text="Submit" class="form-control" OnClick="Button2_Click" />
                    <%--    <input class="form-control" value="Submit" type="submit">--%>
                </div>
                <div class="clearfix"></div>
            </div>
            <asp:Label ID="Label1" runat="server" Text="Label" Visible="false"></asp:Label>
        </div>
        <div id="dvAvailableArea" runat="server" visible="false" style="border: solid 1px #008b8b; margin: 10px; width: 900px;">
            <table class="table table-responsive">
                <tr>
                    <td><h4>Service Available in your area</h4></td>
                    <td><asp:Button ID="btnAddtoCart" runat="server" Text="Add to Cart" CssClass="btn-default" OnClick="btnAddtoCart_Click" /></td>
                </tr>
            </table>
        </div>
        <div id="dvCartArea" runat="server" visible="false" style="border: solid 1px #008b8b; margin: 10px; width: 900px;">
            <div class="form-group">
                <table class="table table-responsive">
                    <tr>
                        <td>
                            <button id="btnContinue" onclick="GotoOfferPage();" class="btn btn-primary">Continue</button></td>
                        <td>
                            <div id="cartItem" runat="server" style="padding-top: 20px;"></div>
                        </td>
                        <td>
                            <asp:Button ID="btnCheckOut" runat="server" CssClass="btn btn-primary" Text="Checkout and Proceed" OnClick="btnCheckOut_Click" /></td>
                    </tr>
                </table>
            </div>
        </div>
    </form>
     <script src="js/jquery.min.js"></script>
    <script>
        function GotoOfferPage()
        {
            window.parent.location.href = "AllDeals.aspx";
        }
    </script>
</body>
</html>

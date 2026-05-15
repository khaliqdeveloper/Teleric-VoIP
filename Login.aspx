<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="Login" %>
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
       <%--  <div style="border: solid 1px #008b8b; margin: 10px; width: 500px;">
            <div style="padding: 20px;">--%>
       
                  <div class="modal-dialog">
                    <!-- Modal content-->
                    <div class="modal-content">
                        <div class="modal-header">
                  <div class="modal-header">
                            <button type="button" class="close" data-dismiss="modal">&times;</button>
                            <img src="images/logo/iteleric.png" class="img-responsive" alt="logo">
                        </div>
                                <h3>Login to Teleric</h3>

                                <div class="form-group">
                                    <asp:TextBox ID="TextBox4" runat="server" class="form-control"></asp:TextBox>
                                    <cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender1" runat="server" TargetControlID="TextBox4" WatermarkText="Username or Email"></cc1:TextBoxWatermarkExtender>
                                    <%-- <input type="text" placeholder="Username or Email" class="form-control">--%>
                                </div>
                                <div class="form-group">
                                    <asp:TextBox ID="TextBox5" runat="server" TextMode="Password" class="form-control"></asp:TextBox>
                                    <cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender2" runat="server" TargetControlID="TextBox5" WatermarkText="Password"></cc1:TextBoxWatermarkExtender>
                                    <%-- <input type="password" placeholder="password" class="form-control">--%>
                                </div>
                                <div class="form-group">
                                    <asp:Button ID="Button1" runat="server" Text="Login" class="form-control" OnClick="Button2_Click" />
                                    <%--<input type="submit" value="Login" class="form-control">--%>
                                </div>

                                <div class="form-group">
                                    <a href="#" class="go_password">Forgot Your Password?</a>
                                    <p>Don't have any account? <a href="Register.aspx">Sign Up</a> </p>
                                </div>

                            </div>


                            <div class="forgot_sec">
                                <h3>Forgot your Password</h3>
                                <%--     <form>--%>
                                <div class="form-group">
                                    <asp:TextBox ID="TextBox6" runat="server" class="form-control"></asp:TextBox>
                                    <cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender3" runat="server" TargetControlID="TextBox6" WatermarkText="Username or Email"></cc1:TextBoxWatermarkExtender>
                                </div>

                                <div class="form-group">
                                    <asp:Button ID="Button3" runat="server" Text="Login" class="form-control" OnClick="btnSubmit_Click" />
                                </div>
                                <div class="form-group">

                                    <p>Back to login? <a href="#" class="back_login">Sign Up</a> </p>
                                </div>
                                <%--  </form>--%>
                            </div></div>
                    </div><%--</div></div>--%>
    </form>
     <script src="js/jquery.min.js"></script>
    <script>
        function GotoOfferPage() {
            window.parent.location.href = "Alldeals.aspx";
        }
    </script>
</body>
</html>

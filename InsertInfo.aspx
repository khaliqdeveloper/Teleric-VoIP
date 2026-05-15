<%@ Page Language="C#" AutoEventWireup="true" CodeFile="InsertInfo.aspx.cs" Inherits="InsertInfo" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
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
        <asp:Label runat="server" ID="Label1" Visible="False"></asp:Label>
        <asp:Label runat="server" ID="Label2" Visible="False"></asp:Label>
        <asp:Label runat="server" ID="Label3" Visible="False"></asp:Label>
        <div style="padding: 50px;">
            <div class="alert alert-danger" id="dvMsg" runat="server" visible="False">
            </div>
            <table>
              
                <tr>
                    <td>
                        <asp:TextBox ID="txtEmail" ValidationGroup="A" runat="server" Width="300px" required></asp:TextBox><br/>
                        <asp:RequiredFieldValidator runat="server" ID="RFV1" ControlToValidate="txtEmail" ErrorMessage="Please enter a your email ID" Display="None" ForeColor="Red" SetFocusOnError="True" ValidationGroup="A"></asp:RequiredFieldValidator><br/>
                        <asp:RegularExpressionValidator runat="server" ValidationGroup="A" id="REV1" ControlToValidate="txtEmail" Visible="True" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" Display="None" ErrorMessage="Please enter a valid email id" ForeColor="Red" SetFocusOnError="True"></asp:RegularExpressionValidator>
                    <asp:ValidationSummary runat="server" id="VS1" ValidationGroup="A" ShowMessageBox="False" ShowSummary="True" ForeColor="red"/>
                        </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label5" runat="server" Text="Please enter your Email Address to get Information about fiber in this area"></asp:Label></td>
                </tr>
                <tr>
                    <td>
                        <asp:Button ID="Button1" class="btn btn-primary" ValidationGroup="A" runat="server" Text="Get Updates" OnClick="Button1_Click" /></td>
                </tr>
            </table><br/><br/>
            <div id="dvSuccess" runat="server" class="alert alert-success" Visible="False">

            </div>
        </div>
    </form>
</body>
</html>

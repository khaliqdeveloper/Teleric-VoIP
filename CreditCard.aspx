<%@ Page Language="C#" AutoEventWireup="true" CodeFile="CreditCard.aspx.cs" Inherits="CreditCard" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    <table><tr><td colspan="2">
                    <asp:Label ID="Label11" runat="server" Text="Credit Card Details" style="font-weight: 700"></asp:Label></td></tr>
        <tr><td>
                    <asp:Label ID="Label12" runat="server" Text="First Name"></asp:Label></td><td>  <asp:TextBox ID="TextBox17" runat="server"></asp:TextBox></td></tr>
        <tr><td>
                  <asp:Label ID="Label13" runat="server" Text="MIddle Name"></asp:Label></td><td>  <asp:TextBox ID="TextBox16" runat="server"></asp:TextBox></td></tr>
        <tr><td>
                        <asp:Label ID="Label15" runat="server" Text="Credit Card Number"></asp:Label></td><td>  <asp:TextBox ID="TextBox10" runat="server"></asp:TextBox></td><td>  &nbsp;</td></tr>
        <tr><td><asp:Label ID="Label16" runat="server" Text="Expiration Date"></asp:Label></td><td>  <asp:TextBox ID="TextBox11" runat="server"></asp:TextBox></td></tr>
        <tr><td><asp:Label ID="Label14" runat="server" Text="Last Name"></asp:Label></td><td>  <asp:TextBox ID="TextBox9" runat="server"></asp:TextBox></td></tr>
        <tr><td><asp:Label ID="Label17" runat="server" Text="Billing Address"></asp:Label></td><td>  <asp:TextBox ID="TextBox12" runat="server"></asp:TextBox></td></tr>
        <tr><td><asp:Label ID="Label18" runat="server" Text="City"></asp:Label></td><td>  <asp:TextBox ID="TextBox13" runat="server"></asp:TextBox></td></tr>
        <tr> <td><asp:Label ID="Label19" runat="server" Text="Sate"></asp:Label></td><td>  <asp:TextBox ID="TextBox14" runat="server"></asp:TextBox></td>  </tr>
        <tr><td><asp:Label ID="Label20" runat="server" Text="Zip"></asp:Label></td><td>  <asp:TextBox ID="TextBox15" runat="server"></asp:TextBox></td></tr>
        <tr><td></td><td>
                  <asp:Button ID="Button1" runat="server" Text="Place Order" ValidationGroup="c1" />
                  </td></tr>
          </table>
    </div>
    </form>
</body>
</html>

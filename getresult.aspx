<%@ Page Language="C#" AutoEventWireup="true" CodeFile="getresult.aspx.cs" Inherits="getresult" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:Label ID="lresult" runat="server" Text="" Visible="true"></asp:Label><br />
            <asp:TextBox TextMode="MultiLine" runat="server" ID="enquiry" Rows="10" Width="500px" ></asp:TextBox><br />
            <asp:CheckBox ID="chkreturn" runat="server" checked="true" Text="Return result"/><br />
            <asp:Button ID="result" Text="GetResult" OnClick="result_Click" runat="server" /><br />
            <asp:GridView ID="gdresult" runat="server"></asp:GridView>
        </div>
    </form>
</body>
</html>

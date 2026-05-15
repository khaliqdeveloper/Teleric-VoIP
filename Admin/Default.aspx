<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="Admin_Default" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
        <cc1:TabContainer ID="TabContainer1" runat="server" ActiveTabIndex="0" Height="347px" Width="945px">
            <cc1:TabPanel ID="TabPanel1" runat="server" HeaderText="Fiber Locations"></cc1:TabPanel>
             <cc1:TabPanel ID="TabPanel2" runat="server" HeaderText="Fiber Locations"></cc1:TabPanel>
        </cc1:TabContainer>
    </div>
    </form>
</body>
</html>

<%@ Page Language="C#" AutoEventWireup="true" CodeFile="planDetail1.aspx.cs" Inherits="planDetail1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 1025px;
        }
        .auto-style2 {
            width: 259px;
        }
    </style>
</head>
<body>
     <div style="height: 303px; width:800px; margin-left: 198px;">
    <h1 >Package Details</h1>
   
    <asp:Label ID="Label1" runat="server" Text="Label" Visible="false"></asp:Label>
    <asp:DataList ID="DataList1" runat="server">
        
   
     <ItemTemplate>
<table><tr><td></td></tr>
       
        <tr><td> <asp:Label ID="Label8" runat="server" Text="Package Name : "  Width="150px"></asp:Label></td><td> <asp:Label ID="Label2" runat="server" Text='<%# Eval("PackageName") %>' ></asp:Label></td></tr>
         <tr> <td> <asp:Label ID="Label9" runat="server" Text="Data Usage : " ></asp:Label></td><td><asp:Label ID="Label3" runat="server" Text='<%# Eval("Datausage") %>' ></asp:Label></td></tr>
     <tr><td> <asp:Label ID="Label10" runat="server" Text="Connections: " ></asp:Label></td> <td><asp:Label ID="Label5" runat="server" Text='<%# Eval("Connections") %>' ></asp:Label></td></tr>
     <tr><td> <asp:Label ID="Label11" runat="server" Text="Contract : " ></asp:Label></td><td> <asp:Label ID="Label6" runat="server" Text='<%# Eval("Contract") %>' ></asp:Label></td></tr>
    <tr><td> <asp:Label ID="Label4" runat="server" Text="Installation : " ></asp:Label></td><td> <asp:Label ID="Label7" runat="server" Text='<%# Eval("Installation") %>' ></asp:Label></td></tr>
      <tr><td> <asp:Label ID="Label12" runat="server" Text="Other Info : " ></asp:Label></td><td> <asp:Label ID="Label13" runat="server" Text='<%# Eval(" PackageInfo") %>' ></asp:Label></td></tr>
  
    </table>
        </ItemTemplate>
    </asp:DataList>
        <a href="javascript:window.close();">Close</a>
  </div>
    <%--<div>
    <table style="align-items:flex-start; background-color:rgb(255,255,255)" class="auto-style1">
        <tr>
            <td class="auto-style2">INTERNET</td>
            <td>250 Mbps Upload &amp; Download Speeds</td>
        </tr>
        <tr>
            <td class="auto-style2">Data Usage</td>
            <td>Unlimted data usage and uploads and down loads</td>
        </tr>
        <tr>
            <td class="auto-style2">Connections</td>
            <td>Good for all devices in use</td>
        </tr>
        <tr>
            <td class="auto-style2">Contract</td>
            <td>Teleric services are contract free</td>
        </tr>
        <tr>
            <td class="auto-style2">Installation</td>
            <td>Free professional insallation</td>
        </tr>

    </table>
        </div>--%>
    <form id="form1" runat="server">
    <div>
    
    </div>
    </form>
</body>
</html>

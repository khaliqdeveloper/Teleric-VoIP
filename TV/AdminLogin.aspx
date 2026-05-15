<%@ Page Title="" Language="C#" MasterPageFile="~/TV/MasterPage4.master" AutoEventWireup="true" CodeFile="AdminLogin.aspx.cs" Inherits="AdminLogin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .auto-style1 {
            height: 22px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <div>    
    <table style=" width:700px" align="center" >
        <tr><td colspan="3"> <h1> Admin Login</h1></td></tr>
        <tr><td colspan="3">
        <asp:Label ID="lblException" runat="server" Text="lblException" ForeColor="Red" Visible="false"></asp:Label> <asp:Label ID="lblError" runat="server" Visible="False" ForeColor="Red"></asp:Label></td></tr>
        <tr><td >
            <asp:Label ID="UserName" runat="server"  Text="User Name :"></asp:Label></td><td >
               <asp:TextBox ID="txtUserName" runat="server"  Width="170px" MaxLength="30"></asp:TextBox>
                         </td><td ><asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="User Name required" ControlToValidate="txtUserName"></asp:RequiredFieldValidator></td></tr>
        <tr><td class="auto-style1" >
           <asp:Label ID="Password" runat="server"  Text=" Password :"></asp:Label></td><td class="auto-style1" >
               <asp:TextBox ID="txtPassword" runat="server" Width="170px"
                             TextMode="Password" ></asp:TextBox></td><td class="auto-style1" ><asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Password required" ControlToValidate="txtPassword"></asp:RequiredFieldValidator></td></tr>
   
        <tr><td ></td><td><br /><asp:Button ID="btnLogin" runat="server" Text="Please Login" Width="94px" OnClick="btnLogin_Click"  ValidationGroup="c1"  />
                        &nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btnCancel" runat="server" Text="Cancel" OnClick="btnCancel_Click" Width="81px" />
           </td><td></td></tr>
        <tr><td  ></td><td></td><td></td></tr>
           
    </table>
    <br /><br /><br /><br />
 
    </div>
</asp:Content>


<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage4.master" AutoEventWireup="true" CodeFile="test.aspx.cs" Inherits="test" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
   
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <table>
        <tr><td colspan="2">
            <asp:Label ID="lblException" runat="server" Text="Label"></asp:Label></td></tr>
        <tr><td>          <asp:Label ID="Label2" runat="server" Text="Label"></asp:Label></td><td>
            <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox></td></tr>
        <tr><td><asp:Label ID="Label3" runat="server" Text="Label"></asp:Label></td><td>-<asp:DropDownList ID="DropDownList2" runat="server" AutoPostBack="true" Width="170px">
                <asp:ListItem Value="">-- Select --</asp:ListItem> 
                    <asp:ListItem Value="SPORTS">SPORTS</asp:ListItem>
                <asp:ListItem Value="LOCAL">LOCAL</asp:ListItem>
              <asp:ListItem Value="NEWS">NEWS</asp:ListItem>
              <asp:ListItem Value="MOVIES">MOVIES</asp:ListItem>
                <asp:ListItem Value="ENTERTAINMENT">ENTERTAINMENT</asp:ListItem>
              <asp:ListItem Value="KIDS & FAMILY">KIDS & FAMILY</asp:ListItem>
                    <asp:ListItem Value="PREMIUMS">PREMIUMS</asp:ListItem>
              <asp:ListItem Value="MUSIC">MUSIC</asp:ListItem>


                 </asp:DropDownList> </td></tr>
     <tr><td ><asp:Label ID="Label5" runat="server"  Text="HD :"></asp:Label>
           </td><td >
               <asp:CheckBox ID="CheckBox1" runat="server"  OnCheckedChanged="CheckBox1_CheckedChanged" />
            </td></tr>
         <tr><td colspan="2">
            <%-- <asp:Image ID="Image1" runat="server"  ImageUrl='<%# Bind("imageName") %>' Width="92px"  />--%>
             <asp:Image ID="CookieimageName" runat="server" />
         <asp:FileUpload ID="FileUpload1" runat="server" /></td></tr>
        <tr><td colspan="2">
            <asp:Button ID="Button1" runat="server" Text="Button" OnClick="Button1_Click" /></td></tr>

    </table>
</asp:Content>


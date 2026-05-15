<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.master" AutoEventWireup="true" CodeFile="EditTVPhone.aspx.cs" Inherits="Admin_EditTVPhone" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div>
         <table style=" width:700px" align="center" >
        <tr><td colspan="3" align="center"> <h1>TV Phone Master</h1></td></tr>

      
        <tr><td colspan="3">
        <asp:Label ID="lblException" runat="server" Text="lblException" ForeColor="Red" Visible="false"></asp:Label> <asp:Label ID="lblError" runat="server" Visible="False" ForeColor="Red"></asp:Label></td></tr>
       <tr><td >
            <asp:Label ID="Label2" runat="server"  Text="Product Name :"></asp:Label></td><td >
               <asp:TextBox ID="txtProductlName" runat="server"  Visible="false"  ></asp:TextBox>
          <asp:DropDownList ID="ddlProduct" runat="server" AutoPostBack="true"  Width="170px" OnSelectedIndexChanged="ddlProduct_SelectedIndexChanged">
                     <asp:ListItem Value="0">--- Select Product Name ---</asp:ListItem> </asp:DropDownList>
                     <asp:CompareValidator ID="val14" runat="server" ControlToValidate="ddlProduct" ErrorMessage=" Please Select ChannelName."
         Operator="NotEqual" ValueToCompare="--Select ChannelName--" ForeColor="Red" SetFocusOnError="true" ValidationGroup="c1" />
                <asp:TextBox ID="txtTVPhoneID" runat="server"  Visible="false"  ></asp:TextBox>  </td></tr>
     
         
        <tr><td ><asp:Label ID="Label6" runat="server"  Text="Product Name 1 :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtProductName1" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
          <tr><td ><asp:Label ID="Label7" runat="server"  Text="Offer Details :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtOfferDetails" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
        
            <tr><td></td><td> <asp:CheckBox ID="CheckBox1" runat="server"  AutoPostBack="true" OnCheckedChanged ="CheckBox1_CheckedChanged" Text="Corporate" /> &nbsp;&nbsp;&nbsp;<asp:CheckBox ID="CheckBox2" runat="server"  AutoPostBack="true" OnCheckedChanged ="CheckBox2_CheckedChanged" Text="User" /></td><td> &nbsp;</td></tr>
            <tr><td ><asp:Label ID="Label1" runat="server"  Text="Rate Corporate :" Visible="false"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtRateCorporate" runat="server"  Width="170px" MaxLength="150" Visible="false"></asp:TextBox></td><td ></td></tr>
            <tr><td ><asp:Label ID="Label4" runat="server"  Text="License Fee :" Visible="false"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtCrpLicense" runat="server"  Width="170px" MaxLength="150" Visible="false"></asp:TextBox></td><td ></td></tr>
             <tr><td ><asp:Label ID="Label8" runat="server"  Text="Rate User :" Visible="false"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtRateUser" runat="server"  Width="170px" MaxLength="150" Visible="false"></asp:TextBox></td><td ></td></tr>
            <tr><td ><asp:Label ID="Label9" runat="server"  Text="License Fee :" Visible="false"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtUserLicense" runat="server"  Width="170px" MaxLength="150" Visible="false"></asp:TextBox></td><td ></td></tr>
           <tr><td ><asp:Label ID="Label10" runat="server"  Text="Description1 :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtdesc1" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>

         <tr><td ><asp:Label ID="Label3" runat="server"  Text="Description2 :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtdesc2" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
 <tr><td ><asp:Label ID="Label5" runat="server"  Text="Description3 :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtdesc3" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
 <tr><td ><asp:Label ID="Label11" runat="server"  Text="Description4 :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtdesc4" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
 <tr><td ><asp:Label ID="Label12" runat="server"  Text="Description5 :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtdesc5" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>




         <tr><td >&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>
        <tr><td ></td><td>
                    <asp:Button ID="btnUpdate" runat="server" Text="Update" OnClick="btnUpdate_Click" Width="81px" />
            &nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btnDelete" runat="server" Text="Delete" OnClick="btnDelete_Click" Width="81px" />
           </td><td></td></tr>
        <tr><td  ></td><td></td><td></td></tr>
           
    </table>


    </div>


</asp:Content>


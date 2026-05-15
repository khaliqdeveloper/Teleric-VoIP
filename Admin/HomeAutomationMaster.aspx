<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.master" AutoEventWireup="true" CodeFile="HomeAutomationMaster.aspx.cs" Inherits="Admin_HomeAutomationMaster" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

      <table style=" width:700px" align="center" >
        <tr><td colspan="3" align="center"> <h1>TV Phone Master</h1></td></tr>

      
        <tr><td colspan="3">
        <asp:Label ID="lblException" runat="server" Text="lblException" ForeColor="Red" Visible="false"></asp:Label> <asp:Label ID="lblError" runat="server" Visible="False" ForeColor="Red"></asp:Label></td></tr>
        <tr><td >
            <asp:Label ID="Label2" runat="server"  Text="Product Name :"></asp:Label></td><td >
               
                 <asp:TextBox ID="txtProductName" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ><asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Product Name Required" ControlToValidate="txtProductName" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator></td></tr>
     
         
        <tr><td ><asp:Label ID="Label6" runat="server"  Text="Device 1 :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtDevice1" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
          <tr><td ><asp:Label ID="Label7" runat="server"  Text="Price :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtPrice1" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
           <tr><td ><asp:Label ID="Label1" runat="server"  Text="Device2 :" ></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtDevice2" runat="server"  Width="170px" MaxLength="150" ></asp:TextBox></td><td ></td></tr>
            <tr><td ><asp:Label ID="Label4" runat="server"  Text="Price :" ></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtPrice2" runat="server"  Width="170px" MaxLength="150" ></asp:TextBox></td><td ></td></tr>
             <tr><td ><asp:Label ID="Label8" runat="server"  Text="Device3 :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtDevice3" runat="server"  Width="170px" MaxLength="150" ></asp:TextBox></td><td ></td></tr>
            <tr><td ><asp:Label ID="Label9" runat="server"  Text="Price :" ></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtPrice3" runat="server"  Width="170px" MaxLength="150" ></asp:TextBox></td><td ></td></tr>
       
            <tr><td ><asp:Label ID="Label13" runat="server"  Text="Device4 :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtDevice4" runat="server"  Width="170px" MaxLength="150" ></asp:TextBox></td><td ></td></tr>
            <tr><td ><asp:Label ID="Label14" runat="server"  Text="Price :" ></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtPrice4" runat="server"  Width="170px" MaxLength="150" ></asp:TextBox></td><td ></td></tr>
            <tr><td ><asp:Label ID="Label15" runat="server"  Text="Device5 :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtDevice5" runat="server"  Width="170px" MaxLength="150" ></asp:TextBox></td><td ></td></tr>
            <tr><td ><asp:Label ID="Label16" runat="server"  Text="Price :" ></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtPrice5" runat="server"  Width="170px" MaxLength="150" ></asp:TextBox></td><td ></td></tr>
          
          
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
        <tr><td ></td><td><asp:Button ID="btnAddAdmin" runat="server" Text="Save" Width="94px" OnClick="btnAddAdmin_Click"  ValidationGroup="c1"   />
                        &nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btnEdit" runat="server" Text="Edit" OnClick="btnEdit_Click" Width="81px" />
            &nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btnDelete" runat="server" Text="Delete" OnClick="btnDelete_Click" Width="81px" />
           </td><td></td></tr>
        <tr><td  ></td><td></td><td></td></tr>
           
    </table>

    </div>
</asp:Content>


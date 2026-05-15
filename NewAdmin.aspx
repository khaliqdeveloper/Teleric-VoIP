<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage4.master" AutoEventWireup="true" CodeFile="NewAdmin.aspx.cs" Inherits="NewAdmin" %>
 <%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
     <div>    
    <table style=" width:700px" align="center" >
        <tr><td colspan="3"> <h1>Register Admin</h1></td></tr>

      
        <tr><td colspan="3">
        <asp:Label ID="lblException" runat="server" Text="lblException" ForeColor="Red" Visible="false"></asp:Label> <asp:Label ID="lblError" runat="server" Visible="False" ForeColor="Red"></asp:Label></td></tr>
        <tr><td >
            <asp:Label ID="UserName" runat="server"  Text="User Name :"></asp:Label></td><td >
               <asp:TextBox ID="txtUserName" runat="server"  Width="170px" MaxLength="30"></asp:TextBox>
                         </td><td ><asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="User Name required" ControlToValidate="txtUserName"></asp:RequiredFieldValidator></td></tr>
        <tr><td >
           <asp:Label ID="Password" runat="server"  Text=" Password :"></asp:Label></td><td >
               <asp:TextBox ID="txtPassword" runat="server" Width="170px" Rows="20" 
                             TextMode="Password" ></asp:TextBox></td><td ><asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Password required" ControlToValidate="txtPassword"></asp:RequiredFieldValidator></td></tr>
          <tr><td ><asp:Label ID="Label4" runat="server"  Text=" First Name :"></asp:Label></td>
              <td >  <asp:TextBox ID="txtFirstName" runat="server"  Width="170px" MaxLength="20"></asp:TextBox>  </td><td ></td></tr>

         <tr><td ><asp:Label ID="Label5" runat="server"  Text=" Last Name :"></asp:Label>
           </td><td ><asp:TextBox ID="txtLastName" runat="server"  Width="170px" MaxLength="20"  ></asp:TextBox>
            </td><td ></td></tr>
         
      

         <tr><td ><asp:Label ID="Label6" runat="server"  Text=" E-mail :"></asp:Label>
           </td><td ><asp:TextBox ID="txtEmail" runat="server"  Width="170px"  MaxLength="50"  ></asp:TextBox></td>
             <td > <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ErrorMessage="Email is not in correct format" ControlToValidate="txtEmail" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ></asp:RegularExpressionValidator></td></tr>

         <tr><td ><asp:Label ID="Label1" runat="server"  Text=" Phone No :"></asp:Label></td>
             <td ><asp:TextBox ID="txtphno" runat="server"  Width="170px" 
                             MaxLength="20" ></asp:TextBox></td>
             <td ><asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="Phone number required" ControlToValidate="txtphno" ></asp:RequiredFieldValidator>  </td></tr>

         <tr><td ><asp:Label ID="Label8" runat="server"  Text=" Mobile Number :"></asp:Label></td>
             <td ><asp:TextBox ID="txtMobile" runat="server"  Width="170px" 
                             MaxLength="20" ></asp:TextBox></td>
             <td ><asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Mobile number required" ControlToValidate="txtMobile" ></asp:RequiredFieldValidator>  </td></tr>


         <tr><td ><asp:Label ID="Label9" runat="server"  Text=" Address :"></asp:Label> </td>
             <td > <asp:TextBox ID="txtAddress" runat="server"  Width="320px" TextMode="multiline"     Height="77px" MaxLength="200" ></asp:TextBox>   </td>
             <td ></td></tr>
      
        <tr><td ></td><td><asp:Button ID="btnAddAdmin" runat="server" Text="Save" Width="94px" OnClick="btnAddAdmin_Click"  ValidationGroup="c1"  />
                        &nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btnCancel" runat="server" Text="Cancel" OnClick="btnCancel_Click" Width="81px" />
           </td><td></td></tr>
        <tr><td  ></td><td></td><td></td></tr>
           
    </table>
    <br /><br /><br /><br />
 
    </div>
</asp:Content>


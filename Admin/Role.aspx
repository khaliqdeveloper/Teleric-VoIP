<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.master" AutoEventWireup="true" CodeFile="Role.aspx.cs" Inherits="Admin_Role" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div>    
    <table style=" width:700px" align="center" >
        <tr><td colspan="3"> <h1> Admin Roles</h1></td></tr>

      
        <tr><td colspan="3">
        <asp:Label ID="lblException" runat="server" Text="lblException" ForeColor="Red" Visible="false"></asp:Label> <asp:Label ID="lblError" runat="server" Visible="False" ForeColor="Red"></asp:Label></td></tr>
        <tr><td >
            <asp:Label ID="role" runat="server"  Text="Role :"></asp:Label></td><td >
               <asp:TextBox ID="txtrole" runat="server"  Width="170px" MaxLength="30"></asp:TextBox>
                         </td><td ><asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Role required" ControlToValidate="txtrole"></asp:RequiredFieldValidator></td></tr>
        

        <tr><td >
            &nbsp;</td><td >
                &nbsp;</td><td >&nbsp;</td></tr>
        

      
      
        <tr><td ></td><td><asp:Button ID="btnAddAdmin" runat="server" Text="Save" Width="94px" OnClick="btnAddAdmin_Click"  ValidationGroup="c1"  />
                         &nbsp;&nbsp;&nbsp;
                  
                    <asp:Button ID="btnCancel" runat="server" Text="Cancel" OnClick="btnCancel_Click" Width="81px" />
           </td><td></td></tr>
        <tr><td  ></td><td></td><td></td></tr>
           
    </table>
    <br /><br /><br /><br />
 
    </div>
</asp:Content>


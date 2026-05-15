<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.master" AutoEventWireup="true" CodeFile="Privilege.aspx.cs" Inherits="Admin_Privilege" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div>    
    <table style=" width:700px" align="center" >
        <tr><td colspan="3"> <h1>Admin Privileges</h1></td></tr>

      
        <tr><td colspan="3">
        <asp:Label ID="lblException" runat="server" Text="lblException" ForeColor="Red" Visible="false"></asp:Label> <asp:Label ID="lblError" runat="server" Visible="False" ForeColor="Red"></asp:Label></td></tr>
        <tr><td >
            <asp:Label ID="role" runat="server"  Text="Role :"></asp:Label></td><td >
                <asp:DropDownList ID="ddlRole" runat="server" AutoPostBack="true"  Width="170px" OnSelectedIndexChanged="ddlRole_SelectedIndexChanged">
                     <asp:ListItem Value="0">--- Select Role ---</asp:ListItem> </asp:DropDownList>
                     <asp:CompareValidator ID="val14" runat="server" ControlToValidate="ddlRole" ErrorMessage=" Please Select Role."
         Operator="NotEqual" ValueToCompare="--Select Role--" ForeColor="Red" SetFocusOnError="true" ValidationGroup="c1" />
                <asp:TextBox ID="txtRoleId" runat="server"  Visible="false"  ></asp:TextBox></td></tr>
        
         <tr><td >
            <asp:Label ID="Label1" runat="server"  Text="Privilege :"></asp:Label></td><td >
               <asp:TextBox ID="txtPrivilege" runat="server"  Width="170px" MaxLength="30"></asp:TextBox>
                         </td><td ><asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Privilege required" ControlToValidate="txtPrivilege"></asp:RequiredFieldValidator></td></tr>
          <tr><td >
            &nbsp;</td><td >
                &nbsp;</td><td >&nbsp;</td></tr>
      
        <tr><td ></td><td><asp:Button ID="btnAddAdmin" runat="server" Text="Save" Width="94px" OnClick="btnAddAdmin_Click"  ValidationGroup="c1"  />
                         &nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btnUpdate" runat="server" Text="Update" OnClick="btnUpdatel_Click" Width="81px" />&nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btnCancel" runat="server" Text="Cancel" OnClick="btnCancel_Click" Width="81px" />
           </td><td></td></tr>
        <tr><td  ></td><td></td><td></td></tr>
           
    </table>
    <br /><br /><br /><br />
 
    </div>

</asp:Content>


<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.master" AutoEventWireup="true" CodeFile="EditInternet.aspx.cs" Inherits="Admin_EditInternet" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div>    
    <table style=" width:700px" align="center" >
        <tr><td colspan="3"> <h1>Edit Product Internet</h1></td></tr>

      
        <tr><td colspan="3">
        <asp:Label ID="lblException" runat="server" Text="lblException" ForeColor="Red" Visible="false"></asp:Label> <asp:Label ID="lblError" runat="server" Visible="False" ForeColor="Red"></asp:Label></td></tr>
       
        <tr><td >
           <asp:Label ID="Label3" runat="server"  Text="  Product Name  :"></asp:Label></td><td >
           <asp:DropDownList ID="ddlPackage" runat="server" AutoPostBack="true"  Width="170px" OnSelectedIndexChanged="ddlPackage_SelectedIndexChanged">
                     <asp:ListItem Value="0">--- Select Product Name ---</asp:ListItem> </asp:DropDownList>
                     <asp:CompareValidator ID="val14" runat="server" ControlToValidate="ddlPackage" ErrorMessage=" Please Select PackageName."
         Operator="NotEqual" ValueToCompare="--Select PackageName--" ForeColor="Red" SetFocusOnError="true" ValidationGroup="c1" />
                <asp:TextBox ID="txtPackageId" runat="server"  Visible="false"  ></asp:TextBox></td></tr>
         
        <tr><td ><asp:Label ID="Label7" runat="server"  Text="Speed"></asp:Label></td>
          <td > <asp:TextBox ID="txtSpeed" runat="server"  Width="170px" MaxLength="50"  ></asp:TextBox>
                         </td><td ></td></tr>
         <tr><td ><asp:Label ID="Label5" runat="server"  Text=" Price"></asp:Label>
           </td><td ><asp:TextBox ID="txtPrice" runat="server"  Width="170px" MaxLength="20"  ></asp:TextBox>
            </td><td ></td></tr>
         
        <tr><td ><asp:Label ID="Label1" runat="server"  Text=" Description 1"></asp:Label>
           </td><td ><asp:TextBox ID="txtDesc1" runat="server"  Width="170px"   ></asp:TextBox>
            </td><td ></td></tr>

         <tr><td >
            <asp:Label ID="role" runat="server"  Text="Description 2:"></asp:Label></td><td >
                <asp:TextBox ID="txtDesc2" runat="server"  Width="170px"  ></asp:TextBox>
             </td><td ></td></tr>
          <tr><td >
            <asp:Label ID="Label2" runat="server"  Text="Description 4:"></asp:Label></td><td >
                <asp:TextBox ID="txtDesc3" runat="server"  Width="170px"   ></asp:TextBox>
             </td><td ></td></tr>   <tr><td >
            <asp:Label ID="Label4" runat="server"  Text="Description 2:"></asp:Label></td><td >
                <asp:TextBox ID="txtDesc4" runat="server"  Width="170px"   ></asp:TextBox>
             </td><td ></td></tr>

         <tr><td >
             &nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>
        <tr><td ></td><td><%--<asp:Button ID="btnAddAdmin" runat="server" Text="Save" Width="94px" OnClick="btnAddAdmin_Click"  ValidationGroup="c1"  />--%>
                      &nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btnUpdate" runat="server" Text="Update" OnClick="btnUpdate_Click" Width="81px" />  &nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btnDelete" runat="server" Text="Delete" OnClick="btnDelete_Click" Width="81px" />
           </td><td></td></tr>
        <tr><td  ></td><td></td><td></td></tr>
           
    </table>
    <br /><br /><br /><br />
 
    </div>
</asp:Content>


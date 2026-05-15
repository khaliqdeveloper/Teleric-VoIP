<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage4.master" AutoEventWireup="true" CodeFile="AddPackageDetails.aspx.cs" Inherits="AddPackageDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
         <div>    
    <table style=" width:700px" align="center" >
        <tr><td colspan="3"> <h1>Add Package Detail</h1></td></tr>

      
        <tr><td colspan="3">
        <asp:Label ID="lblException" runat="server" Text="lblException" ForeColor="Red" Visible="false"></asp:Label> <asp:Label ID="lblError" runat="server" Visible="False" ForeColor="Red"></asp:Label></td></tr>
        <tr><td >
            <asp:Label ID="Label2" runat="server"  Text="Package Name :"></asp:Label></td><td >
               
                <asp:DropDownList ID="ddlPackage" runat="server" AutoPostBack="true"  Width="170px" OnSelectedIndexChanged="ddlPackage_SelectedIndexChanged">
                     <asp:ListItem Value="0">--- Select PackageName ---</asp:ListItem> </asp:DropDownList>
                     <asp:CompareValidator ID="val14" runat="server" ControlToValidate="ddlPackage" ErrorMessage=" Please Select PackageName."
         Operator="NotEqual" ValueToCompare="--Select PackageName--" ForeColor="Red" SetFocusOnError="true" ValidationGroup="c1" />
                <asp:TextBox ID="txtPackageId" runat="server"  Visible="false"  ></asp:TextBox></td></tr>
        <tr><td >
           <asp:Label ID="Label3" runat="server"  Text=" Data Usage :"></asp:Label></td><td >
           <asp:TextBox ID="txtDatausage" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
        

         <tr><td ><asp:Label ID="Label5" runat="server"  Text="Connections :"></asp:Label>
           </td><td ><asp:TextBox ID="txConnections" runat="server"  Width="170px" MaxLength="150"  ></asp:TextBox>
            </td><td ></td></tr>
         
      

         <tr><td ><asp:Label ID="Label6" runat="server"  Text=" Contract :"></asp:Label>
           </td><td ><asp:TextBox ID="txtContract" runat="server"  Width="170px"  MaxLength="150"  ></asp:TextBox></td>
             <td > </td></tr>

         <tr><td><asp:Label ID="Label1" runat="server"  Text="Installation : "></asp:Label></td>
             <td ><asp:TextBox ID="txtInstallaion" runat="server"  Width="170px" 
                             MaxLength="150" ></asp:TextBox></td>
             <td >  </td></tr>
           <tr><td><asp:Label ID="Label4" runat="server"  Text="Other Info : "></asp:Label></td>
             <td ><asp:TextBox ID="txtOtherInfo"  runat="server"  TextMode="MultiLine" Width="500px" 
                             MaxLength="150" ></asp:TextBox></td>
             <td >  </td></tr>
        <tr><td >&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>

        <tr><td ></td><td><asp:Button ID="btnAddAdmin" runat="server" Text="Save" Width="94px" OnClick="btnAddAdmin_Click"  ValidationGroup="c1"  />
                        &nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btnCancel" runat="server" Text="Cancel" OnClick="btnCancel_Click" Width="81px" />
           </td><td></td></tr>
        <tr><td  ></td><td></td><td></td></tr>
           
    </table>
    <br /><br /><br /><br />
 
    </div>
</asp:Content>


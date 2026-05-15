<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.master" AutoEventWireup="true" CodeFile="ServiceAvailability.aspx.cs" Inherits="Admin_ServiceAvailability" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div >
      
  <table style=" width:700px" align="center" >
     <tr>
   <td colspan="2">  <h1>    Insert Available Fiber Locations</h1>
       </td></tr>
   <tr>
   <td colspan="2">
   <asp:Label ID="lblException" runat="server" Visible="False" ForeColor="Red"></asp:Label>

  <asp:Label ID="lblError" runat="server" Visible="False" ForeColor="Red"></asp:Label></td></tr>
  
    <tr ><td > <asp:Label ID="UserName" runat="server"  Text="Structure Name :"></asp:Label></td>
                     <td ><asp:TextBox ID="txtStructName" runat="server"  Width="150px" MaxLength="30"></asp:TextBox>
                         <%--<asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Structure Name required" ControlToValidate="txtStructName"  ValidationGroup="c1"></asp:RequiredFieldValidator>--%></td></tr>
    <tr ><td  ><asp:Label ID="Password" runat="server"  Text=" Unit :"></asp:Label></td>
                     <td ><asp:TextBox ID="txtUnit" runat="server" Width="150px" Rows="20" ></asp:TextBox><%--<asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Unit Required" ControlToValidate="txtUnit"  ValidationGroup="c1"></asp:RequiredFieldValidator>--%></td></tr>
    <tr ><td ><asp:Label ID="Label4" runat="server"  Text="Street :"></asp:Label></td>
                     <td ><asp:TextBox ID="txtStreet" runat="server"  Width="150px" MaxLength="20"></asp:TextBox><asp:RequiredFieldValidator
                    ID="RequiredFieldValidator6" runat="server" ErrorMessage="Street Required"  ControlToValidate="txtStreet" ValidationGroup="c1"></asp:RequiredFieldValidator></td></tr>
    <tr ><td ><asp:Label ID="Label5" runat="server"  Text=" City :"></asp:Label></td>
                     <td  ><asp:TextBox ID="txtCity" runat="server"  Width="150px" MaxLength="20" 
                             Rows="20"></asp:TextBox><asp:RequiredFieldValidator
                    ID="RequiredFieldValidator7" runat="server" ErrorMessage="City Required"  ControlToValidate="txtCity" ValidationGroup="c1"></asp:RequiredFieldValidator></td></tr>
       <tr>
           <td ><asp:Label ID="Label7" runat="server"  Text="State :"></asp:Label></td>
                     <td ><asp:TextBox ID="txtState" runat="server"  Width="150px" 
                             MaxLength="20" Rows="20"></asp:TextBox> <asp:RequiredFieldValidator
                    ID="RequiredFieldValidator5" runat="server" ErrorMessage="State Required"  ControlToValidate="txtState" ValidationGroup="c1"></asp:RequiredFieldValidator></td>
       </tr>
    <tr ><td ><asp:Label ID="Label6" runat="server"  Text=" Zip :"></asp:Label></td>
                     <td  ><asp:TextBox ID="txtZip" runat="server"  Width="150px" 
                             MaxLength="50" Rows="50" ></asp:TextBox>
                            <asp:RequiredFieldValidator
                    ID="RequiredFieldValidator8" runat="server" ErrorMessage="Zipcode Required"  ControlToValidate="txtZip" ValidationGroup="c1"></asp:RequiredFieldValidator></td></tr>

         <tr>
           <td ><asp:Label ID="Label1" runat="server"  Text="Coordinate1 :"></asp:Label></td>
                     <td ><asp:TextBox ID="txtCoordinate1" runat="server"  Width="150px" 
                             MaxLength="20" Rows="20"></asp:TextBox> </td>
       </tr>
         <tr>
           <td ><asp:Label ID="Label2" runat="server"  Text="Coordinate2 :"></asp:Label></td>
                     <td ><asp:TextBox ID="txtCoordinate2" runat="server"  Width="150px" 
                             MaxLength="20" Rows="20"></asp:TextBox> </td>
       </tr>
         <tr>
           <td ><asp:Label ID="Label3" runat="server"  Text="Coordinate3 :"></asp:Label></td>
                     <td ><asp:TextBox ID="txtCoordinate3" runat="server"  Width="150px" 
                             MaxLength="20" Rows="20"></asp:TextBox> </td>
       </tr>
         <tr>
           <td ><asp:Label ID="Label8" runat="server"  Text="Coordinate4 :"></asp:Label></td>
                     <td ><asp:TextBox ID="txtCoordinate4" runat="server"  Width="150px" 
                             MaxLength="20" Rows="20"></asp:TextBox> </td>
       </tr>
         <tr>
           <td ><asp:Label ID="Label9" runat="server"  Text="FiberID :"></asp:Label></td>
                     <td ><asp:TextBox ID="txtFId" runat="server"  Width="150px" 
                             MaxLength="20" Rows="20"></asp:TextBox> </td>
       </tr>
         <tr>
           <td ><asp:Label ID="Label10" runat="server"  Text="FiberNumber :"></asp:Label></td>
                     <td ><asp:TextBox ID="txtFNo" runat="server"  Width="150px" 
                             MaxLength="20" Rows="20"></asp:TextBox> </td>
       </tr>
         <tr>
           <td ><asp:Label ID="Label11" runat="server"  Text="SwitchID :"></asp:Label></td>
                     <td ><asp:TextBox ID="txtSwitchID" runat="server"  Width="150px" 
                             MaxLength="20" Rows="20"></asp:TextBox> </td>
       </tr>
         <tr>
           <td ><asp:Label ID="Label12" runat="server"  Text="SwitchSerialNumber :"></asp:Label></td>
                     <td ><asp:TextBox ID="txtSerialNo" runat="server"  Width="150px" 
                             MaxLength="20" Rows="20"></asp:TextBox> </td>
       </tr>
         <tr>
           <td ><asp:Label ID="Label13" runat="server"  Text="PortID :"></asp:Label></td>
                     <td ><asp:TextBox ID="txtPortId" runat="server"  Width="150px" 
                             MaxLength="20" Rows="20"></asp:TextBox> </td>
       </tr>
         <tr>
           <td ><asp:Label ID="Label14" runat="server"  Text="PortNumberTermination :"></asp:Label></td>
                     <td ><asp:TextBox ID="txtPortTerm" runat="server"  Width="150px" 
                             MaxLength="20" Rows="20"></asp:TextBox> </td>
       </tr>
         <tr>
           <td ><asp:Label ID="Label15" runat="server"  Text="PortNumberOrigination:"></asp:Label></td>
                     <td ><asp:TextBox ID="txtPortOrg" runat="server"  Width="150px" 
                             MaxLength="20" Rows="20"></asp:TextBox> </td>
       </tr>
   <tr ><td  ></td>
                    <td ><br /><asp:Button ID="btnAddAdmin" runat="server" Text="Submit" Width="94px" OnClick="btnAddAdmin_Click"  ValidationGroup="c1"  />
                        
                    &nbsp;&nbsp;
                        
                    <asp:Button ID="btnCancel" runat="server" Text="Cancel" OnClick="btnCancel_Click" Width="93px" /></td></tr>
        
  </table>
        <br />    <br />     <br />    <br /> 
    </div>

</asp:Content>


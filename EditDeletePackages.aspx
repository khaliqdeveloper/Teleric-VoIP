<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage4.master" AutoEventWireup="true" CodeFile="EditDeletePackages.aspx.cs" Inherits="EditDeletePackages" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
         <div><table style=" width:700px" align="center" >
        <tr><td colspan="3"> <h1>Edit Delete Packages</h1></td></tr>

      
        <tr><td colspan="3">
        <asp:Label ID="lblException" runat="server" Text="lblException" ForeColor="Red" Visible="false"></asp:Label> <asp:Label ID="lblError" runat="server" Visible="False" ForeColor="Red"></asp:Label></td></tr>
         <tr><td >
            <asp:Label ID="Label3" runat="server"  Text="Package Name :"></asp:Label></td><td >
               <asp:TextBox ID="txtPackagelName" runat="server"  Visible="false"  ></asp:TextBox>
          <asp:DropDownList ID="ddlPackage" runat="server" AutoPostBack="true"  Width="170px" OnSelectedIndexChanged="ddlPackage_SelectedIndexChanged">
                     <asp:ListItem Value="0">--- Select Package Name ---</asp:ListItem> </asp:DropDownList>
                     <asp:CompareValidator ID="val14" runat="server" ControlToValidate="ddlPackage" ErrorMessage=" Please SelectPackagelName."
         Operator="NotEqual" ValueToCompare="--Select PackageName--" ForeColor="Red" SetFocusOnError="true" ValidationGroup="c1" />
                <asp:TextBox ID="txtPackageId" runat="server"  Visible="false"  ></asp:TextBox>  </td></tr>
             <tr><td >
            <asp:Label ID="Label2" runat="server"  Text="Package Type :" Width="110px" ></asp:Label></td><td >
               
                <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="true"  Width="170px">  
                     <asp:ListItem Value="">-- Select --</asp:ListItem>
               <asp:ListItem Value="Internet">Internet</asp:ListItem>
                    <asp:ListItem Value="TV">TV</asp:ListItem>
                <asp:ListItem Value="Phone"> Phone</asp:ListItem>
              <asp:ListItem Value="TVPhone">TV Phone</asp:ListItem>
                  <asp:ListItem Value="Home">Home Automation</asp:ListItem></asp:DropDownList>
                         </td><td ><asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Please Select " ControlToValidate="DropDownList1" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator></td></tr>
       
          <tr><td ><asp:Label ID="Label4" runat="server"  Text=" Periodicity :"></asp:Label></td>
          <td >  <asp:DropDownList ID="DropDownList2" runat="server" AutoPostBack="true" Width="170px">  <asp:ListItem Value="">-- Select --</asp:ListItem> <asp:ListItem Value="M">1 Month</asp:ListItem>
                    <asp:ListItem Value="Q">3 Months</asp:ListItem>
                <asp:ListItem Value="H">6 Months</asp:ListItem>
              <asp:ListItem Value="Y">1 Year</asp:ListItem></asp:DropDownList> 
            
                         </td><td ><asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ErrorMessage="Please Select " ControlToValidate="DropDownList2" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator></td></tr>

         <tr><td ><asp:Label ID="Label5" runat="server"  Text=" Price"></asp:Label>
           </td><td ><asp:TextBox ID="txtinternetPrice" runat="server"  Width="170px" MaxLength="20"  ></asp:TextBox>
            </td><td ></td></tr>
         
      

      <tr><td >
           <asp:Label ID="Label1" runat="server"  Text=" Data Usage :"></asp:Label></td><td >
           <asp:TextBox ID="txtDatausage" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
        

         <tr><td ><asp:Label ID="Label6" runat="server"  Text="Connections :"></asp:Label>
           </td><td ><asp:TextBox ID="txConnections" runat="server"  Width="170px" MaxLength="150"  ></asp:TextBox>
            </td><td ></td></tr>
         
      

         <tr><td ><asp:Label ID="Label7" runat="server"  Text=" Contract :"></asp:Label>
           </td><td ><asp:TextBox ID="txtContract" runat="server"  Width="170px"  MaxLength="150"  ></asp:TextBox></td>
             <td > </td></tr>

         <tr><td><asp:Label ID="Label8" runat="server"  Text="Installation : "></asp:Label></td>
             <td ><asp:TextBox ID="txtInstallaion" runat="server"  Width="170px" 
                             MaxLength="150" ></asp:TextBox></td>
             <td >  </td></tr>
           <tr><td><asp:Label ID="Label9" runat="server"  Text="Other Info : "></asp:Label></td>
             <td ><asp:TextBox ID="txtOtherInfo"  runat="server"  TextMode="MultiLine" Width="500px" 
                             MaxLength="150" ></asp:TextBox></td>
             <td >  </td></tr>

         <tr><td >&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>
        <tr><td ></td><td>
                    <asp:Button ID="btnUpdate" runat="server" Text="Update" OnClick="btnUpdate_Click" Width="81px" />  &nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btnDelete" runat="server" Text="Delete" OnClick="btnDelete_Click" Width="81px" /></td></tr>
           
        <tr><td  ></td><td></td><td></td></tr>
           
    </table>
   
        </div> 
</asp:Content>


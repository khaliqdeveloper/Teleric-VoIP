<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.master" AutoEventWireup="true" CodeFile="EditPackages.aspx.cs" Inherits="Admin_EditPackages" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
      <div>    
    <table style=" width:747px" align="center" >
        <tr><td colspan="3"> <h1>Edit / Delete Packages</h1></td></tr>

      
        <tr><td colspan="3">
        <asp:Label ID="lblException" runat="server" Text="lblException" ForeColor="Red" Visible="false"></asp:Label> <asp:Label ID="lblError" runat="server" Visible="False" ForeColor="Red"></asp:Label></td></tr>
       
       <tr><td >
            <asp:Label ID="Label2" runat="server"  Text="Package Name :"></asp:Label></td><td >
                <asp:TextBox ID="txtPackagelName" runat="server"  Visible="false"  ></asp:TextBox>
                <asp:DropDownList ID="ddlPackage" runat="server" AutoPostBack="true"  Width="170px" OnSelectedIndexChanged="ddlPackage_SelectedIndexChanged">
                     <asp:ListItem Value="0">--- Select PackageName ---</asp:ListItem> </asp:DropDownList>
                     <asp:CompareValidator ID="val14" runat="server" ControlToValidate="ddlPackage" ErrorMessage=" Please Select PackageName."
         Operator="NotEqual" ValueToCompare="--Select PackageName--" ForeColor="Red" SetFocusOnError="true" ValidationGroup="c1" />
                <asp:TextBox ID="txtPackageId" runat="server"  Visible="false"  ></asp:TextBox></td></tr>

        <tr><td class="auto-style1" ><asp:Label ID="Label7" runat="server"  Text="PackageType"></asp:Label></td>
          <td >  <asp:DropDownList ID="DropDownList3" runat="server"  AutoPostBack="true" Width="170px">  
               <asp:ListItem Value="">-- Select --</asp:ListItem>
               <asp:ListItem Value="Internet">Internet</asp:ListItem>
                    <asp:ListItem Value="TV">TV</asp:ListItem>
                <asp:ListItem Value="Phone"> Phone</asp:ListItem>
              <asp:ListItem Value="TVPhone">TV Phone</asp:ListItem>
                  <asp:ListItem Value="HomeAutomation">Home Automation</asp:ListItem></asp:DropDownList>
                         </td><td ><asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Please Select " ControlToValidate="DropDownList3" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator></td></tr>
         <tr><td class="auto-style1" ><asp:Label ID="Label5" runat="server"  Text=" Price"></asp:Label>
           </td><td ><asp:TextBox ID="txtPrice" runat="server"  Width="170px" MaxLength="20"  ></asp:TextBox>
            </td><td ></td></tr>
         
        <tr><td class="auto-style1" ><asp:Label ID="Label1" runat="server"  Text=" No of Channels"></asp:Label>
           </td><td ><asp:TextBox ID="txtChannels" runat="server"  Width="170px" MaxLength="20"  ></asp:TextBox>
            </td><td ></td></tr>

         <tr><td class="auto-style1" >
            <asp:Label ID="role" runat="server"  Text="Channel  ID :"></asp:Label></td><td >
                <asp:TextBox ID="txtChannelId" runat="server"  Width="170px" MaxLength="20"  ></asp:TextBox>
               <%-- <asp:DropDownList ID="ddlChannel" runat="server" AutoPostBack="true"  Width="170px" OnSelectedIndexChanged="ddlChannel_SelectedIndexChanged">
                     <asp:ListItem Value="0">--- Select Channel Name ---</asp:ListItem> </asp:DropDownList>
                     <asp:CompareValidator ID="val14" runat="server" ControlToValidate="ddlChannel" ErrorMessage=" Please Select Channel."
         Operator="NotEqual" ValueToCompare="--Select Channel--" ForeColor="Red" SetFocusOnError="true" ValidationGroup="c1" />
                <asp:TextBox ID="txtChannelId" runat="server"  Visible="false"  ></asp:TextBox>--%></td></tr>
           <tr><td class="auto-style1"><asp:Label ID="Label4" runat="server"  Text="Package Feature : "></asp:Label></td>
             <td ><asp:TextBox ID="txtPackageFeature"  runat="server"  TextMode="MultiLine" Width="500px" 
                           ></asp:TextBox></td>
             <td >  </td></tr>

         <tr><td class="auto-style1" >&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>
        <tr><td class="auto-style1" ></td><td>
                    <asp:Button ID="btnUpdate" runat="server" Text="Update" OnClick="btnUpate_Click" Width="81px" />  &nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btnDelete" runat="server" Text="Delete" OnClick="btnDelete_Click" Width="81px" />
           </td><td></td></tr>
        <tr><td class="auto-style1"  ></td><td></td><td></td></tr>
           
    </table>
    <br /><br /><br /><br />
 
    </div>
</asp:Content>


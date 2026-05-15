<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.master" AutoEventWireup="true" CodeFile="EditVoIPMaster.aspx.cs" Inherits="Admin_EditVoIPMaster" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <div>
        <table style=" width:700px" align="center" >
        <tr><td colspan="3" align="center"> <h1>VoIP Master</h1></td></tr>

      
        <tr><td colspan="3">
        <asp:Label ID="lblException" runat="server" Text="lblException" ForeColor="Red" Visible="false"></asp:Label> <asp:Label ID="lblError" runat="server" Visible="False" ForeColor="Red"></asp:Label></td></tr>
        <tr><td >
            <asp:Label ID="Label2" runat="server"  Text="Package Name :"></asp:Label></td><td >
               
          
               <asp:TextBox ID="txtPackageName" runat="server"  Visible="false"  ></asp:TextBox>
          <asp:DropDownList ID="ddlPackage" runat="server" AutoPostBack="true"  Width="170px" OnSelectedIndexChanged="ddlPackage_SelectedIndexChanged">
                     <asp:ListItem Value="0">--- Select Package Name ---</asp:ListItem> </asp:DropDownList>
                     <asp:CompareValidator ID="CompareValidator2" runat="server" ControlToValidate="ddlPackage" ErrorMessage=" Please Select PackagelName."
         Operator="NotEqual" ValueToCompare="--Select PackagelName--" ForeColor="Red" SetFocusOnError="true" ValidationGroup="c1" />
                <asp:TextBox ID="txtVoIPId" runat="server"  Visible="false"  ></asp:TextBox>  </td></tr>
     
          <tr><td ><asp:Label ID="Label4" runat="server"  Text=" Call Plan:"></asp:Label></td>
          <td >  
               <asp:DropDownList ID="DropDownList2" runat="server" AutoPostBack="true" Width="170px">
                <asp:ListItem Value="">-- Select --</asp:ListItem> 
                    <asp:ListItem Value="Regional - USA, Canada & Mexico">Regional-USA, Canada & Mexico</asp:ListItem>
                <asp:ListItem Value="Regional - USA & Canada">Regional - USA & Canada</asp:ListItem>
               <asp:ListItem Value="Regional - USA & Canada">Regional - USA & Mexico</asp:ListItem>
               <asp:ListItem Value="Regional - Canada & Mexico">Regional - Canada & Mexico</asp:ListItem>

                 </asp:DropDownList> 
            
                         </td><td ></td></tr>
        <tr><td ><asp:Label ID="Label6" runat="server"  Text="International :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtInternational" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
          <tr><td ><asp:Label ID="Label7" runat="server"  Text="Rate VoIP :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtVoip" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
          <tr><td ><asp:Label ID="Label8" runat="server"  Text="Rate Fax :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtFax" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
        
          <tr><td >
            <asp:Label ID="Label1" runat="server"  Text="Hardware Device :"></asp:Label></td><td >
               
               <asp:DropDownList ID="ddlHDevice" runat="server" AutoPostBack="true"  Width="170px" OnSelectedIndexChanged="ddlHDevice_SelectedIndexChanged">
                     <asp:ListItem Value="0">--- Select Hardware Name ---</asp:ListItem> </asp:DropDownList>
                     <asp:CompareValidator ID="val14" runat="server" ControlToValidate="ddlHDevice" ErrorMessage=" Please Select Device Name."
         Operator="NotEqual" ValueToCompare="--Select Device Name--" ForeColor="Red" SetFocusOnError="true" ValidationGroup="c1" />
                <asp:TextBox ID="txtDeviceId" runat="server"  Visible="false"  ></asp:TextBox></td><td ></td></tr>
     
       <tr><td ><asp:Label ID="Label9" runat="server"  Text="PBX  :"></asp:Label>
           </td>  <td><asp:DropDownList ID="ddlPBX" runat="server" AutoPostBack="true"  Width="170px" OnSelectedIndexChanged="ddlPBX_SelectedIndexChanged">
                     <asp:ListItem Value="0">--- Select PBX Software Name ---</asp:ListItem> </asp:DropDownList>
                     <asp:CompareValidator ID="CompareValidator1" runat="server" ControlToValidate="ddlPBX" ErrorMessage=" Please Select Software Name."
         Operator="NotEqual" ValueToCompare="--Select Software Name--" ForeColor="Red" SetFocusOnError="true" ValidationGroup="c1" />
                <asp:TextBox ID="txtpbx" runat="server"  Visible="false"  ></asp:TextBox></td><td ></td></tr>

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


    </div>
</asp:Content>


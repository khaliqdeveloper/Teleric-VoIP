<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.master" AutoEventWireup="true" CodeFile="Channels.aspx.cs" Inherits="Admin_Channels" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div>    
    <table style=" width:700px" align="center" >
        <tr><td colspan="3"> <h1>Add Channels</h1></td></tr>

      
        <tr><td colspan="3">
        <asp:Label ID="lblException" runat="server" Text="lblException" ForeColor="Red" Visible="false"></asp:Label> <asp:Label ID="lblError" runat="server" Visible="False" ForeColor="Red"></asp:Label></td></tr>
        <tr><td >
            <asp:Label ID="Label2" runat="server"  Text="Channel Name :"></asp:Label></td><td >
               
                 <asp:TextBox ID="txtChannelname" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ><asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Channel Name Required" ControlToValidate="txtChannelname" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator></td></tr>
     
          <tr><td ><asp:Label ID="Label4" runat="server"  Text=" Channel Type:"></asp:Label></td>
          <td >  
               <asp:DropDownList ID="DropDownList2" runat="server" AutoPostBack="true" Width="170px">
                <asp:ListItem Value="">-- Select --</asp:ListItem> 
                    <asp:ListItem Value="SPORTS">SPORTS</asp:ListItem>
                <asp:ListItem Value="LOCAL">LOCAL</asp:ListItem>
              <asp:ListItem Value="NEWS">NEWS</asp:ListItem>
              <asp:ListItem Value="MOVIES">MOVIES</asp:ListItem>
                <asp:ListItem Value="ENTERTAINMENT">ENTERTAINMENT</asp:ListItem>
              <asp:ListItem Value="KIDS & FAMILY">KIDS & FAMILY</asp:ListItem>
                    <asp:ListItem Value="PREMIUMS">PREMIUMS</asp:ListItem>
              <asp:ListItem Value="MUSIC">MUSIC</asp:ListItem>


                 </asp:DropDownList> 
            
                         </td><td ><asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ErrorMessage="Please Select " ControlToValidate="DropDownList2" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator></td></tr>

        <tr><td ><asp:Label ID="Label5" runat="server"  Text="HD :"></asp:Label>
           </td><td >
               <asp:CheckBox ID="CheckBox1" runat="server"  OnCheckedChanged="CheckBox1_CheckedChanged" />
            </td><td ></td></tr>
         
         <tr><td >
           <asp:Label ID="Label3" runat="server"  Text=" Channel Logo :"></asp:Label></td><td >
              <asp:FileUpload ID="FileUpload1" runat="server" Width="252px" /></td><td ></td></tr>

          <tr><td >
            <asp:Label ID="Label1" runat="server"  Text="Channel Price :"></asp:Label></td><td >
               
                 <asp:TextBox ID="txtPrice" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ><asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Channel Price Required" ControlToValidate="txtPrice" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator></td></tr>
     
    

         <tr><td >&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>
        <tr><td ></td><td><asp:Button ID="btnAddAdmin" runat="server" Text="Save" Width="94px" OnClick="btnAddAdmin_Click"  ValidationGroup="c1"  />
                        &nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btnUpdate" runat="server" Text="Update" OnClick="btnUpdate_Click" Width="81px" />  &nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btnCancel" runat="server" Text="Cancel" OnClick="btnCancel_Click" Width="81px" />
           </td><td></td></tr>
        <tr><td  ></td><td></td><td></td></tr>
           
    </table>
    <br /><br /><br /><br />
 
    </div>
</asp:Content>


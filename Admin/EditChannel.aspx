<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.master" AutoEventWireup="true" CodeFile="EditChannel.aspx.cs" Inherits="Admin_EditChannel" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
     <div>
    <table style=" width:700px" align="center" >
        <tr><td colspan="3"> <h1>Edit / Delete Channels</h1></td></tr>

      
        <tr><td colspan="3">
        <asp:Label ID="lblException" runat="server" Text="lblException" ForeColor="Red" Visible="false"></asp:Label> <asp:Label ID="lblError" runat="server" Visible="False" ForeColor="Red"></asp:Label></td></tr>
        <tr><td >
            <asp:Label ID="Label2" runat="server"  Text="Channel Name :"></asp:Label></td><td >
               <asp:TextBox ID="txtChannelName" runat="server"  Visible="false"  ></asp:TextBox>
          <asp:DropDownList ID="ddlChannel" runat="server" AutoPostBack="true"  Width="170px" OnSelectedIndexChanged="ddlChannel_SelectedIndexChanged">
                     <asp:ListItem Value="0">--- Select Channel Name ---</asp:ListItem> </asp:DropDownList>
                     <asp:CompareValidator ID="val14" runat="server" ControlToValidate="ddlChannel" ErrorMessage=" Please Select ChannelName."
         Operator="NotEqual" ValueToCompare="--Select ChannelName--" ForeColor="Red" SetFocusOnError="true" ValidationGroup="c1" />
                <asp:TextBox ID="txtChannelId" runat="server"  Visible="false"  ></asp:TextBox>  </td></tr>
     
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
        <tr><td ><asp:Label ID="Label6" runat="server"  Text="Channel Rating :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtRating" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
          <tr><td ><asp:Label ID="Label7" runat="server"  Text="Channel Ethnicity :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtEthnicity" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
          <tr><td ><asp:Label ID="Label8" runat="server"  Text="Channel Language :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtLanguage" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
        <tr><td ></td><td>
            
           

           <table><tr><td>     <asp:CheckBox ID="CheckBox1" runat="server"  AutoPostBack="true" OnCheckedChanged ="CheckBox1_CheckedChanged" Text="HD" /></td><td>     <asp:CheckBox ID="CheckBox2" runat="server"  AutoPostBack="true" OnCheckedChanged="CheckBox2_CheckedChanged" Text="Full HD" /></td><td>    <asp:CheckBox ID="CheckBox3" runat="server"  AutoPostBack="true" OnCheckedChanged="CheckBox3_CheckedChanged" Text="3D" /></td><td>    <asp:CheckBox ID="CheckBox4" runat="server"  AutoPostBack="true" OnCheckedChanged="CheckBox4_CheckedChanged" Text="4K" /></td></tr></table>
           
            </td><td ></td></tr>
         
         <tr><td >
           <asp:Label ID="Label3" runat="server"  Text=" Channel Logo :"></asp:Label></td><td >
               <asp:Image Width="150px" runat="server" ID="image"   BorderColor="#000099" />  <asp:FileUpload ID="FileUpload1" runat="server" Width="252px" /></td><td ></td></tr>
       <%--  ImageUrl='<%# Bind("imageName") %>' --%>
          <tr><td >
            <asp:Label ID="Label1" runat="server"  Text="Channel Price :"></asp:Label></td><td >
               
                 <asp:TextBox ID="txtPrice" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ><asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Channel Price Required" ControlToValidate="txtPrice" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator></td></tr>
     
       <tr><td ><asp:Label ID="Label9" runat="server"  Text="Channel Location :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtLocation" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
           <tr><td ><asp:Label ID="Label10" runat="server"  Text="Zipcode :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtZip" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
          <tr><td ><asp:Label ID="Label12" runat="server"  Text="Channel Website :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtWebsite" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
        <tr><td ><asp:Label ID="Label11" runat="server"  Text="Channel Description :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtDescription" runat="server"  Width="300px"  TextMode="MultiLine"></asp:TextBox></td><td ></td></tr>
         <tr><td >&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>
         <tr><td >&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>
        <tr><td ></td><td>
                    <asp:Button ID="btnUpdate" runat="server" Text="Update" OnClick="btnUpdate_Click" Width="81px" />  &nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btnDelete" runat="server" Text="Delete" OnClick="btnDelete_Click" Width="81px" />
           </td><td></td></tr>
        <tr><td  ></td><td></td><td></td></tr>
           
    </table></div>
</asp:Content>


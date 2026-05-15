<%@ Page Title="" Language="C#" MasterPageFile="~/TV/MasterPage4.master" AutoEventWireup="true" CodeFile="ChannelPackages.aspx.cs" Inherits="ChannelPackages" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
     <div>    
    <table style=" width:700px" align="center" >
        <tr><td colspan="3"> <h1>Add Channels To Packages</h1></td></tr>

      
        <tr><td colspan="3">
        <asp:Label ID="lblException" runat="server" Text="lblException" ForeColor="Red" Visible="false"></asp:Label> <asp:Label ID="lblError" runat="server" Visible="False" ForeColor="Red"></asp:Label> <asp:Label ID="lblChannelId"  runat="server" Visible="False"></asp:Label></td></tr>
        <tr><td >
            <asp:Label ID="Label2" runat="server"  Text="Channel Name :"></asp:Label></td><td >
               
                <asp:DropDownList ID="ddlChannelname" runat="server"  AutoPostBack ="true" OnSelectedIndexChanged="ddlChannelname_SelectedIndexChanged" Width="180px"></asp:DropDownList></td>
            <td ><asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Select Channel Name" ControlToValidate="ddlChannelname" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator></td></tr>
      <tr><td >&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>
         <tr><td colspan="3"><table border="1">
             <tr><td> <asp:Label ID="Label1" runat="server" Text="Limited Basic / Internet Plus"></asp:Label></td>
                <td> <asp:Label ID="Label4" runat="server" Text="Economy "></asp:Label></td>
                 <td> <asp:Label ID="Label6" runat="server" Text="Starter"></asp:Label></td>
                 <td> <asp:Label ID="Label7" runat="server" Text="Preffered"></asp:Label></td>
                 <td> <asp:Label ID="Label8" runat="server" Text="Preffered Plus"></asp:Label></td>
                 <td> <asp:Label ID="Label9" runat="server" Text="Premier"></asp:Label></td></tr>
             <tr><td align="center"> <asp:CheckBox ID="CheckBox1" runat="server"  OnCheckedChanged="CheckBox1_CheckedChanged" /></td>
                 <td  align="center"> <asp:CheckBox ID="CheckBox2" runat="server"  OnCheckedChanged="CheckBox2_CheckedChanged" /></td>
                 <td  align="center"> <asp:CheckBox ID="CheckBox3" runat="server"  OnCheckedChanged="CheckBox3_CheckedChanged" /></td>
                 <td  align="center"> <asp:CheckBox ID="CheckBox4" runat="server"  OnCheckedChanged="CheckBox4_CheckedChanged" /></td>
                 <td  align="center"> <asp:CheckBox ID="CheckBox5" runat="server"  OnCheckedChanged="CheckBox5_CheckedChanged" /></td>
                 <td  align="center"> <asp:CheckBox ID="CheckBox6" runat="server"  OnCheckedChanged="CheckBox6_CheckedChanged" /></td></tr>


                             </table></td></tr>
         
       

         
    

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


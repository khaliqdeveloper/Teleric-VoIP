<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.master" AutoEventWireup="true" CodeFile="Packages.aspx.cs" Inherits="Admin_Packages" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .auto-style1 {
            width: 175px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
       <div>   
            <table style=" width:700px" align="center" >
             <tr><td align="center"><h1> Packages Master</h1></td></tr>
             <tr><td><asp:GridView ID="GridView1" runat="server"  AutoGenerateColumns="False"  PageSize="10"  AllowPaging="true"   OnPageIndexChanging="GridView1_PageIndexChanging" >
                   
                     <HeaderStyle BackColor="#006699" ForeColor="White" HorizontalAlign="Center" /> <PagerStyle  HorizontalAlign="Center" />
                   <Columns>
                  

                  <asp:TemplateField HeaderText="PackageName" >
                     
            <ItemTemplate><asp:Label ID="Label1" runat="server" Text='<%#Eval("PackageName")%>' Width="200"></asp:Label></ItemTemplate>
                            
                           </asp:TemplateField>
                 <asp:TemplateField HeaderText="Package Type" >
            <ItemTemplate><asp:Label ID="Label2" runat="server" Text='<%#Eval("PackageType")%>' Width="120"></asp:Label></ItemTemplate>
  
            </asp:TemplateField>
                  <asp:TemplateField HeaderText="Price" >
            <ItemTemplate><asp:Label ID="Label3" runat="server" Text='<%#Eval("PackageAmount", "{0:,00}")%>' Width="80"></asp:Label></ItemTemplate>
                 

            </asp:TemplateField>
               <asp:TemplateField HeaderText="No Of Channels" >
            <ItemTemplate><asp:Label ID="Label4" runat="server" Text='<%#Eval("NoOfChannels")%>' Width="80"></asp:Label></ItemTemplate>
                    
            </asp:TemplateField>
                <asp:TemplateField HeaderText="Channel Id" >
            <ItemTemplate><asp:Label ID="Label5" runat="server" Text='<%#Eval("ChannelID")%>' Width="100"></asp:Label></ItemTemplate>
              
            </asp:TemplateField>
                 <asp:TemplateField HeaderText="Package Feature" >
            <ItemTemplate><asp:Label ID="Label6" runat="server" Text='<%#Eval("PackageFeature")%>' Width="150"></asp:Label></ItemTemplate>
                              </asp:TemplateField>
                          
               </Columns>


                     </asp:GridView></td></tr>







         </table> 
    <table style=" width:747px" align="center" >
        <tr><td colspan="3"> <h1>Add Packages</h1></td></tr>

      
        <tr><td colspan="3">
        <asp:Label ID="lblException" runat="server" Text="lblException" ForeColor="Red" Visible="false"></asp:Label> <asp:Label ID="lblError" runat="server" Visible="False" ForeColor="Red"></asp:Label></td></tr>
       
        <tr><td class="auto-style1" >
           <asp:Label ID="Label3" runat="server"  Text=" Package Name :"></asp:Label></td><td >
           <asp:TextBox ID="txtPackageName" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ><asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="PackageName Required" ControlToValidate="txtPackageName" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator></td></tr>
         
        <tr><td class="auto-style1" ><asp:Label ID="Label7" runat="server"  Text="PackageType"></asp:Label></td>
          <td >  <asp:DropDownList ID="DropDownList3" runat="server"  AutoPostBack="true" Width="170px">  
               <asp:ListItem Value="">-- Select --</asp:ListItem>
               <asp:ListItem Value="Internet">Internet</asp:ListItem>
                    <asp:ListItem Value="TV">TV</asp:ListItem>
                <asp:ListItem Value="Phone"> Phone</asp:ListItem>
              <asp:ListItem Value="TVPhone">TV Phone</asp:ListItem>
                  <asp:ListItem Value="HomeAutomation">Home Automation</asp:ListItem>
			   <asp:ListItem>Cellular</asp:ListItem>
			  </asp:DropDownList>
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
        <tr><td class="auto-style1" ></td><td><asp:Button ID="btnAddAdmin" runat="server" Text="Save" Width="94px" OnClick="btnAddAdmin_Click"  ValidationGroup="c1"  />
                      &nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btnUpdate" runat="server" Text="Edit" OnClick="btnEdit_Click" Width="81px" />  &nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btnDelete" runat="server" Text="Cancel" OnClick="btnDelete_Click" Width="81px" />
           </td><td></td></tr>
        <tr><td class="auto-style1"  ></td><td></td><td></td></tr>
           
    </table>
    <br /><br /><br /><br />
 
    </div>

</asp:Content>


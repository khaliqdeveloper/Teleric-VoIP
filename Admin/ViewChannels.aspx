<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.master" AutoEventWireup="true" CodeFile="ViewChannels.aspx.cs" Inherits="Admin_ViewChannels" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
        <div>    
    <table style=" width:700px" align="center" >
        <tr><td colspan="3"> <h1>Add Channels To Packages</h1></td></tr>

      
        <tr><td colspan="3">
        <asp:Label ID="lblException" runat="server" Text="lblException" ForeColor="Red" Visible="false"></asp:Label> <asp:Label ID="lblError" runat="server" Visible="False" ForeColor="Red"></asp:Label> <asp:Label ID="lblChannelId"  runat="server" Visible="False"></asp:Label></td></tr>
        <tr><td >
            <asp:Label ID="Label2" runat="server"  Text="Package Name :"></asp:Label></td><td >
                            <asp:DropDownList ID="ddlPackage" runat="server" AutoPostBack="true"  Width="170px" OnSelectedIndexChanged="ddlPackage_SelectedIndexChanged">
                     <asp:ListItem Value="0">--- Select PackageName ---</asp:ListItem> </asp:DropDownList>
                     <asp:CompareValidator ID="val14" runat="server" ControlToValidate="ddlPackage" ErrorMessage=" Please Select PackageName."
         Operator="NotEqual" ValueToCompare="--Select PackageName--" ForeColor="Red" SetFocusOnError="true" ValidationGroup="c1" />
                <asp:TextBox ID="txtPackageId" runat="server"  Visible="false"  ></asp:TextBox> </td> <td ><asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="PackageName Required" ControlToValidate="txtPackageId" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator></td></tr>

       <tr><td colspan="3">
        <asp:Label ID="Label3" runat="server" Text="lblException" ForeColor="Red" Visible="false"></asp:Label> <asp:Label ID="Label4" runat="server" Visible="False" ForeColor="Red"></asp:Label> <asp:Label ID="Label5"  runat="server" Visible="False"></asp:Label></td></tr>
   <tr><td colspan="3" ><h1>List of Channels</h1></td></tr>
         <tr><td  colspan="3" style="text-align: left"><asp:Label ID="Label20" runat="Server" Text="Total Records :" ></asp:Label><asp:Label ID="lblRecCount" runat="server" ></asp:Label>
         <asp:Label ID="lblException1" runat="server" ForeColor="Red" Visible="False"></asp:Label>
         </td>
            </tr>
             <tr><td  colspan="3">
                 <asp:GridView ID="GridView1" runat="server"  AutoGenerateColumns="False"   PageSize="10"  AllowPaging="true"    OnPageIndexChanging="GridView1_PageIndexChanging">
                   
                     <HeaderStyle BackColor="#006699" ForeColor="White" HorizontalAlign="Center" /> <PagerStyle  HorizontalAlign="Center" />
                   <Columns>
                <asp:TemplateField HeaderText="Action"><ItemStyle  HorizontalAlign="Center" />
                    <ItemTemplate>
                        <asp:CheckBox ID="chkSelect" runat="server" AutoPostBack="True"   OnCheckedChanged="chkSelect_CheckedChanged" />
                    </ItemTemplate>
                </asp:TemplateField>

                  <asp:TemplateField HeaderText="ChannelName" ><ItemStyle  HorizontalAlign="Center" />
                     
            <ItemTemplate><asp:Label ID="lblcid" runat="server" Text='<%#Eval("CID")%>' Width="200" visible="false"></asp:Label>
                  <asp:Label ID="lblId" runat="server" Text='<%#Eval("Id")%>' Width="200" visible="false"></asp:Label>
                <asp:Label ID="Label1" runat="server" Text='<%#Eval("ChannelName")%>' Width="200"></asp:Label>
                            </ItemTemplate>
                           </asp:TemplateField>
              
                  <asp:TemplateField HeaderText="Logo" >
            <ItemTemplate>   <asp:Image ImageUrl='<%# Bind("ChannelImage") %>' Width="100px" runat="server" ID="image1" /></ItemTemplate><ItemStyle  HorizontalAlign="Center" />
                 

            </asp:TemplateField>
                     
                  <asp:TemplateField HeaderText="Featuring"  HeaderStyle-Width="100px"><ItemStyle  HorizontalAlign="Center" />
            <ItemTemplate><asp:CheckBox ID="CheckBox5" runat="server"  Checked='<%# Eval("Featuring") %>' Enabled="false" Width="80px"/></ItemTemplate>

            </asp:TemplateField>
                        <asp:TemplateField HeaderText="BonusChannel"  HeaderStyle-Width="100px"><ItemStyle  HorizontalAlign="Center" />
            <ItemTemplate><asp:CheckBox ID="CheckBox6" runat="server"  Checked='<%# Eval("BonusChannel") %>' Enabled="false" Width="80px"/></ItemTemplate>

            </asp:TemplateField>
                          <%--<asp:CheckBoxField HeaderText="Featuring" DataField="Featuring"   ControlStyle-Width="60" >
<ControlStyle Width="60px"></ControlStyle>
                       </asp:CheckBoxField>--%>
                       
                      <%-- <asp:CheckBoxField HeaderText="HD" DataField="BonusChannel"  ControlStyle-Width="60" >
<ControlStyle Width="60px"></ControlStyle>
                       </asp:CheckBoxField>--%>
                       </Columns>
                        </asp:GridView></td></tr>
           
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


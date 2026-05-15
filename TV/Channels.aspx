<%@ Page Title="" Language="C#" MasterPageFile="~/TV/MasterPage.master" AutoEventWireup="true" CodeFile="Channels.aspx.cs" Inherits="Channels" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<div id="channels">
   
  <table style=" border-style: double; border-color: #003300; #0000FF; width:800px; border-top-width: thin; border-right-width: thin; border-bottom-width: thin; border-left-width: thin;" align="center" >
                    <tr><td>&nbsp;</td></tr>
                  <tr><td>
        <asp:Label ID="lblException" runat="server" Text="Label" Visible="false"></asp:Label>
      </td></tr>
        <tr><td align="right">
                  <asp:DropDownList  ID="drpOption" runat="server" Width="200px" AutoPostBack="True" Height="24px" OnSelectedIndexChanged="drpOption_SelectedIndexChanged" >
                                    <asp:ListItem>Select any option</asp:ListItem>
                                       <asp:ListItem Value="A - Z">A - Z</asp:ListItem>
                                    <asp:ListItem Value="Category">Category</asp:ListItem>
                                          <asp:ListItem Value="Packages">Packages</asp:ListItem>
                                    </asp:DropDownList>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td></tr>
                   <tr><td>&nbsp;</td></tr>
               </table>      
 

       <table style=" border-style: double; border-color: #003300; width:800px; border-top-width: thin; border-right-width: thin; border-bottom-width: thin; border-left-width: thin;" align="center" >
           <tr><td>
         
    <asp:GridView ID="GridView1" runat="server" DataKeyNames="Channel_Id" Width="660px" AutoGenerateColumns="False" PageSize="15"  AllowPaging="True"  CellPadding="1"  CellSpacing="1"  OnPageIndexChanging="GridView1_PageIndexChanging"   >
      
        <HeaderStyle BackColor="#0066CC" ForeColor="White" Font-Overline="False"  HorizontalAlign="Center" />
            <FooterStyle BackColor="#0066CC" Font-Bold="True" ForeColor="White" />
           <PagerStyle BackColor="#0066CC" ForeColor="White" HorizontalAlign="Center" />
           <Columns>
                  <asp:TemplateField HeaderText="Channel"  HeaderStyle-Width="120px"  ><ItemStyle  HorizontalAlign="Center"  />
                
                <ItemTemplate>
                    <asp:Image ImageUrl='<%# Bind("imageName") %>' Width="120px" runat="server" ID="image" />
                   <%-- <asp:Label ID="Label4" runat="server" Text='<%# Bind("imageName") %>'></asp:Label>--%>
                </ItemTemplate>
                </asp:TemplateField>
                  <asp:TemplateField HeaderText="Basic / Internet Plus 10+"  HeaderStyle-Width="250px" ><ItemStyle  HorizontalAlign="Center" />
                      
            <ItemTemplate><asp:CheckBox ID="CheckBox1" runat="server"   Checked='<%# Eval("BasicPlus") %>' Enabled="false" Width="150px"   /></ItemTemplate>
                           </asp:TemplateField>
                 <asp:TemplateField HeaderText="Economy 100+"  HeaderStyle-Width="250px" ><ItemStyle  HorizontalAlign="Center" />
            <ItemTemplate><asp:CheckBox ID="CheckBox2" runat="server"  Checked='<%# Eval("Economy") %>' Enabled="false" Width="100px"/></ItemTemplate>
  
            </asp:TemplateField>
                  <asp:TemplateField HeaderText="Starter 140+"  HeaderStyle-Width="250px"><ItemStyle  HorizontalAlign="Center" />
            <ItemTemplate><asp:CheckBox ID="CheckBox3" runat="server"  Checked='<%# Eval("Starter") %>' Enabled="false" Width="100px"/></ItemTemplate>

            </asp:TemplateField>
               <asp:TemplateField HeaderText="Preffered 220+" HeaderStyle-Width="250px"><ItemStyle  HorizontalAlign="Center" />
            <ItemTemplate><asp:CheckBox ID="CheckBox4" runat="server"  Checked='<%# Eval("Preffered") %>' Enabled="false" Width="100px"/></ItemTemplate>

            </asp:TemplateField>
                  <asp:TemplateField HeaderText="Preffered Plus 230+"  HeaderStyle-Width="250px"><ItemStyle  HorizontalAlign="Center" />
            <ItemTemplate><asp:CheckBox ID="CheckBox5" runat="server"  Checked='<%# Eval("PrefferedPlus") %>' Enabled="false" Width="120px"/></ItemTemplate>

            </asp:TemplateField>
                <asp:TemplateField HeaderText="Premier 260+"  HeaderStyle-Width="250px"><ItemStyle  HorizontalAlign="Center" />
            <ItemTemplate><asp:CheckBox ID="CheckBox6" runat="server"  Checked='<%# Eval("Premier") %>' Enabled="false" Width="100px" /></ItemTemplate>
                
            </asp:TemplateField>
                
                  
               </Columns>
              <PagerSettings FirstPageText="First" LastPageText="Last" Mode="NextPreviousFirstLast" NextPageText="Next" PreviousPageText="Previous" />
    </asp:GridView>
     </td></tr></table>
	</div>
</asp:Content>


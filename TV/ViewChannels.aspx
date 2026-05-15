<%@ Page Title="" Language="C#" MasterPageFile="~/TV/MasterPage4.master" AutoEventWireup="true" CodeFile="ViewChannels.aspx.cs" Inherits="ViewChannels" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
     <table style=" border-style: double; border-color: #003300; width:650px; border-top-width: thin; border-right-width: thin; border-bottom-width: thin; border-left-width: thin;" align="center" >
         
             <tr><td align="center"><h1>View Channles</h1></td></tr>
                  <tr><td>
        <asp:Label ID="lblException" runat="server" Text="Label" Visible="false"></asp:Label>
      </td></tr>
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
                  <asp:TemplateField HeaderText="Channel Name"  HeaderStyle-Width="250px" ><ItemStyle  HorizontalAlign="Center" />
                      
            <ItemTemplate> <asp:Label ID="Label1" runat="server" Text='<%# Bind("Channel_Id") %>' Visible="false"></asp:Label></ItemTemplate>
                        <ItemTemplate> <asp:Label ID="Label1" runat="server" Text='<%# Bind("ChannelName") %>' ></asp:Label></ItemTemplate>
                           </asp:TemplateField>
                 <asp:TemplateField HeaderText="Channel Category"  HeaderStyle-Width="250px" ><ItemStyle  HorizontalAlign="Center" />
            <ItemTemplate> <asp:Label ID="Label1" runat="server" Text='<%# Bind("ChannelCategory") %>' ></asp:Label></ItemTemplate>
  
            </asp:TemplateField>
                  <asp:TemplateField HeaderText="HD"  HeaderStyle-Width="250px"><ItemStyle  HorizontalAlign="Center" />
            <ItemTemplate><asp:CheckBox ID="CheckBox3" runat="server"  Checked='<%# Eval("HD") %>' Enabled="false" Width="100px"/></ItemTemplate>

            </asp:TemplateField>
              
                
                  
               </Columns>
              <PagerSettings FirstPageText="First" LastPageText="Last" Mode="NextPreviousFirstLast" NextPageText="Next" PreviousPageText="Previous" />
    </asp:GridView>
     </td></tr></table>
</asp:Content>


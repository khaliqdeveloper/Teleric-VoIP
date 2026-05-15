<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage4.master" AutoEventWireup="true" CodeFile="ViewPackages.aspx.cs" Inherits="ViewPackages" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
      <table style="width: 1000px;  margin-left: 159px; ">
         <tr><td><h1 style="text-align: center">View Availabe Packages </h1></td></tr>
         <tr><td style="text-align: left"><asp:Label ID="Label20" runat="Server" Text="Total Records :" ></asp:Label><asp:Label ID="lblRecCount" runat="server" ></asp:Label>
         <asp:Label ID="lblException1" runat="server" ForeColor="Red" Visible="False"></asp:Label>
         </td>
            </tr>
      <tr><td>
     <div style="  width: 970px;  overflow:auto;" >
         
    <asp:GridView ID="GridView1" runat="server" DataKeyNames="PackageId" Width="1000px" AutoGenerateColumns="False" PageSize="15"  AllowPaging="True"  CellPadding="1"  CellSpacing="1"  OnPageIndexChanging="GridView1_PageIndexChanging"   >
        <AlternatingRowStyle BackColor="#99CCFF"   />
        <HeaderStyle BackColor="#0066CC" ForeColor="White" Font-Overline="False" />
            <FooterStyle BackColor="#0066CC" Font-Bold="True" ForeColor="White" />
           <PagerStyle BackColor="#0066CC" ForeColor="White" HorizontalAlign="Center" />
           <Columns>
                  <asp:TemplateField HeaderText="Package Type" >
                        <ItemTemplate><asp:Label ID="Label1" runat="server" Text='<%#Eval("PackageId")%>'  Visible="false"></asp:Label></ItemTemplate>
            <ItemTemplate><asp:Label ID="Label1" runat="server" Text='<%#Eval("PackageType")%>' Width="120"></asp:Label></ItemTemplate>
                           </asp:TemplateField>
                 <asp:TemplateField HeaderText="Package Name" >
            <ItemTemplate><asp:Label ID="Label2" runat="server" Text='<%#Eval("PackageName")%>' Width="200"></asp:Label></ItemTemplate>
  
            </asp:TemplateField>
                  <asp:TemplateField HeaderText="Perodicity" ><ItemStyle  HorizontalAlign="Center" />
            <ItemTemplate><asp:Label ID="Label3" runat="server" Text='<%#Eval("Periodicity")%>' Width="20"></asp:Label></ItemTemplate>

            </asp:TemplateField>
               <asp:TemplateField HeaderText="Price $" ><ItemStyle  HorizontalAlign="right" />
            <ItemTemplate><asp:Label ID="Label4" runat="server" Text='<%#Eval("Price", "{0:,0.00}")%>' Width="80"   ></asp:Label></ItemTemplate>

            </asp:TemplateField>
             

                    <asp:TemplateField HeaderText="Package Detail" >
            <ItemTemplate><asp:Label ID="Label6" runat="server" Text='<%#Eval("PackageDetail")%>' Width="120"></asp:Label></ItemTemplate>
                 
            </asp:TemplateField>

                  
               </Columns>
              <PagerSettings FirstPageText="First" LastPageText="Last" Mode="NextPreviousFirstLast" NextPageText="Next" PreviousPageText="Previous" />
    </asp:GridView>
        </div>  </td></tr> </table><br /><br /><br /><br />

</asp:Content>


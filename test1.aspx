<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="test1.aspx.cs" Inherits="test1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div>  <table style="width: 1000px;  margin-left: 159px; ">
         <tr><td><h1 style="text-align: center">View Availabe Packages </h1></td></tr>
         <tr><td style="text-align: left">
         <asp:Label ID="lblException1" runat="server" ForeColor="Red" Visible="False"></asp:Label>
         </td>
            </tr>
      <tr><td>
     <div style="  width: 970px;  overflow:auto;" >
         
    <asp:GridView ID="GridView1" runat="server" DataKeyNames="PackageId" Width="575px" AutoGenerateColumns="False" PageSize="15"  AllowPaging="True"  CellPadding="1"  CellSpacing="1"  
        onrowdeleting="GridView1_RowDeleting"   >
        <AlternatingRowStyle BackColor="#99CCFF"   />
        <HeaderStyle BackColor="#0066CC" ForeColor="White" Font-Overline="False" />
            <FooterStyle BackColor="#0066CC" Font-Bold="True" ForeColor="White" />
           <PagerStyle BackColor="#0066CC" ForeColor="White" HorizontalAlign="Center" />
           <Columns>
              
                 <asp:TemplateField HeaderText="Package Name" >
                       <ItemTemplate><asp:Label ID="Label1" runat="server" Text='<%#Eval("PackageId")%>'  Visible="false"></asp:Label></ItemTemplate>
            <ItemTemplate><asp:Label ID="Label2" runat="server" Text='<%#Eval("PackageName")%>' Width="200"></asp:Label></ItemTemplate>
  
            </asp:TemplateField>
                    <asp:TemplateField HeaderText="Package Detail" >
                       
            <ItemTemplate><asp:Label ID="Labe3" runat="server" Text='<%#Eval("PackageDetail")%>' Width="200"></asp:Label></ItemTemplate>
  
            </asp:TemplateField>
               
               <asp:TemplateField HeaderText="Price $" ><ItemStyle  HorizontalAlign="right" />
            <ItemTemplate><asp:Label ID="Label4" runat="server" Text='<%#Eval("Price", "{0:,0.00}")%>' Width="80"   ></asp:Label></ItemTemplate>
                   <FooterTemplate>
Total:
</FooterTemplate>
            </asp:TemplateField>
                 <asp:TemplateField HeaderText="Total" >
<FooterTemplate>
<asp:Label ID="lbl_total" runat="server" Font-Bold="True"></asp:Label>
</FooterTemplate>
<ItemTemplate>
  <asp:Label ID="lbltotal" runat="server" Text='<% #Eval("Total") %>' Visible="false"></asp:Label>
$ <%# Eval("Total") %>/-
</ItemTemplate>
</asp:TemplateField>
           <asp:TemplateField>
<ItemTemplate>
<asp:LinkButton ID="LinkButton3" runat="server" CommandName="delete">Delete</asp:LinkButton> 
</ItemTemplate>
</asp:TemplateField>
                  
               </Columns>
              <PagerSettings FirstPageText="First" LastPageText="Last" Mode="NextPreviousFirstLast" NextPageText="Next" PreviousPageText="Previous" />
    </asp:GridView>
        </div> <asp:Label ID="lbl_total" runat="server" ForeColor="#CC0000" Visible="False"></asp:Label>
 </td></tr> </table><br /><br /><br /><br />
        <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/AllDeals.aspx">Back</asp:HyperLink>
</asp:Content>


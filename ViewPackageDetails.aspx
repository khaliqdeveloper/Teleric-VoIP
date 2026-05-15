<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage4.master" AutoEventWireup="true" CodeFile="ViewPackageDetails.aspx.cs" Inherits="ViewPackageDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
       <table style="width: 1020px; margin-left: 159px; ">
         <tr><td><h1 style="text-align: center">View Packages Details</h1></td></tr>
         <tr><td style="text-align: left"><asp:Label ID="Label20" runat="Server" Text="Total Records :" ></asp:Label><asp:Label ID="lblRecCount" runat="server" ></asp:Label>
         <asp:Label ID="lblException1" runat="server" ForeColor="Red" Visible="False"></asp:Label>
         </td>
            </tr>
      <tr><td>
     <div style="  width: 1020px; overflow:auto;" >
         
    <asp:GridView ID="GridView1" runat="server" DataKeyNames="id" Width="575px" AutoGenerateColumns="False" PageSize="10"  AllowPaging="True"   OnPageIndexChanging="GridView1_PageIndexChanging"  >
        <AlternatingRowStyle BackColor="#99CCFF"   />
          <HeaderStyle BackColor="#0066CC" ForeColor="White" Font-Overline="False" />
            <FooterStyle BackColor="#0066CC" Font-Bold="True" ForeColor="White" />
           <PagerStyle BackColor="#0066CC" ForeColor="White" HorizontalAlign="Center" />
           <Columns>
                  <asp:TemplateField HeaderText="Package Name" >
                        <ItemTemplate><asp:Label ID="Label1" runat="server" Text='<%#Eval("id")%>'  Visible="false"></asp:Label></ItemTemplate>
                        <ItemTemplate><asp:Label ID="Label1" runat="server" Text='<%#Eval("PackageId")%>'  Visible="false"></asp:Label></ItemTemplate>
            <ItemTemplate><asp:Label ID="Label1" runat="server" Text='<%#Eval("PackageName")%>' Width="200"></asp:Label></ItemTemplate>
                           </asp:TemplateField>
                 <asp:TemplateField HeaderText="Data Usage" >
            <ItemTemplate><asp:Label ID="Label2" runat="server" Text='<%#Eval("Datausage")%>' Width="200"></asp:Label></ItemTemplate>
  
            </asp:TemplateField>
                  <asp:TemplateField HeaderText="Connections" >
            <ItemTemplate><asp:Label ID="Label3" runat="server" Text='<%#Eval("Connections")%>' Width="200"></asp:Label></ItemTemplate>

            </asp:TemplateField>
               <asp:TemplateField HeaderText="Contract" >
            <ItemTemplate><asp:Label ID="Label4" runat="server" Text='<%#Eval("Contract")%>' Width="200"   ></asp:Label></ItemTemplate>

            </asp:TemplateField>
                  <asp:TemplateField HeaderText="Installation" >
            <ItemTemplate><asp:Label ID="Label4" runat="server" Text='<%#Eval("Installation")%>' Width="200"   ></asp:Label></ItemTemplate>

            </asp:TemplateField>
        
                <%--   <asp:TemplateField HeaderText="Other Info" >
            <ItemTemplate><asp:Label ID="Label4" runat="server" Text='<%#Eval("PackageInfo")%>' Width="500"   ></asp:Label></ItemTemplate>

            </asp:TemplateField>--%>
                  
               </Columns>
           <PagerSettings FirstPageText="First" LastPageText="Last" Mode="NextPreviousFirstLast" NextPageText="Next" PreviousPageText="Previous" />
    </asp:GridView>
        </div>  </td></tr> </table><br /><br /><br /><br />
</asp:Content>


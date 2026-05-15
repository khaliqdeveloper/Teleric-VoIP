<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage4.master" AutoEventWireup="true" CodeFile="ViewAdmin.aspx.cs" Inherits="ViewAdmin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table style="width: 1000px; margin-left: 199px; ">
         <tr><td><h1 style="text-align: center">View Admin</h1></td></tr>
         <tr><td style="text-align: left"><asp:Label ID="Label20" runat="Server" Text="Total Records :" ></asp:Label><asp:Label ID="lblRecCount" runat="server" ></asp:Label>
         <asp:Label ID="lblException1" runat="server" ForeColor="Red" Visible="False"></asp:Label>
         </td>
            </tr>
      <tr><td>
     <div style="  width: 1000px; overflow:auto;" >
         
    <asp:GridView ID="GridView1" runat="server" DataKeyNames="id" Width="575px" AutoGenerateColumns="False" PageSize="15"   AllowPaging="true"   OnPageIndexChanging="GridView1_PageIndexChanging"  >
        <AlternatingRowStyle BackColor="#99CCFF"   />
        <HeaderStyle BackColor="#0066CC" ForeColor="White" Font-Overline="False" />
           <FooterStyle BackColor="#0066CC" Font-Bold="True" ForeColor="White" />
           <PagerStyle BackColor="#0066CC" ForeColor="White" HorizontalAlign="Center" />
           <Columns>
                  <asp:TemplateField HeaderText="User Name" >
                        <ItemTemplate><asp:Label ID="Label1" runat="server" Text='<%#Eval("id")%>'  Visible="false"></asp:Label></ItemTemplate>
            <ItemTemplate><asp:Label ID="Label1" runat="server" Text='<%#Eval("loginid")%>' Width="100"></asp:Label></ItemTemplate>
                           </asp:TemplateField>
                 <asp:TemplateField HeaderText="Password" >
            <ItemTemplate><asp:Label ID="Label1" runat="server" Text='<%#Eval("password")%>' Width="100"></asp:Label></ItemTemplate>
  
            </asp:TemplateField>
                  <asp:TemplateField HeaderText="First Name" >
            <ItemTemplate><asp:Label ID="Label1" runat="server" Text='<%#Eval("FName")%>' Width="100"></asp:Label></ItemTemplate>

            </asp:TemplateField>
               <asp:TemplateField HeaderText="Last Name" >
            <ItemTemplate><asp:Label ID="Label1" runat="server" Text='<%#Eval("LName")%>' Width="100"></asp:Label></ItemTemplate>

            </asp:TemplateField>
                <asp:TemplateField HeaderText="Email" >
            <ItemTemplate><asp:Label ID="Label1" runat="server" Text='<%#Eval("Email")%>' Width="180"></asp:Label></ItemTemplate>
                
            </asp:TemplateField>
                 <asp:TemplateField HeaderText="Phone" >
            <ItemTemplate><asp:Label ID="Label1" runat="server" Text='<%#Eval("Lphone")%>' Width="120"></asp:Label></ItemTemplate>
                 
            </asp:TemplateField>
                   <asp:TemplateField HeaderText="Mobile" >
            <ItemTemplate><asp:Label ID="Label1" runat="server" Text='<%#Eval("Mobile")%>' Width="90"></asp:Label></ItemTemplate>
                 
            </asp:TemplateField>
              
                   <asp:TemplateField HeaderText="Address" >
            <ItemTemplate><asp:Label ID="Label1" runat="server" Text='<%#Eval("Address")%>' Width="200"></asp:Label></ItemTemplate>
                 
            </asp:TemplateField>
               </Columns>
            <PagerSettings FirstPageText="First" LastPageText="Last" NextPageText="Next" PreviousPageText="Previous" Mode="NextPreviousFirstLast" />
    </asp:GridView>
        </div>  </td></tr> </table><br /><br /><br /><br />
</asp:Content>


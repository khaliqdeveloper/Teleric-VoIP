<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage4.master" AutoEventWireup="true" CodeFile="EditDeleteAdmin.aspx.cs" Inherits="EditDeleteAdmin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
       <table style="width: 1150px; margin-left: 150px; ">
         <tr><td><h1 style="text-align: center">View Admin</h1></td></tr>
         <tr><td style="text-align: left"><asp:Label ID="Label20" runat="Server" Text="Total Records :" ></asp:Label><asp:Label ID="lblRecCount" runat="server" ></asp:Label>
         <asp:Label ID="lblException1" runat="server" ForeColor="Red" Visible="False"></asp:Label>
         </td>
            </tr>
      <tr><td>
     <div style="  width: 1150px; overflow:auto;" >
         
    <asp:GridView ID="GridView1" runat="server" DataKeyNames="id" Width="575px" AutoGenerateColumns="False" PageSize="15"     AllowPaging="true" OnRowCancelingEdit="GridView1_RowCancelingEdit" 
                      OnRowDeleting="GridView1_RowDeleting" OnRowEditing="GridView1_RowEditing" 
                      OnRowUpdating="GridView1_RowUpdating"     OnPageIndexChanging="GridView1_PageIndexChanging" >
        <AlternatingRowStyle BackColor="#99CCFF"   />
        <HeaderStyle BackColor="#0066CC" ForeColor="White"  />
           <FooterStyle BackColor="#0066CC" Font-Bold="True" ForeColor="White" />
           <PagerStyle BackColor="#0066CC" ForeColor="White" HorizontalAlign="Center" />
           <Columns>
                <asp:CommandField HeaderText="Edit" ShowEditButton="True"   ItemStyle-ForeColor="Red" ></asp:CommandField>
               <asp:TemplateField HeaderText="Delete">
             <ItemTemplate>
            <asp:LinkButton ID="LinkButton1" runat="server" OnClientClick="return confirm('Record will be permanently deleted');" CommandName="Delete"   ForeColor="Red">Delete </asp:LinkButton>
            </ItemTemplate>
             </asp:TemplateField>
                  <asp:TemplateField HeaderText="User Name" >
                        <ItemTemplate><asp:Label ID="Label1" runat="server" Text='<%#Eval("id")%>'  Visible="false"></asp:Label></ItemTemplate>
            <ItemTemplate><asp:Label ID="Label1" runat="server" Text='<%#Eval("loginid")%>' Width="100"></asp:Label></ItemTemplate>
                           <EditItemTemplate ><asp:TextBox ID="txtloginid" runat="server" Text='<%#Eval("loginid") %>' Width="100"  ReadOnly="true"></asp:TextBox></EditItemTemplate>
                           </asp:TemplateField>
                 <asp:TemplateField HeaderText="Password" >
            <ItemTemplate><asp:Label ID="Label2" runat="server" Text='<%#Eval("password")%>' Width="100"></asp:Label></ItemTemplate>
                         <EditItemTemplate ><asp:TextBox ID="txtpassword" runat="server" Text='<%#Eval("password") %>' Width="100"  ></asp:TextBox></EditItemTemplate>
  
            </asp:TemplateField>
                  <asp:TemplateField HeaderText="First Name" >
            <ItemTemplate><asp:Label ID="Label3" runat="server" Text='<%#Eval("FName")%>' Width="100"></asp:Label></ItemTemplate>
         <EditItemTemplate ><asp:TextBox ID="txtfname" runat="server" Text='<%#Eval("FName") %>' Width="100"  ></asp:TextBox></EditItemTemplate>
            </asp:TemplateField>
               <asp:TemplateField HeaderText="Last Name" >
            <ItemTemplate><asp:Label ID="Label4" runat="server" Text='<%#Eval("LName")%>' Width="100"></asp:Label></ItemTemplate>
        <EditItemTemplate ><asp:TextBox ID="txtlname" runat="server" Text='<%#Eval("LName") %>' Width="100"  ></asp:TextBox></EditItemTemplate>
            </asp:TemplateField>
                <asp:TemplateField HeaderText="Email" >
            <ItemTemplate><asp:Label ID="Label5" runat="server" Text='<%#Eval("Email")%>' Width="180"></asp:Label></ItemTemplate>
                 <EditItemTemplate ><asp:TextBox ID="txtemail" runat="server" Text='<%#Eval("Email") %>' Width="180"  ></asp:TextBox></EditItemTemplate>
            </asp:TemplateField>
                 <asp:TemplateField HeaderText="Phone" >
            <ItemTemplate><asp:Label ID="Label1" runat="server" Text='<%#Eval("Lphone")%>' Width="120"></asp:Label></ItemTemplate>
                         <EditItemTemplate ><asp:TextBox ID="txtphone" runat="server" Text='<%#Eval("Lphone") %>' Width="120"  ></asp:TextBox></EditItemTemplate>
                 
            </asp:TemplateField>
                   <asp:TemplateField HeaderText="Mobile" >
            <ItemTemplate><asp:Label ID="Label6" runat="server" Text='<%#Eval("Mobile")%>' Width="90"></asp:Label></ItemTemplate>
                 <EditItemTemplate ><asp:TextBox ID="txtmobile" runat="server" Text='<%#Eval("Mobile") %>' Width="90"  ></asp:TextBox></EditItemTemplate> 
            </asp:TemplateField>
              
                   <asp:TemplateField HeaderText="Address" >
            <ItemTemplate><asp:Label ID="Label7" runat="server" Text='<%#Eval("Address")%>' Width="200"></asp:Label></ItemTemplate>
                  <EditItemTemplate ><asp:TextBox ID="txtaddress" runat="server" Text='<%#Eval("Address") %>' Width="200"  ></asp:TextBox></EditItemTemplate> 
            </asp:TemplateField>
               </Columns>
            <PagerSettings FirstPageText="First" LastPageText="Last" NextPageText="Next" PreviousPageText="Previous" Mode="NextPreviousFirstLast" />
    </asp:GridView>
        </div>  </td></tr> </table><br /><br /><br /><br />
</asp:Content>


<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage4.master" AutoEventWireup="true" CodeFile="EditDeleteAddress.aspx.cs" Inherits="EditDeleteAddress" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
       <table style="width: 950px; margin-left: 199px; ">
         <tr><td><h1 style="text-align: center">Edit / Delete Fiber Locations</h1></td></tr>
         <tr><td style="text-align: left"><asp:Label ID="Label20" runat="Server" Text="Total Records :" ></asp:Label><asp:Label ID="lblRecCount" runat="server" ></asp:Label>
         <asp:Label ID="lblException1" runat="server" ForeColor="Red" Visible="False"></asp:Label>
         </td>
            </tr>
      <tr><td>
     <div style="  width: 970px; overflow:auto;" >
         
    <asp:GridView ID="GridView1" runat="server" DataKeyNames="id" Width="575px" AutoGenerateColumns="False" PageSize="15" 
                      OnRowCancelingEdit="GridView1_RowCancelingEdit"  AllowPaging="true"
                      OnRowDeleting="GridView1_RowDeleting" OnRowEditing="GridView1_RowEditing" 
                      OnRowUpdating="GridView1_RowUpdating"     OnPageIndexChanging="GridView1_PageIndexChanging"  >
        <AlternatingRowStyle BackColor="#99CCFF"   />
        <HeaderStyle BackColor="#0066FF" ForeColor="White" />
          <FooterStyle BackColor="#0066CC" Font-Bold="True" ForeColor="White" />
           <PagerStyle BackColor="#0066CC" ForeColor="White" HorizontalAlign="Center" />
           <Columns>
                       <asp:CommandField HeaderText="Edit" ShowEditButton="True"   ItemStyle-ForeColor="Red" ></asp:CommandField>
               <asp:TemplateField HeaderText="Delete">
             <ItemTemplate>
            <asp:LinkButton ID="LinkButton1" runat="server" OnClientClick="return confirm('Record will be permanently deleted');" CommandName="Delete"   ForeColor="Red">Delete </asp:LinkButton>
            </ItemTemplate>
             </asp:TemplateField>

                  <asp:TemplateField HeaderText="Structure Name" >
                        <ItemTemplate><asp:Label ID="Label1" runat="server" Text='<%#Eval("id")%>'  Visible="false"></asp:Label></ItemTemplate>
            <ItemTemplate><asp:Label ID="Label1" runat="server" Text='<%#Eval("StructureName")%>' Width="200"></asp:Label></ItemTemplate>
                             <EditItemTemplate ><asp:TextBox ID="txtstructname" runat="server" Text='<%#Eval("StructureName") %>' Width="200" ></asp:TextBox></EditItemTemplate> 
                           </asp:TemplateField>
                 <asp:TemplateField HeaderText="Unit" >
            <ItemTemplate><asp:Label ID="Label2" runat="server" Text='<%#Eval("Unit")%>' Width="100"></asp:Label></ItemTemplate>
  <EditItemTemplate ><asp:TextBox ID="txtunit" runat="server" Text='<%#Eval("Unit") %>' Width="100" ></asp:TextBox></EditItemTemplate> 
            </asp:TemplateField>
                  <asp:TemplateField HeaderText="Street" >
            <ItemTemplate><asp:Label ID="Label3" runat="server" Text='<%#Eval("Street")%>' Width="100"></asp:Label></ItemTemplate>
                      <EditItemTemplate ><asp:TextBox ID="txtstreet" runat="server" Text='<%#Eval("Street") %>' Width="100" ></asp:TextBox></EditItemTemplate> 

            </asp:TemplateField>
               <asp:TemplateField HeaderText="City" >
            <ItemTemplate><asp:Label ID="Label4" runat="server" Text='<%#Eval("City")%>' Width="150"></asp:Label></ItemTemplate>
                       <EditItemTemplate ><asp:TextBox ID="txtcity" runat="server" Text='<%#Eval("City") %>' Width="150" ></asp:TextBox></EditItemTemplate> 

            </asp:TemplateField>
                <asp:TemplateField HeaderText="State" >
            <ItemTemplate><asp:Label ID="Label5" runat="server" Text='<%#Eval("State")%>' Width="150"></asp:Label></ItemTemplate>
                 <EditItemTemplate ><asp:TextBox ID="txtstate" runat="server" Text='<%#Eval("State") %>' Width="150" ></asp:TextBox></EditItemTemplate>   
            </asp:TemplateField>
                 <asp:TemplateField HeaderText="Zip" >
            <ItemTemplate><asp:Label ID="Label6" runat="server" Text='<%#Eval("Zip")%>' Width="80"></asp:Label></ItemTemplate>
                      <EditItemTemplate ><asp:TextBox ID="txtzip" runat="server" Text='<%#Eval("Zip") %>' Width="80" ></asp:TextBox></EditItemTemplate>   
                 
            </asp:TemplateField>
               </Columns>
         <PagerSettings FirstPageText="First" LastPageText="Last" Mode="NextPreviousFirstLast" NextPageText="Next" PreviousPageText="Previous" />
    </asp:GridView>
        </div>  </td></tr> </table> <br /><br /><br /><br />
</asp:Content>


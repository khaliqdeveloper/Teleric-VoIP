<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage4.master" AutoEventWireup="true" CodeFile="EditDeletePackageDetails.aspx.cs" Inherits="EditDeletePackageDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
       <table style="width: 1150px; margin-left: 100px; ">
         <tr><td><h1 style="text-align: center">Edit / Delete Packages Details</h1></td></tr>
         <tr><td style="text-align: left"><asp:Label ID="Label20" runat="Server" Text="Total Records :" ></asp:Label><asp:Label ID="lblRecCount" runat="server" ></asp:Label>
         <asp:Label ID="lblException1" runat="server" ForeColor="Red" Visible="False"></asp:Label>
         </td>
            </tr>
      <tr><td>
     <div style="  width: 1150px; overflow:auto;" >
         
    <asp:GridView ID="GridView1" runat="server" DataKeyNames="id" Width="575px" AutoGenerateColumns="False" PageSize="15"    AllowPaging="true"
                OnRowCancelingEdit="GridView1_RowCancelingEdit"  
                      OnRowDeleting="GridView1_RowDeleting" OnRowEditing="GridView1_RowEditing" 
                      OnRowUpdating="GridView1_RowUpdating"     OnPageIndexChanging="GridView1_PageIndexChanging"   >
        <AlternatingRowStyle BackColor="#99CCFF"   />
        <HeaderStyle BackColor="#0066CC" ForeColor="White" Font-Overline="False" />
           <FooterStyle BackColor="#0066CC" Font-Bold="True" ForeColor="White" />
           <PagerStyle BackColor="#0066CC" ForeColor="White" HorizontalAlign="Center" />
           <Columns>
                 <asp:CommandField HeaderText="Edit" ShowEditButton="True"   ItemStyle-ForeColor="Red" ></asp:CommandField>
               <asp:TemplateField HeaderText="Delete">
             <ItemTemplate>
            <asp:LinkButton ID="LinkButton1" runat="server" OnClientClick="return confirm('Record will be permanently deleted');" CommandName="Delete"   ForeColor="Red">Delete </asp:LinkButton>
            </ItemTemplate>
             </asp:TemplateField>
                  <asp:TemplateField HeaderText="Package Name" >
                        <ItemTemplate><asp:Label ID="Labelid" runat="server" Text='<%#Eval("id")%>'  Visible="false"></asp:Label></ItemTemplate>
                        <ItemTemplate><asp:Label ID="Labelpackageid" runat="server" Text='<%#Eval("PackageId")%>'  Visible="false"></asp:Label></ItemTemplate>
            <ItemTemplate><asp:Label ID="Label1" runat="server" Text='<%#Eval("PackageName")%>' Width="200"></asp:Label></ItemTemplate>
                     <EditItemTemplate ><asp:TextBox ID="txtPackagename" runat="server" Text='<%#Eval("PackageName") %>'  Width="200" ReadOnly="true"></asp:TextBox></EditItemTemplate>

                           </asp:TemplateField>
                 <asp:TemplateField HeaderText="Data Usage" >
            <ItemTemplate><asp:Label ID="Label2" runat="server" Text='<%#Eval("Datausage")%>' Width="200"></asp:Label></ItemTemplate>
                      <EditItemTemplate ><asp:TextBox ID="txtDatausage" runat="server" Text='<%#Eval("Datausage") %>' Width="200" ></asp:TextBox>  </EditItemTemplate >
  
            </asp:TemplateField>
                  <asp:TemplateField HeaderText="Connections" >
            <ItemTemplate><asp:Label ID="Label3" runat="server" Text='<%#Eval("Connections")%>' Width="200"></asp:Label></ItemTemplate>
                        <EditItemTemplate ><asp:TextBox ID="txtConnections" runat="server" Text='<%#Eval("Connections") %>' Width="200" ></asp:TextBox></EditItemTemplate>

            </asp:TemplateField>
               <asp:TemplateField HeaderText="Contract" >
            <ItemTemplate><asp:Label ID="Label4" runat="server" Text='<%#Eval("Contract")%>' Width="200"   ></asp:Label></ItemTemplate>
                   <EditItemTemplate ><asp:TextBox ID="txtContract" runat="server" Text='<%#Eval("Contract") %>' Width="200" ></asp:TextBox></EditItemTemplate>

            </asp:TemplateField>
                  <asp:TemplateField HeaderText="Installation" >
            <ItemTemplate><asp:Label ID="Labe5" runat="server" Text='<%#Eval("Installation")%>' Width="200"   ></asp:Label></ItemTemplate>
                         <EditItemTemplate ><asp:TextBox ID="txtInstallation" runat="server" Text='<%#Eval("Installation") %>' Width="200" ></asp:TextBox></EditItemTemplate>

            </asp:TemplateField>
        

                  
               </Columns>
            <PagerSettings FirstPageText="First" LastPageText="Last" NextPageText="Next" PreviousPageText="Previous" Mode="NextPreviousFirstLast" />
    </asp:GridView>
        </div>  </td></tr> </table><br /><br /><br /><br />
</asp:Content>


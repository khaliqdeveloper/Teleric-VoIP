<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage4.master" AutoEventWireup="true" CodeFile="EditDeleteFaq.aspx.cs" Inherits="EditDeleteFaq" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
     <table style="width: 1020px; margin-left: 159px; ">
         <tr><td><h1 style="text-align: center">Edit / Delete FAQ</h1></td></tr>
         <tr><td style="text-align: left"><asp:Label ID="Label20" runat="Server" Text="Total Records :" ></asp:Label><asp:Label ID="lblRecCount" runat="server" ></asp:Label>
         <asp:Label ID="lblException1" runat="server" ForeColor="Red" Visible="False"></asp:Label>
         </td>
            </tr>
      <tr><td>
     <div style="  width: 1020px; overflow:auto;" >
         
    <asp:GridView ID="GridView1" runat="server" DataKeyNames="FaqId" Width="575px" AutoGenerateColumns="False" PageSize="15"      AllowPaging="true"        OnRowCancelingEdit="GridView1_RowCancelingEdit" 
                      OnRowDeleting="GridView1_RowDeleting" OnRowEditing="GridView1_RowEditing" 
                      OnRowUpdating="GridView1_RowUpdating"     OnPageIndexChanging="GridView1_PageIndexChanging"  FooterStyle-HorizontalAlign="Center">   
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
                  <asp:TemplateField HeaderText="City Name" >
                        <ItemTemplate><asp:Label ID="Label1" runat="server" Text='<%#Eval("FaqId")%>'  Visible="false"></asp:Label></ItemTemplate>
                      
            <ItemTemplate><asp:Label ID="Label1" runat="server" Text='<%#Eval("CityName")%>' Width="200"></asp:Label></ItemTemplate>
                         <EditItemTemplate ><asp:TextBox ID="txtcity" runat="server" Text='<%#Eval("CityName") %>' Width="200" ></asp:TextBox></EditItemTemplate> 
                           </asp:TemplateField>
                 <asp:TemplateField HeaderText="Question" >
            <ItemTemplate><asp:Label ID="Label2" runat="server" Text='<%#Eval("Question")%>' Width="250"></asp:Label></ItemTemplate>
                            <EditItemTemplate ><asp:TextBox ID="txtquestion" runat="server" Text='<%#Eval("Question") %>' Width="250" ></asp:TextBox></EditItemTemplate> 
  
            </asp:TemplateField>
                  <asp:TemplateField HeaderText="Answer" >
            <ItemTemplate><asp:Label ID="Label3" runat="server" Text='<%#Eval("Answer")%>' Width="350"></asp:Label></ItemTemplate>
                             <EditItemTemplate ><asp:TextBox ID="txtanswer" runat="server" Text='<%#Eval("Answer") %>' Width="350" ></asp:TextBox></EditItemTemplate> 

            </asp:TemplateField>
          
        

                  
               </Columns>
            <PagerSettings FirstPageText="First" LastPageText="Last" Mode="NextPreviousFirstLast" NextPageText="Next" PreviousPageText="Previous" />
    </asp:GridView>
        </div>  </td></tr> </table><br /><br /><br /><br />
</asp:Content>


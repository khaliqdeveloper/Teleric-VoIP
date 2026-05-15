<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.master" AutoEventWireup="true" CodeFile="IOTContactDetails.aspx.cs" Inherits="Admin_IOTContactDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
      <div class="container">
          <div class="row">
                            <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                                <div class="row">
     <table class= "table-responsive">
         <tr><td><h1 style="text-align: center">View IOT Contact Details</h1></td></tr>
         <tr><td style="text-align: left"><asp:Label ID="Label20" runat="Server" Text="Total Records :" ></asp:Label><asp:Label ID="lblRecCount" runat="server" ></asp:Label>
         <asp:Label ID="lblException1" runat="server" ForeColor="Red" Visible="False"></asp:Label>
         </td>
            </tr>
      <tr><td>
     <div   >
         
    <asp:GridView ID="GridView1" runat="server" DataKeyNames="id"  AutoGenerateColumns="False" PageSize="15" 
                     AllowPaging="true"  OnPageIndexChanging="GridView1_PageIndexChanging"    >
        <AlternatingRowStyle BackColor="#99CCFF"   />
        <HeaderStyle BackColor="#0066FF" ForeColor="White" />
          <FooterStyle BackColor="#0066CC" Font-Bold="True" ForeColor="White" />
           <PagerStyle BackColor="#0066CC" ForeColor="White" HorizontalAlign="Center" />
           <Columns>
                       

                  <asp:TemplateField HeaderText=" Name"  >
                       
            <ItemTemplate><asp:Label ID="Label1" runat="server" Text='<%#Eval("Name")%>'  ></asp:Label></ItemTemplate>
                            
                           </asp:TemplateField>
                 <asp:TemplateField HeaderText="Email" >
            <ItemTemplate><asp:Label ID="Label2" runat="server" Text='<%#Eval("Email")%>' ></asp:Label></ItemTemplate>
  
            </asp:TemplateField>
                  <asp:TemplateField HeaderText="Subject" >
            <ItemTemplate><asp:Label ID="Label3" runat="server" Text='<%#Eval("Subject")%>' ></asp:Label></ItemTemplate>
                      

            </asp:TemplateField>
               <asp:TemplateField HeaderText="Message" >
            <ItemTemplate><asp:Label ID="Label4" runat="server" Text='<%#Eval("Message")%>' ></asp:Label></ItemTemplate>
                      
            </asp:TemplateField>
               
               </Columns>
         <PagerSettings FirstPageText="First" LastPageText="Last" Mode="NextPreviousFirstLast" NextPageText="Next" PreviousPageText="Previous" />
    </asp:GridView>
        </div>  </td></tr> </table> <br /><br /><br /><br />

</div></div></div></div>
</asp:Content>


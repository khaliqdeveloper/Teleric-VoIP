<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.master" AutoEventWireup="true" CodeFile="TVPackges.aspx.cs" Inherits="Admin_TVPackges" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div>
          <table style=" width:700px" align="center" >
             <tr><td align="center"><h1>TV Packages </h1></td></tr>
             <tr><td><asp:GridView ID="GridView1" runat="server"  AutoGenerateColumns="False"  PageSize="10"  AllowPaging="true"   OnPageIndexChanging="GridView1_PageIndexChanging" >
                   
                     <HeaderStyle BackColor="#006699" ForeColor="White" HorizontalAlign="Center" /> <PagerStyle  HorizontalAlign="Center" />
                   <Columns>
                  

                  <asp:TemplateField HeaderText="PackageName" >
                     
            <ItemTemplate><asp:Label ID="Label1" runat="server" Text='<%#Eval("PackageName")%>' Width="200"></asp:Label></ItemTemplate>
                            
                           </asp:TemplateField>
                
                  <asp:TemplateField HeaderText="Price" >
            <ItemTemplate><asp:Label ID="Label3" runat="server" Text='<%#Eval("PackageAmount", "{0:,00}")%>' Width="80"></asp:Label></ItemTemplate>
                 

            </asp:TemplateField>
             
                          
               </Columns>


                     </asp:GridView></td></tr>







         </table>

     <table style=" width:747px" align="center" >
        <tr><td colspan="3"> <h1>Add Packages</h1></td></tr>

      
        <tr><td colspan="3">
        <asp:Label ID="lblException" runat="server" Text="lblException" ForeColor="Red" Visible="false"></asp:Label> <asp:Label ID="lblError" runat="server" Visible="False" ForeColor="Red"></asp:Label></td></tr>
       
        <tr><td class="auto-style1" >
           <asp:Label ID="Label3" runat="server"  Text=" Package Name :"></asp:Label></td><td >
           <asp:TextBox ID="txtPackageName" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ><asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="PackageName Required" ControlToValidate="txtPackageName" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator></td></tr>
         
       
         <tr><td class="auto-style1" ><asp:Label ID="Label5" runat="server"  Text=" Price"></asp:Label>
           </td><td ><asp:TextBox ID="txtPrice" runat="server"  Width="170px" MaxLength="20"  ></asp:TextBox>
            </td><td ><asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Package Amount Required" ControlToValidate="txtPrice" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator></td></tr>
         
    

         <tr><td class="auto-style1" >&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>
        <tr><td class="auto-style1" ></td><td><asp:Button ID="btnAddAdmin" runat="server" Text="Save" Width="94px" OnClick="btnAddAdmin_Click"  ValidationGroup="c1"  />
                      &nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btnUpdate" runat="server" Text="Edit" OnClick="btnEdit_Click" Width="81px" />  &nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btnDelete" runat="server" Text="Delete" OnClick="btnDelete_Click" Width="81px" />
           </td><td></td></tr>
        <tr><td class="auto-style1"  ></td><td></td><td></td></tr>
           
    </table>
    <br /><br /><br /><br />
 
    </div>

</asp:Content>


<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.master" AutoEventWireup="true" CodeFile="Internet.aspx.cs" Inherits="Admin_Internet" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
     <main class="main">
     <div>    
         <table style=" width:700px" align="center" >
             <tr><td align="center"><h1> Product Internet</h1></td></tr>
             <tr><td><asp:GridView ID="GridView1" runat="server"  AutoGenerateColumns="False" >
                   
                     <HeaderStyle BackColor="#006699" ForeColor="White" HorizontalAlign="Center" /> <PagerStyle  HorizontalAlign="Center" />
                   <Columns>
                  

                  <asp:TemplateField HeaderText="ProductName" >
                     
            <ItemTemplate><asp:Label ID="Label1" runat="server" Text='<%#Eval("Internet")%>' Width="200"></asp:Label></ItemTemplate>
                            
                           </asp:TemplateField>
                 <asp:TemplateField HeaderText="Speed" >
            <ItemTemplate><asp:Label ID="Label2" runat="server" Text='<%#Eval("Speed")%>' Width="80"></asp:Label></ItemTemplate>
  
            </asp:TemplateField>
                  <asp:TemplateField HeaderText="Price" >
            <ItemTemplate><asp:Label ID="Label3" runat="server" Text='<%#Eval("Price", "{0:,00}")%>' Width="80"></asp:Label></ItemTemplate>
                 

            </asp:TemplateField>
               <asp:TemplateField HeaderText="Description1" >
            <ItemTemplate><asp:Label ID="Label4" runat="server" Text='<%#Eval("Description1")%>' Width="150"></asp:Label></ItemTemplate>
                    
            </asp:TemplateField>
                <asp:TemplateField HeaderText="Description2" >
            <ItemTemplate><asp:Label ID="Label5" runat="server" Text='<%#Eval("Description2")%>' Width="150"></asp:Label></ItemTemplate>
              
            </asp:TemplateField>
                 <asp:TemplateField HeaderText="Description3" >
            <ItemTemplate><asp:Label ID="Label6" runat="server" Text='<%#Eval("Description3")%>' Width="150"></asp:Label></ItemTemplate>
                              </asp:TemplateField>
                          <asp:TemplateField HeaderText="Description4" >
            <ItemTemplate><asp:Label ID="Label6" runat="server" Text='<%#Eval("Description4")%>' Width="150"></asp:Label></ItemTemplate>
                  
                 
            </asp:TemplateField>
               </Columns>


                     </asp:GridView></td></tr>







         </table>
    <table style=" width:700px" align="center" >
        <tr><td colspan="3" align="center"> <h1>Add Product Internet</h1></td></tr>

      
        <tr><td colspan="3">
        <asp:Label ID="lblException" runat="server" Text="lblException" ForeColor="Red" Visible="false"></asp:Label> <asp:Label ID="lblError" runat="server" Visible="False" ForeColor="Red"></asp:Label></td></tr>
       
        <tr><td >
           <asp:Label ID="Label3" runat="server"  Text=" Product Name :"></asp:Label></td><td >
           <asp:TextBox ID="txtProductName" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ><asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="ProductName Required" ControlToValidate="txtProductName" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator></td></tr>
         
        <tr><td ><asp:Label ID="Label7" runat="server"  Text="Speed"></asp:Label></td>
          <td > <asp:TextBox ID="txtSpeed" runat="server"  Width="170px" MaxLength="50"  ></asp:TextBox>
                         </td><td ></td></tr>
         <tr><td ><asp:Label ID="Label5" runat="server"  Text=" Price"></asp:Label>
           </td><td ><asp:TextBox ID="txtPrice" runat="server"  Width="170px" MaxLength="20"  ></asp:TextBox>
            </td><td ></td></tr>
         
        <tr><td ><asp:Label ID="Label1" runat="server"  Text=" Description 1"></asp:Label>
           </td><td ><asp:TextBox ID="txtDesc1" runat="server"  Width="170px"   ></asp:TextBox>
            </td><td ></td></tr>

         <tr><td >
            <asp:Label ID="role" runat="server"  Text="Description 2:"></asp:Label></td><td >
                <asp:TextBox ID="txtDesc2" runat="server"  Width="170px"  ></asp:TextBox>
             </td><td ></td></tr>
          <tr><td >
            <asp:Label ID="Label2" runat="server"  Text="Description 4:"></asp:Label></td><td >
                <asp:TextBox ID="txtDesc3" runat="server"  Width="170px"   ></asp:TextBox>
             </td><td ></td></tr>   <tr><td >
            <asp:Label ID="Label4" runat="server"  Text="Description 2:"></asp:Label></td><td >
                <asp:TextBox ID="txtDesc4" runat="server"  Width="170px"   ></asp:TextBox>
             </td><td ></td></tr>

         <tr><td >
             &nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>
        <tr><td ></td><td><asp:Button ID="btnAddAdmin" runat="server" Text="Save" Width="94px" OnClick="btnAddAdmin_Click"  ValidationGroup="c1"  />
                      &nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btnEdit" runat="server" Text="Edit" OnClick="btnEdit_Click" Width="81px" />  &nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btnDelete" runat="server" Text="Delete" OnClick="btnDelete_Click" Width="81px" />
           </td><td></td></tr>
        <tr><td  ></td><td></td><td></td></tr>
           
    </table>
    <br /><br /><br /><br />
 
    </div>
        
  

   

    </main>

</asp:Content>


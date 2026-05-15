<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.master" AutoEventWireup="true" CodeFile="TVPhoneMaster.aspx.cs" Inherits="Admin_TVPhoneMaster" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
  <%--  <script type = "text/javascript">
        function CheckBoxCheck(sender, args) {
            if (document.getElementById("CheckBox1").checked || document.getElementById("CheckBox2").checked ) {
                args.IsValid = true;
                return;
            }
            args.IsValid = false;
        }

    </script>--%>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div>
         <table style=" width:700px" align="center" >
             <tr><td align="center"><h1> TV Phone Master Details</h1></td></tr>
               <tr><td style="text-align: left"><asp:Label ID="Label20" runat="Server" Text="Total Records :" ></asp:Label><asp:Label ID="lblRecCount" runat="server" ></asp:Label>
         <asp:Label ID="lblException1" runat="server" ForeColor="Red" Visible="False"></asp:Label>
         </td>
            </tr>
             <tr><td><asp:GridView ID="GridView1" runat="server"  AutoGenerateColumns="False" AllowPaging="true"    DataKeyNames="TVPID">
        <%--  OnRowCancelingEdit="GridView1_RowCancelingEdit" 
                      OnRowDeleting="GridView1_RowDeleting" OnRowEditing="GridView1_RowEditing" 
                      OnRowUpdating="GridView1_RowUpdating"     OnPageIndexChanging="GridView1_PageIndexChanging"--%>
                   
                     <HeaderStyle BackColor="#006699" ForeColor="White" HorizontalAlign="Center" /> <PagerStyle  HorizontalAlign="Center" />
                   <Columns>
                 <%--  <asp:CommandField HeaderText="Edit" ShowEditButton="True"   ItemStyle-ForeColor="Red" ></asp:CommandField>
               <asp:TemplateField HeaderText="Delete">
             <ItemTemplate>
            <asp:LinkButton ID="LinkButton1" runat="server" OnClientClick="return confirm('Record will be permanently deleted');" CommandName="Delete"   ForeColor="Red">Delete </asp:LinkButton>
            </ItemTemplate>
             </asp:TemplateField>--%>

                  <asp:TemplateField HeaderText="Product Name" >
                     
            <ItemTemplate><asp:Label ID="Label1" runat="server" Text='<%#Eval("ProductName")%>' Width="150"></asp:Label></ItemTemplate>
                          
                           </asp:TemplateField>
                 <asp:TemplateField HeaderText="Product Name1" >
            <ItemTemplate><asp:Label ID="Label2" runat="server" Text='<%#Eval("ProductName1")%>' Width="150"></asp:Label></ItemTemplate>
   
            </asp:TemplateField>
                       <asp:TemplateField HeaderText="Offer Details" >
            <ItemTemplate><asp:Label ID="Label2" runat="server" Text='<%#Eval("OfferDetails")%>' Width="150"></asp:Label></ItemTemplate>
   
            </asp:TemplateField>
                         <asp:CheckBoxField HeaderText="Corporate" DataField="Corporate"  ControlStyle-Width="60" >
<ControlStyle Width="60px"></ControlStyle>
                       </asp:CheckBoxField>
                  <asp:TemplateField HeaderText="Rate Corporate" >
            <ItemTemplate><asp:Label ID="Label3" runat="server" Text='<%#Eval("RateCorporate", "{0:,0.00}")%>' Width="100"></asp:Label></ItemTemplate>
                  

            </asp:TemplateField>
                <asp:TemplateField HeaderText="License Fee" >
                     
            <ItemTemplate><asp:Label ID="Label4" runat="server" Text='<%#Eval("LicenseFee", "{0:,0.00}")%>' Width="100"></asp:Label></ItemTemplate>
                          
                           </asp:TemplateField>
                        <asp:CheckBoxField HeaderText="User" DataField="Home"  ControlStyle-Width="60" >
<ControlStyle Width="60px"></ControlStyle>
                         </asp:CheckBoxField>
                 <asp:TemplateField HeaderText="Rate User" >
            <ItemTemplate><asp:Label ID="Label5" runat="server" Text='<%#Eval("RateUser", "{0:,0.00}")%>' Width="120"></asp:Label></ItemTemplate>
   
            </asp:TemplateField>
                  
              
                <asp:TemplateField HeaderText="License Fee User" >
            <ItemTemplate><asp:Label ID="Label6" runat="server" Text='<%#Eval("LicenseFeeUser" , "{0:,0.00}")%>' Width="80"></asp:Label></ItemTemplate>
                
            </asp:TemplateField>
                   
                      
                 
         
               </Columns>


                     </asp:GridView></td></tr>







         </table>
        <table style=" width:700px" align="center" >
        <tr><td colspan="3" align="center"> <h1>TV Phone Master</h1></td></tr>

      
        <tr><td colspan="3">
        <asp:Label ID="lblException" runat="server" Text="lblException" ForeColor="Red" Visible="false"></asp:Label> <asp:Label ID="lblError" runat="server" Visible="False" ForeColor="Red"></asp:Label></td></tr>
        <tr><td >
            <asp:Label ID="Label2" runat="server"  Text="Product Name :"></asp:Label></td><td >
               
                 <asp:TextBox ID="txtProductName" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ><asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Product Name Required" ControlToValidate="txtProductName" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator></td></tr>
     
         
        <tr><td ><asp:Label ID="Label6" runat="server"  Text="Product Name 1 :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtProductName1" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
          <tr><td ><asp:Label ID="Label7" runat="server"  Text="Offer Details :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtOfferDetails" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
        
            <tr><td></td><td> <asp:CheckBox ID="CheckBox1" runat="server"  AutoPostBack="true" OnCheckedChanged ="CheckBox1_CheckedChanged" Text="Corporate" /> &nbsp;&nbsp;&nbsp;<asp:CheckBox ID="CheckBox2" runat="server"  AutoPostBack="true" OnCheckedChanged ="CheckBox2_CheckedChanged" Text="User" /></td><td> <%-- <asp:CustomValidator ID="CustomValidator1" runat="server" ClientValidationFunction="CheckBoxCheck" ErrorMessage="Please check at least one" ValidationGroup="c1"></asp:CustomValidator>--%></td></tr>
            <tr><td ><asp:Label ID="Label1" runat="server"  Text="Rate Corporate :" Visible="false"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtRateCorporate" runat="server"  Width="170px" MaxLength="150" Visible="false"></asp:TextBox></td><td ></td></tr>
            <tr><td ><asp:Label ID="Label4" runat="server"  Text="License Fee :" Visible="false"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtCrpLicense" runat="server"  Width="170px" MaxLength="150" Visible="false"></asp:TextBox></td><td ></td></tr>
             <tr><td ><asp:Label ID="Label8" runat="server"  Text="Rate User :" Visible="false"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtRateUser" runat="server"  Width="170px" MaxLength="150" Visible="false"></asp:TextBox></td><td ></td></tr>
            <tr><td ><asp:Label ID="Label9" runat="server"  Text="License Fee :" Visible="false"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtUserLicense" runat="server"  Width="170px" MaxLength="150" Visible="false"></asp:TextBox></td><td ></td></tr>
           <tr><td ><asp:Label ID="Label10" runat="server"  Text="Description1 :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtdesc1" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>

         <tr><td ><asp:Label ID="Label3" runat="server"  Text="Description2 :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtdesc2" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
 <tr><td ><asp:Label ID="Label5" runat="server"  Text="Description3 :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtdesc3" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
 <tr><td ><asp:Label ID="Label11" runat="server"  Text="Description4 :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtdesc4" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
 <tr><td ><asp:Label ID="Label12" runat="server"  Text="Description5 :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtdesc5" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>




         <tr><td >&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>
        <tr><td ></td><td><asp:Button ID="btnAddAdmin" runat="server" Text="Save" Width="94px" OnClick="btnAddAdmin_Click"  ValidationGroup="c1"   />
                        &nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btnEdit" runat="server" Text="Edit" OnClick="btnEdit_Click" Width="81px" />
            &nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btnDelete" runat="server" Text="Delete" OnClick="btnDelete_Click" Width="81px" />
           </td><td></td></tr>
        <tr><td  ></td><td></td><td></td></tr>
           
    </table>

    </div>
</asp:Content>


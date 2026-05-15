<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.master" AutoEventWireup="true" CodeFile="VoIPCountryRateDeatils.aspx.cs" Inherits="Admin_VoIPCountryRateDeatils" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div> 
        
          <table style=" width:700px" align="center" >
             <tr><td align="center"><h1> VoIP Country Rate Details</h1></td></tr>
               <tr><td style="text-align: left"><asp:Label ID="Label20" runat="Server" Text="Total Records :" ></asp:Label><asp:Label ID="lblRecCount" runat="server" ></asp:Label>
         <asp:Label ID="lblException1" runat="server" ForeColor="Red" Visible="False"></asp:Label>
         </td>
            </tr>
             <tr><td><asp:GridView ID="GridView1" runat="server"  AutoGenerateColumns="False" AllowPaging="true"    DataKeyNames="CID"
          OnRowCancelingEdit="GridView1_RowCancelingEdit" 
                      OnRowDeleting="GridView1_RowDeleting" OnRowEditing="GridView1_RowEditing" 
                      OnRowUpdating="GridView1_RowUpdating"     OnPageIndexChanging="GridView1_PageIndexChanging">
                   
                     <HeaderStyle BackColor="#006699" ForeColor="White" HorizontalAlign="Center" /> <PagerStyle  HorizontalAlign="Center" />
                   <Columns>
                   <asp:CommandField HeaderText="Edit" ShowEditButton="True"   ItemStyle-ForeColor="Red" ></asp:CommandField>
               <asp:TemplateField HeaderText="Delete">
             <ItemTemplate>
            <asp:LinkButton ID="LinkButton1" runat="server" OnClientClick="return confirm('Record will be permanently deleted');" CommandName="Delete"   ForeColor="Red">Delete </asp:LinkButton>
            </ItemTemplate>
             </asp:TemplateField>

                  <asp:TemplateField HeaderText="Country" >
                     
            <ItemTemplate><asp:Label ID="Label1" runat="server" Text='<%#Eval("Country")%>' Width="100"></asp:Label></ItemTemplate>
                       <EditItemTemplate ><asp:TextBox ID="txtcountry" runat="server" Text='<%#Eval("Country") %>' Width="100" ></asp:TextBox></EditItemTemplate>       
                           </asp:TemplateField>
                 <asp:TemplateField HeaderText="Continent" >
            <ItemTemplate><asp:Label ID="Label2" runat="server" Text='<%#Eval("Continent")%>' Width="80"></asp:Label></ItemTemplate>
    <EditItemTemplate ><asp:TextBox ID="txtcontinent" runat="server" Text='<%#Eval("Continent") %>' Width="120" ></asp:TextBox></EditItemTemplate>   
            </asp:TemplateField>
                  <asp:TemplateField HeaderText="Aiphabet" >
            <ItemTemplate><asp:Label ID="Label3" runat="server" Text='<%#Eval("Alphabet")%>' Width="20"></asp:Label></ItemTemplate>
                   <EditItemTemplate ><asp:TextBox ID="txtalphabet" runat="server" Text='<%#Eval("Alphabet") %>' Width="20" ></asp:TextBox></EditItemTemplate>   

            </asp:TemplateField>
               <asp:TemplateField HeaderText="Flag Image" >
            <ItemTemplate><asp:Image ImageUrl='<%# Bind("ImagePath") %>' Width="50px" runat="server" ID="image" /></ItemTemplate>
                <EditItemTemplate> <asp:FileUpload ID="FileUpload2"   runat="server"  FileName='<%# Eval("FlagImage") %>'  />    </EditItemTemplate>
            </asp:TemplateField>
                <asp:TemplateField HeaderText="Rate Landline" >
            <ItemTemplate><asp:Label ID="Label5" runat="server" Text='<%#Eval("RateL" , "{0:,0.00}")%>' Width="80"></asp:Label></ItemTemplate>
                <EditItemTemplate ><asp:TextBox ID="txtratel" runat="server" Text='<%#Eval("RateL", "{0:,0.00}") %>' Width="80" ></asp:TextBox></EditItemTemplate>   
            </asp:TemplateField>
                 <asp:TemplateField HeaderText="Rate Mobile" >
            <ItemTemplate><asp:Label ID="Label6" runat="server" Text='<%#Eval("RateM" , "{0:,0.00}")%>' Width="80"></asp:Label></ItemTemplate>
                      <EditItemTemplate ><asp:TextBox ID="txtrate" runat="server" Text='<%#Eval("RateM", "{0:,0.00}") %>' Width="80" ></asp:TextBox></EditItemTemplate>  
                              </asp:TemplateField>
                       
                 
         
               </Columns>


                     </asp:GridView></td></tr>







         </table>
        
           
    <table style=" width:700px" align="center" >
        <tr><td colspan="3"> <h1>Add Country Details</h1></td></tr>

      
        <tr><td colspan="3">
        <asp:Label ID="lblException" runat="server" Text="lblException" ForeColor="Red" Visible="false"></asp:Label> <asp:Label ID="lblError" runat="server" Visible="False" ForeColor="Red"></asp:Label></td></tr>
         <tr><td >
            <asp:Label ID="Label1" runat="server"  Text="Country Name :"></asp:Label></td><td >
               
                 <asp:TextBox ID="txtCountry" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ><asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Country Name Required" ControlToValidate="txtCountry" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator></td></tr>
          <tr><td >
            <asp:Label ID="Label2" runat="server"  Text="Continent :"></asp:Label></td><td >
               
                 <asp:TextBox ID="txtContinent" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ><asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Continent Name Required" ControlToValidate="txtContinent" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator></td></tr>
     
         <tr><td >
            <asp:Label ID="Label4" runat="server"  Text="Alphabet :"></asp:Label></td><td >
               
                 <asp:TextBox ID="txtAlphabet" runat="server"  Width="170px" MaxLength="1"></asp:TextBox></td><td ><asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Alphabet Required" ControlToValidate="txtAlphabet" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator></td></tr>
              
         <tr><td >
           <asp:Label ID="Label3" runat="server"  Text=" Country Flag  :"></asp:Label></td><td >
              <asp:FileUpload ID="FileUpload1" runat="server" Width="252px" /></td><td ></td></tr>

      <tr><td >
            <asp:Label ID="Label5" runat="server"  Text="Rate Landline :"></asp:Label></td><td >
               
                 <asp:TextBox ID="txtLline" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
       <tr><td >
            <asp:Label ID="Label6" runat="server"  Text="Rate Mobile :"></asp:Label></td><td >
               
                 <asp:TextBox ID="txtMobile" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
     


         <tr><td >&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>
        <tr><td ></td><td><asp:Button ID="btnAddAdmin" runat="server" Text="Save" Width="94px" OnClick="btnAddAdmin_Click"  ValidationGroup="c1"  />
                      
                    <asp:Button ID="btnCancel" runat="server" Text="Cancel" OnClick="btnCancel_Click" Width="81px" />
           </td><td></td></tr>
        <tr><td  ></td><td></td><td></td></tr>
           
    </table>
    <br /><br /><br /><br />
 
    </div>
</asp:Content>


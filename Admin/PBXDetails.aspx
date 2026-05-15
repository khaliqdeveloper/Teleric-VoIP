<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.master" AutoEventWireup="true" CodeFile="PBXDetails.aspx.cs" Inherits="Admin_PBXDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
       <div>  
           
           <table style=" width:700px" align="center" >
             <tr><td align="center"><h1> PBX Details</h1></td></tr>
               <tr><td style="text-align: left"><asp:Label ID="Label20" runat="Server" Text="Total Records :" ></asp:Label><asp:Label ID="lblRecCount" runat="server" ></asp:Label>
         <asp:Label ID="lblException1" runat="server" ForeColor="Red" Visible="False"></asp:Label>
         </td>
            </tr>
             <tr><td><asp:GridView ID="GridView1" runat="server"  AutoGenerateColumns="False" AllowPaging="true"    DataKeyNames="PID"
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

                  <asp:TemplateField HeaderText="Device Name" >
                     
            <ItemTemplate><asp:Label ID="Label1" runat="server" Text='<%#Eval("SoftwareName")%>' Width="200"></asp:Label></ItemTemplate>
                       <EditItemTemplate ><asp:TextBox ID="txtSName" runat="server" Text='<%#Eval("SoftwareName") %>' Width="200" ></asp:TextBox></EditItemTemplate>       
                           </asp:TemplateField>
                 <asp:TemplateField HeaderText="Serial No" >
            <ItemTemplate><asp:Label ID="Label2" runat="server" Text='<%#Eval("Manufacturer")%>' Width="150"></asp:Label></ItemTemplate>
    <EditItemTemplate ><asp:TextBox ID="txtmfacturer" runat="server" Text='<%#Eval("Manufacturer") %>' Width="150" ></asp:TextBox></EditItemTemplate>   
            </asp:TemplateField>
               
              
                       
                
         
               </Columns>


                     </asp:GridView></td></tr>







         </table>
             
    <table style=" width:700px" align="center" >
        <tr><td colspan="3"> <h1> VoIP PBX  Detail</h1></td></tr>

      
        <tr><td colspan="3">
        <asp:Label ID="lblException" runat="server" Text="lblException" ForeColor="Red" Visible="false"></asp:Label> <asp:Label ID="lblError" runat="server" Visible="False" ForeColor="Red"></asp:Label></td></tr>
        <tr><td >
            <asp:Label ID="role" runat="server"  Text="Software Name :"></asp:Label></td><td >
               <asp:TextBox ID="txtpbxSName" runat="server"  Width="170px" MaxLength="30"></asp:TextBox>
                         </td><td ><asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Software Name required" ControlToValidate="txtpbxSName"  ValidationGroup="c1"></asp:RequiredFieldValidator></td></tr>
         <tr><td >
            <asp:Label ID="Label1" runat="server"  Text="Manufacturer :"></asp:Label></td><td >
               <asp:TextBox ID="txtManufacturer" runat="server"  Width="170px" MaxLength="30"></asp:TextBox>
                         </td><td ></td></tr>
        

        <tr><td >
            &nbsp;</td><td >
                &nbsp;</td><td >&nbsp;</td></tr>
        

      
      
        <tr><td ></td><td><asp:Button ID="btnAddAdmin" runat="server" Text="Save" Width="94px" OnClick="btnAddAdmin_Click"  ValidationGroup="c1"  />
                         &nbsp;&nbsp;&nbsp;
                  
                    <asp:Button ID="btnCancel" runat="server" Text="Cancel" OnClick="btnCancel_Click" Width="81px" />
           </td><td></td></tr>
        <tr><td  ></td><td></td><td></td></tr>
           
    </table>
    <br /><br /><br /><br />
 
    </div>

</asp:Content>


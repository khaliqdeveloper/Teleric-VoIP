<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.master" AutoEventWireup="true" CodeFile="VoIPMaster.aspx.cs" Inherits="Admin_VoIPMaster" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div>
         <table style=" width:700px" align="center" >
             <tr><td align="center"><h1> VoIP Master Details</h1></td></tr>
               <tr><td style="text-align: left"><asp:Label ID="Label20" runat="Server" Text="Total Records :" ></asp:Label><asp:Label ID="lblRecCount" runat="server" ></asp:Label>
         <asp:Label ID="lblException1" runat="server" ForeColor="Red" Visible="False"></asp:Label>
         </td>
            </tr>
             <tr><td><asp:GridView ID="GridView1" runat="server"  AutoGenerateColumns="False" AllowPaging="true"    DataKeyNames="VID">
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

                  <asp:TemplateField HeaderText="Package Name" >
                     
            <ItemTemplate><asp:Label ID="Label1" runat="server" Text='<%#Eval("PackageName")%>' Width="100"></asp:Label></ItemTemplate>
                          
                           </asp:TemplateField>
                 <asp:TemplateField HeaderText="Call Plan" >
            <ItemTemplate><asp:Label ID="Label2" runat="server" Text='<%#Eval("CallPlan")%>' Width="250"></asp:Label></ItemTemplate>
   
            </asp:TemplateField>
                  <asp:TemplateField HeaderText="International" >
            <ItemTemplate><asp:Label ID="Label3" runat="server" Text='<%#Eval("International")%>' Width="250"></asp:Label></ItemTemplate>
                  

            </asp:TemplateField>
                <asp:TemplateField HeaderText="Device Name" >
                     
            <ItemTemplate><asp:Label ID="Label4" runat="server" Text='<%#Eval("DeviceName")%>' Width="150"></asp:Label></ItemTemplate>
                          
                           </asp:TemplateField>
                 <asp:TemplateField HeaderText="SoftwareName" >
            <ItemTemplate><asp:Label ID="Label5" runat="server" Text='<%#Eval("SoftwareName")%>' Width="120"></asp:Label></ItemTemplate>
   
            </asp:TemplateField>
                  
              
                <asp:TemplateField HeaderText="VoIP Price" >
            <ItemTemplate><asp:Label ID="Label6" runat="server" Text='<%#Eval("VoIP" , "{0:,0.00}")%>' Width="80"></asp:Label></ItemTemplate>
                
            </asp:TemplateField>
                 <asp:TemplateField HeaderText="Fax Price" >
            <ItemTemplate><asp:Label ID="Label7" runat="server" Text='<%#Eval("Fax" , "{0:,0.00}")%>' Width="80"></asp:Label></ItemTemplate>
                   
                              </asp:TemplateField>
                       
                 
         
               </Columns>


                     </asp:GridView></td></tr>







         </table>
        
    <table style=" width:700px" align="center" >
        <tr><td colspan="3" align="center"> <h1>VoIP Master</h1></td></tr>

      
        <tr><td colspan="3">
        <asp:Label ID="lblException" runat="server" Text="lblException" ForeColor="Red" Visible="false"></asp:Label> <asp:Label ID="lblError" runat="server" Visible="False" ForeColor="Red"></asp:Label></td></tr>
        <tr><td >
            <asp:Label ID="Label2" runat="server"  Text="Package Name :"></asp:Label></td><td >
               
                 <asp:TextBox ID="txtPackageName" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ><asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Package Name Required" ControlToValidate="txtPackageName" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator></td></tr>
     
          <tr><td ><asp:Label ID="Label4" runat="server"  Text=" Call Plan:"></asp:Label></td>
          <td >  
               <asp:DropDownList ID="DropDownList2" runat="server" AutoPostBack="true" Width="170px">
                <asp:ListItem Value="">-- Select --</asp:ListItem> 
                    <asp:ListItem Value="Regional - USA, Canada & Mexico">Regional-USA, Canada & Mexico</asp:ListItem>
                <asp:ListItem Value="Regional - USA & Canada">Regional - USA & Canada</asp:ListItem>
               <asp:ListItem Value="Regional - USA & Canada">Regional - USA & Mexico</asp:ListItem>
               <asp:ListItem Value="Regional - Canada & Mexico">Regional - Canada & Mexico</asp:ListItem>

                 </asp:DropDownList> 
            
                         </td><td ></td></tr>
        <tr><td ><asp:Label ID="Label6" runat="server"  Text="International :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtInternational" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
          <tr><td ><asp:Label ID="Label7" runat="server"  Text="Rate VoIP :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtVoip" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
          <tr><td ><asp:Label ID="Label8" runat="server"  Text="Rate Fax :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtFax" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
        
          <tr><td >
            <asp:Label ID="Label1" runat="server"  Text="Hardware Device :"></asp:Label></td><td >
               
               <asp:DropDownList ID="ddlHDevice" runat="server" AutoPostBack="true"  Width="170px" OnSelectedIndexChanged="ddlHDevice_SelectedIndexChanged">
                     <asp:ListItem Value="0">--- Select Hardware Name ---</asp:ListItem> </asp:DropDownList>
                     <asp:CompareValidator ID="val14" runat="server" ControlToValidate="ddlHDevice" ErrorMessage=" Please Select Device Name."
         Operator="NotEqual" ValueToCompare="--Select Device Name--" ForeColor="Red" SetFocusOnError="true" ValidationGroup="c1" />
                <asp:TextBox ID="txtDeviceId" runat="server"  Visible="false"  ></asp:TextBox></td><td ></td></tr>
     
       <tr><td ><asp:Label ID="Label9" runat="server"  Text="PBX  :"></asp:Label>
           </td>  <td><asp:DropDownList ID="ddlPBX" runat="server" AutoPostBack="true"  Width="170px" OnSelectedIndexChanged="ddlPBX_SelectedIndexChanged">
                     <asp:ListItem Value="0">--- Select PBX Software Name ---</asp:ListItem> </asp:DropDownList>
                     <asp:CompareValidator ID="CompareValidator1" runat="server" ControlToValidate="ddlPBX" ErrorMessage=" Please Select Software Name."
         Operator="NotEqual" ValueToCompare="--Select Software Name--" ForeColor="Red" SetFocusOnError="true" ValidationGroup="c1" />
                <asp:TextBox ID="txtpbx" runat="server"  Visible="false"  ></asp:TextBox></td><td ></td></tr>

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
        <tr><td ></td><td><asp:Button ID="btnAddAdmin" runat="server" Text="Save" Width="94px" OnClick="btnAddAdmin_Click"  ValidationGroup="c1"  />
                        &nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btnEdit" runat="server" Text="Edit" OnClick="btnEdit_Click" Width="81px" />
            &nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btnDelete" runat="server" Text="Delete" OnClick="btnDelete_Click" Width="81px" />
           </td><td></td></tr>
        <tr><td  ></td><td></td><td></td></tr>
           
    </table>

    </div>



</asp:Content>


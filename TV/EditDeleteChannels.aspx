<%@ Page Title="" Language="C#" MasterPageFile="~/TV/MasterPage4.master" AutoEventWireup="true" CodeFile="EditDeleteChannels.aspx.cs" Inherits="EditDeleteChannels" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table style=" border-style: double; border-color: #003300; width:750px; border-top-width: thin; border-right-width: thin; border-bottom-width: thin; border-left-width: thin;" align="center" >
         
             <tr><td align="center"><h1>Edit / Delete Channles</h1></td></tr>
                  <tr><td>
        <asp:Label ID="lblException" runat="server" Text="Label" Visible="false"></asp:Label>
      </td></tr>
           <tr><td>
         
    <asp:GridView ID="GridView1" runat="server" DataKeyNames="Channel_Id" Width="660px" AutoGenerateColumns="False" PageSize="15"  AllowPaging="True"  CellPadding="1"  CellSpacing="1"  
          OnRowCancelingEdit="GridView1_RowCancelingEdit"   OnSelectedIndexChanging="GridView1_SelectedIndexChanging" 
                      OnRowDeleting="GridView1_RowDeleting" OnRowEditing="GridView1_RowEditing" 
                      OnRowUpdating="GridView1_RowUpdating" OnPageIndexChanging="GridView1_PageIndexChanging"   >
      
        <HeaderStyle BackColor="#0066CC" ForeColor="White" Font-Overline="False"  HorizontalAlign="Center" />
            <FooterStyle BackColor="#0066CC" Font-Bold="True" ForeColor="White" />
           <PagerStyle BackColor="#0066CC" ForeColor="White" HorizontalAlign="Center" />
           <Columns>

                   
              <%--  <asp:CommandField HeaderText="Edit" ShowEditButton="True"   ItemStyle-ForeColor="Red" ></asp:CommandField>--%>
    <asp:TemplateField HeaderText="Select">
             <ItemTemplate>
                  <asp:HyperLink ID="lnkSelect" runat='server'  ForeColor="Red" NavigateUrl='<%# String.Format("~/test.aspx?ID={0}", Eval("Channel_Id")) %>'>Update</asp:HyperLink>
                   </ItemTemplate>
             </asp:TemplateField>
               <asp:TemplateField HeaderText="Delete">
             <ItemTemplate>
                   
            <asp:LinkButton ID="LinkButton1" runat="server" OnClientClick="return confirm('Record will be permanently deleted');" CommandName="Delete"   ForeColor="Red">Delete </asp:LinkButton>
              
            </ItemTemplate>
             </asp:TemplateField>
                  <asp:TemplateField HeaderText="Channel"  HeaderStyle-Width="120px"  ><ItemStyle  HorizontalAlign="Center"  />
                
                <ItemTemplate>
                    <asp:Image ImageUrl='<%# Bind("imageName") %>' Width="120px" runat="server" ID="image" />
                                </ItemTemplate>
                       <EditItemTemplate >
                              <asp:FileUpload ID="FileUpload1"   runat="server"  FileName='<%# Eval("imageName") %>'  />
              </EditItemTemplate>
                </asp:TemplateField>
                  <asp:TemplateField HeaderText="Channel Name"  HeaderStyle-Width="250px" ><ItemStyle  HorizontalAlign="Center" />
                           <ItemTemplate> <asp:Label ID="lblcid" runat="server" Text='<%# Bind("Channel_Id") %>' Visible="false"></asp:Label></ItemTemplate>
                       <ItemTemplate> <asp:Label ID="lblhd" runat="server" Text='<%# Bind("HD") %>' Visible="false"></asp:Label></ItemTemplate> 
          <ItemTemplate> <asp:Label ID="lblcname" runat="server" Text='<%# Bind("ChannelName") %>' ></asp:Label></ItemTemplate>
                       <EditItemTemplate ><asp:TextBox ID="txtChannelname" runat="server" Text='<%#Eval("ChannelName") %>'  Width="200" ></asp:TextBox></EditItemTemplate>
                           </asp:TemplateField>
                 <asp:TemplateField HeaderText="Channel Category"  HeaderStyle-Width="250px" ><ItemStyle  HorizontalAlign="Center" />
            <ItemTemplate> <asp:Label ID="lblcategory" runat="server" Text='<%# Bind("ChannelCategory") %>' ></asp:Label></ItemTemplate>
                       <EditItemTemplate ><asp:TextBox ID="txtChannelCategory" runat="server" Text='<%#Eval("ChannelCategory") %>'  Width="200"  ReadOnly="true"></asp:TextBox></EditItemTemplate>
                     </asp:TemplateField>
            
                 <asp:CheckBoxField HeaderText="HD Channel" DataField="HD"  ControlStyle-Width="80" ></asp:CheckBoxField>
                         <%-- <asp:DropDownList ID="DropDownList1" runat="server"  Width="170px">
                <asp:ListItem Value="">-- Select --</asp:ListItem> 
                    <asp:ListItem Value="SPORTS">SPORTS</asp:ListItem>
                <asp:ListItem Value="LOCAL">LOCAL</asp:ListItem>
              <asp:ListItem Value="NEWS">NEWS</asp:ListItem>
              <asp:ListItem Value="MOVIES">MOVIES</asp:ListItem>
                <asp:ListItem Value="ENTERTAINMENT">ENTERTAINMENT</asp:ListItem>
              <asp:ListItem Value="KIDS & FAMILY">KIDS & FAMILY</asp:ListItem>
                    <asp:ListItem Value="PREMIUMS">PREMIUMS</asp:ListItem>
              <asp:ListItem Value="MUSIC">MUSIC</asp:ListItem>-


                 </asp:DropDownList>-%> 
  
            
             
              <%--    <asp:TemplateField HeaderText="HD"  HeaderStyle-Width="250px"><ItemStyle  HorizontalAlign="Center" />
            <ItemTemplate><asp:CheckBox ID="CheckBox3" runat="server"  Checked='<%# Eval("HD") %>' Enabled="false" Width="100px"/></ItemTemplate>
<EditItemTemplate ><asp:CheckBox ID="CheckBox4" runat="server"  Checked='<%# Eval("HD") %>'  Width="100px"/></EditItemTemplate>
            </asp:TemplateField>--%>
              
                
                  
               </Columns>
              <PagerSettings FirstPageText="First" LastPageText="Last" Mode="NextPreviousFirstLast" NextPageText="Next" PreviousPageText="Previous" />
    </asp:GridView>
     </td></tr></table>
    <asp:Panel ID="Panel1" runat="server" Visible="false">

         <div>    
    <table style=" width:700px" align="center" >
        <tr><td colspan="3"> <h1>Add Channels</h1></td></tr>

      
        <tr><td colspan="3">
        <asp:Label ID="Label3" runat="server" Text="lblException" ForeColor="Red" Visible="false"></asp:Label> <asp:Label ID="lblError" runat="server" Visible="False" ForeColor="Red"></asp:Label><asp:Label ID="Label7" runat="server" Text="Label"></asp:Label></td></tr>
        <tr><td >
            <asp:Label ID="Label2" runat="server"  Text="Channel Name :"></asp:Label></td><td >
               
                 <asp:TextBox ID="txtChannelname" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ><asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Channel Name Required" ControlToValidate="txtChannelname" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator></td></tr>
     
          <tr><td ><asp:Label ID="Label4" runat="server"  Text=" Category :"></asp:Label></td>
          <td >  
               <asp:DropDownList ID="DropDownList2" runat="server" AutoPostBack="true" Width="170px">
                <asp:ListItem Value="">-- Select --</asp:ListItem> 
                    <asp:ListItem Value="SPORTS">SPORTS</asp:ListItem>
                <asp:ListItem Value="LOCAL">LOCAL</asp:ListItem>
              <asp:ListItem Value="NEWS">NEWS</asp:ListItem>
              <asp:ListItem Value="MOVIES">MOVIES</asp:ListItem>
                <asp:ListItem Value="ENTERTAINMENT">ENTERTAINMENT</asp:ListItem>
              <asp:ListItem Value="KIDS & FAMILY">KIDS & FAMILY</asp:ListItem>
                    <asp:ListItem Value="PREMIUMS">PREMIUMS</asp:ListItem>
              <asp:ListItem Value="MUSIC">MUSIC</asp:ListItem>


                 </asp:DropDownList> 
            
                         </td><td ><asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ErrorMessage="Please Select " ControlToValidate="DropDownList2" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator></td></tr>

        <tr><td ><asp:Label ID="Label5" runat="server"  Text="HD :"></asp:Label>
           </td><td >
               <asp:CheckBox ID="CheckBox1" runat="server"  /> <%--OnCheckedChanged="CheckBox1_CheckedChanged" --%>
            </td><td ></td></tr>
         
         <tr><td >
           <asp:Label ID="Label6" runat="server"  Text=" Channel Image :"></asp:Label></td><td >
              <asp:FileUpload ID="FileUpload1" runat="server" Width="252px" /></td><td >
                  <asp:Image ID="Image1" runat="server" /></td></tr>

         
    

         <tr><td >&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>
        <tr><td ></td><td><asp:Button ID="btnAddAdmin" runat="server" Text="Update" Width="94px"  ValidationGroup="c1"  /><%--OnClick="btnAddAdmin_Click" --%>
                        &nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btnCancel" runat="server" Text="Cancel" Width="81px" /> <%--OnClick="btnCancel_Click" --%>
           </td><td></td></tr>
        <tr><td  ></td><td></td><td></td></tr>
           
    </table>
    <br /><br /><br /><br />
 
    </div>




    </asp:Panel>
</asp:Content>


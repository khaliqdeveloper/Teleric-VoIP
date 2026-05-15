<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.master" AutoEventWireup="true" CodeFile="ChannelMaster.aspx.cs" Inherits="Admin_ChannelMaster" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div>

           <table style=" width:700px" align="center" >
             <tr><td align="center"><h1> Product Channels</h1></td></tr>
             <tr><td><asp:GridView ID="GridView1" runat="server"  AutoGenerateColumns="False"  PageSize="10"  AllowPaging="true"   OnPageIndexChanging="GridView1_PageIndexChanging">
                   
                     <HeaderStyle BackColor="#006699" ForeColor="White" HorizontalAlign="Center" /> <PagerStyle  HorizontalAlign="Center" />
                   <Columns>
                  

                  <asp:TemplateField HeaderText="ChanneltName" >
                     
            <ItemTemplate><asp:Label ID="Label1" runat="server" Text='<%#Eval("ChannelName")%>' Width="200"></asp:Label></ItemTemplate>
                            
                           </asp:TemplateField>
                 <asp:TemplateField HeaderText="ChannelType" >
            <ItemTemplate><asp:Label ID="Label2" runat="server" Text='<%#Eval("ChannelType")%>' Width="80"></asp:Label></ItemTemplate>
  
            </asp:TemplateField>
                  <asp:TemplateField HeaderText="Logo" >
            <ItemTemplate>   <asp:Image ImageUrl='<%# Bind("ChannelImage") %>' Width="100px" runat="server" ID="image" /><%--<asp:Label ID="Label3" runat="server" Text='<%#Eval("ChannelImage")%>' Width="80"></asp:Label>--%></ItemTemplate>
                 

            </asp:TemplateField>
               <asp:TemplateField HeaderText="Price" >
            <ItemTemplate><asp:Label ID="Label4" runat="server" Text='<%#Eval("ChannelPrice", "{0:,00}")%>' Width="80"></asp:Label></ItemTemplate>
                    
            </asp:TemplateField>
                        <asp:CheckBoxField HeaderText="HD" DataField="HD"  ControlStyle-Width="60" >
<ControlStyle Width="60px"></ControlStyle>
                       </asp:CheckBoxField>
                       <asp:CheckBoxField HeaderText="FullHD" DataField="FullHD"  ControlStyle-Width="60" >
<ControlStyle Width="60px"></ControlStyle>
                       </asp:CheckBoxField>
                       <asp:CheckBoxField HeaderText="3D" DataField="ThreeD"  ControlStyle-Width="60" >
<ControlStyle Width="60px"></ControlStyle>
                       </asp:CheckBoxField>
           <asp:CheckBoxField HeaderText="4K" DataField="FourK"  ControlStyle-Width="60" >
<ControlStyle Width="60px"></ControlStyle>
                       </asp:CheckBoxField>

                       <asp:TemplateField HeaderText="Rating" >
              <ItemTemplate><asp:Label ID="Label5" runat="server" Text='<%#Eval("ChannelRating")%>' Width="80"></asp:Label></ItemTemplate>
                        </asp:TemplateField>
                       <asp:TemplateField HeaderText="Ethnicity" >
            <ItemTemplate><asp:Label ID="Label6" runat="server" Text='<%#Eval("ChannelEthnicity")%>' Width="80"></asp:Label></ItemTemplate>
                        </asp:TemplateField>
                       <asp:TemplateField HeaderText="Language" >
            <ItemTemplate><asp:Label ID="Label6" runat="server" Text='<%#Eval("ChannelLanguage")%>' Width="100"></asp:Label></ItemTemplate>
                        </asp:TemplateField>
                       <asp:TemplateField HeaderText="Location" >
            <ItemTemplate><asp:Label ID="Label6" runat="server" Text='<%#Eval("City")%>' Width="100"></asp:Label></ItemTemplate>
                        </asp:TemplateField>
                       <asp:TemplateField HeaderText="Zipcode" >
            <ItemTemplate><asp:Label ID="Label6" runat="server" Text='<%#Eval("ZipCodes")%>' Width="80"></asp:Label></ItemTemplate>
                        </asp:TemplateField>
               </Columns>


                     <RowStyle HorizontalAlign="Center" />


                     </asp:GridView></td></tr>







         </table>




    <table style=" width:700px" align="center" >
        <tr><td colspan="3" align="center"> <h1>Add Channels</h1></td></tr>

      
        <tr><td colspan="3">
        <asp:Label ID="lblException" runat="server" Text="lblException" ForeColor="Red" Visible="false"></asp:Label> <asp:Label ID="lblError" runat="server" Visible="False" ForeColor="Red"></asp:Label></td></tr>
        <tr><td >
            <asp:Label ID="Label2" runat="server"  Text="Channel Name :"></asp:Label></td><td >
               
                 <asp:TextBox ID="txtChannelname" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ><asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Channel Name Required" ControlToValidate="txtChannelname" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator></td></tr>
     
          <tr><td ><asp:Label ID="Label4" runat="server"  Text=" Channel Type:"></asp:Label></td>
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
        <tr><td ><asp:Label ID="Label6" runat="server"  Text="Channel Rating :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtRating" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
          <tr><td ><asp:Label ID="Label7" runat="server"  Text="Channel Ethnicity :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtEthnicity" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
          <tr><td ><asp:Label ID="Label8" runat="server"  Text="Channel Language :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtLanguage" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
        <tr><td ></td><td>
            
           

           <table><tr><td>     <asp:CheckBox ID="CheckBox1" runat="server"  AutoPostBack="true" OnCheckedChanged ="CheckBox1_CheckedChanged" Text="HD" /></td><td>     <asp:CheckBox ID="CheckBox2" runat="server"  AutoPostBack="true" OnCheckedChanged="CheckBox2_CheckedChanged" Text="Full HD" /></td><td>    <asp:CheckBox ID="CheckBox3" runat="server"  AutoPostBack="true" OnCheckedChanged="CheckBox3_CheckedChanged" Text="3D" /> </td><td><asp:CheckBox ID="CheckBox4" runat="server"  AutoPostBack="true" OnCheckedChanged="CheckBox4_CheckedChanged" Text="4K" /></td></tr></table>
           
            </td><td ></td></tr>
         
         <tr><td >
           <asp:Label ID="Label3" runat="server"  Text=" Channel Logo :"></asp:Label></td><td >
              <asp:FileUpload ID="FileUpload1" runat="server" Width="252px" /></td><td ></td></tr>

          <tr><td >
            <asp:Label ID="Label1" runat="server"  Text="Channel Price :"></asp:Label></td><td >
               
                 <asp:TextBox ID="txtPrice" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ><asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Channel Price Required" ControlToValidate="txtPrice" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator></td></tr>
     
       <tr><td ><asp:Label ID="Label9" runat="server"  Text="Channel Location :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtLocation" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
           <tr><td ><asp:Label ID="Label10" runat="server"  Text="Zipcode :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtZip" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>

         
           <tr><td ><asp:Label ID="Label12" runat="server"  Text="Channel Website :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtWebsite" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
        <tr><td ><asp:Label ID="Label11" runat="server"  Text="Channel Description :"></asp:Label>
           </td>  <td>  <asp:TextBox ID="txtDescription" runat="server"  Width="300px"  TextMode="MultiLine"></asp:TextBox></td><td ></td></tr>
         <tr><td >&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>
        <tr><td ></td><td><asp:Button ID="btnAddAdmin" runat="server" Text="Save" Width="94px" OnClick="btnAddAdmin_Click"  ValidationGroup="c1"  />
                        &nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btnEdit" runat="server" Text="Edit" OnClick="btnEdit_Click" Width="81px" />  &nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btnDelete" runat="server" Text="Delete" OnClick="btnDelete_Click" Width="81px" />
           </td><td></td></tr>
        <tr><td  ></td><td></td><td></td></tr>
           
    </table></div>
</asp:Content>


<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage4.master" AutoEventWireup="true" CodeFile="AddPackages.aspx.cs" Inherits="AddPackages" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
       <div>   
           
          <table style=" width:700px" align="center" >
             <tr><td align="center"><h1> Packages</h1></td></tr>
             <tr><td><asp:GridView ID="GridView1" runat="server"  AutoGenerateColumns="False" DataKeyNames="PackageId"  PageSize="10"  AllowPaging="true"   OnPageIndexChanging="GridView1_PageIndexChanging"  >
                   
                     <HeaderStyle BackColor="#006699" ForeColor="White" HorizontalAlign="Center" /> <PagerStyle  HorizontalAlign="Center" />
                   <Columns>
                  

                  <asp:TemplateField HeaderText="PackageType" >
                     
            <ItemTemplate><asp:Label ID="Label1" runat="server" Text='<%#Eval("PackageType")%>' Width="100"></asp:Label></ItemTemplate>
                            
                           </asp:TemplateField>
                 <asp:TemplateField HeaderText="Package Name" >
            <ItemTemplate><asp:Label ID="Label2" runat="server" Text='<%#Eval("PackageName")%>' Width="150"></asp:Label></ItemTemplate>
  
            </asp:TemplateField>
                
             

                       <asp:TemplateField HeaderText="Periodicity" >
              <ItemTemplate><asp:Label ID="Label4" runat="server" Text='<%#Eval("Periodicity")%>' Width="80"></asp:Label></ItemTemplate>
                        </asp:TemplateField>
                          <asp:TemplateField HeaderText="Price" >
            <ItemTemplate><asp:Label ID="Label5" runat="server" Text='<%#Eval("Price", "{0:,00}")%>' Width="100"></asp:Label></ItemTemplate>
                    
            </asp:TemplateField>
                       <asp:TemplateField HeaderText="Datausage" >
            <ItemTemplate><asp:Label ID="Label6" runat="server" Text='<%#Eval("Datausage")%>' Width="100"></asp:Label></ItemTemplate>
                        </asp:TemplateField>
                       <asp:TemplateField HeaderText="Connections" >
            <ItemTemplate><asp:Label ID="Label7" runat="server" Text='<%#Eval("Connections")%>' Width="100"></asp:Label></ItemTemplate>
                        </asp:TemplateField>
                       <asp:TemplateField HeaderText="Contract" >
            <ItemTemplate><asp:Label ID="Label8" runat="server" Text='<%#Eval("Contract")%>' Width="100"></asp:Label></ItemTemplate>
                        </asp:TemplateField>
                       <asp:TemplateField HeaderText="Installation" >
            <ItemTemplate><asp:Label ID="Label9" runat="server" Text='<%#Eval("Installation")%>' Width="100"></asp:Label></ItemTemplate>
                        </asp:TemplateField>
                       
               </Columns>


                     <RowStyle HorizontalAlign="Center" />

                    <PagerSettings FirstPageText="First" LastPageText="Last" NextPageText="Next" PreviousPageText="Previous" Mode="NextPreviousFirstLast" />
                     </asp:GridView></td></tr>



             



         </table> 
           
            
    <table style=" width:700px" align="center" >
        <tr><td colspan="3"> <h1>Add Packages</h1></td></tr>

      
        <tr><td colspan="3">
        <asp:Label ID="lblException" runat="server" Text="lblException" ForeColor="Red" Visible="false"></asp:Label> <asp:Label ID="lblError" runat="server" Visible="False" ForeColor="Red"></asp:Label></td></tr>
        <tr><td >
            <asp:Label ID="Label2" runat="server"  Text="Package Type :" Width="110px" ></asp:Label></td><td >
               
                <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="true"  Width="170px">  
                     <asp:ListItem Value="">-- Select --</asp:ListItem>
               <asp:ListItem Value="Internet">Internet</asp:ListItem>
                    <asp:ListItem Value="TV">TV</asp:ListItem>
                <asp:ListItem Value="Phone"> Phone</asp:ListItem>
              <asp:ListItem Value="TVPhone">TV Phone</asp:ListItem>
                  <asp:ListItem Value="Home">Home Automation</asp:ListItem></asp:DropDownList>
                         </td><td ><asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Please Select " ControlToValidate="DropDownList1" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator></td></tr>
        <tr><td >
           <asp:Label ID="Label3" runat="server"  Text=" Package Name :" ></asp:Label></td><td >
           <asp:TextBox ID="txtPackageName" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ><asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="PackageName Required" ControlToValidate="txtPackageName" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator></td></tr>
          <tr><td ><asp:Label ID="Label4" runat="server"  Text=" Periodicity :"></asp:Label></td>
          <td >  <asp:DropDownList ID="DropDownList2" runat="server" AutoPostBack="true" Width="170px">  <asp:ListItem Value="">-- Select --</asp:ListItem> <asp:ListItem Value="M">1 Month</asp:ListItem>
                    <asp:ListItem Value="Q">3 Months</asp:ListItem>
                <asp:ListItem Value="H">6 Months</asp:ListItem>
              <asp:ListItem Value="Y">1 Year</asp:ListItem></asp:DropDownList> 
            
                         </td><td ><asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ErrorMessage="Please Select " ControlToValidate="DropDownList2" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator></td></tr>

         <tr><td ><asp:Label ID="Label5" runat="server"  Text=" Price"></asp:Label>
           </td><td ><asp:TextBox ID="txtinternetPrice" runat="server"  Width="170px" MaxLength="20"  ></asp:TextBox>
            </td><td ></td></tr>
         
      

      <tr><td >
           <asp:Label ID="Label1" runat="server"  Text=" Data Usage :"></asp:Label></td><td >
           <asp:TextBox ID="txtDatausage" runat="server"  Width="170px" MaxLength="150"></asp:TextBox></td><td ></td></tr>
        

         <tr><td ><asp:Label ID="Label6" runat="server"  Text="Connections :"></asp:Label>
           </td><td ><asp:TextBox ID="txConnections" runat="server"  Width="170px" MaxLength="150"  ></asp:TextBox>
            </td><td ></td></tr>
         
      

         <tr><td ><asp:Label ID="Label7" runat="server"  Text=" Contract :"></asp:Label>
           </td><td ><asp:TextBox ID="txtContract" runat="server"  Width="170px"  MaxLength="150"  ></asp:TextBox></td>
             <td > </td></tr>

         <tr><td><asp:Label ID="Label8" runat="server"  Text="Installation : "></asp:Label></td>
             <td ><asp:TextBox ID="txtInstallaion" runat="server"  Width="170px" 
                             MaxLength="150" ></asp:TextBox></td>
             <td >  </td></tr>
           <tr><td><asp:Label ID="Label9" runat="server"  Text="Other Info : "></asp:Label></td>
             <td ><asp:TextBox ID="txtOtherInfo"  runat="server"  TextMode="MultiLine" Width="500px" 
                             MaxLength="150" ></asp:TextBox></td>
             <td >  </td></tr>

         <tr><td >&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>
        <tr><td ></td><td><asp:Button ID="btnAddAdmin" runat="server" Text="Save" Width="94px" OnClick="btnAddAdmin_Click"  ValidationGroup="c1"  />
                        &nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btnEdit" runat="server" Text="Edit" OnClick="btnEdit_Click" Width="81px" />  &nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btnDelete" runat="server" Text="Delete" OnClick="btnDelete_Click" Width="81px" /></td></tr>
           
        <tr><td  ></td><td></td><td></td></tr>
           
    </table>
    <br /><br /><br /><br />
 
    </div>
</asp:Content>


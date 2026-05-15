<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="UploadResume.aspx.cs" Inherits="UploadResume" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
         <h3>Apply Now</h3>
                      
                                <div class="form-group">
                                    <table align="center">
                                          <tr><td colspan="3">
        <asp:Label ID="lblException" runat="server" Text="lblException" ForeColor="Red" Visible="false"></asp:Label> <asp:Label ID="lblError" runat="server" Visible="False" ForeColor="Red"></asp:Label> <asp:Label ID="lblChannelId"  runat="server" Visible="False"></asp:Label></td></tr>
        
                                         <tr><td >
                                             <asp:Label ID="Label1" runat="server" Text="Job Title "></asp:Label></td><td >
                                                 <asp:TextBox ID="txtJobtitle" runat="server"></asp:TextBox>  </td><td ><asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="JobTitle Required" ControlToValidate="txtJobtitle" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator>  </td></tr>
                                       
                                             <tr><td >
                                             <asp:Label ID="Label3" runat="server" Text="User Name"></asp:Label></td><td >
                                                 <asp:TextBox ID="txtUserName" runat="server"></asp:TextBox>  </td><td ><asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="User Name Required" ControlToValidate="txtUserName" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator>  </td></tr>
                                         <tr><td >
                                             <asp:Label ID="Label4" runat="server" Text="Password"></asp:Label></td><td >
                                                 <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"></asp:TextBox>  </td><td ><asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Password Required" ControlToValidate="txtPassword" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator>  </td></tr>
                                        <tr><td >
                                            <asp:Label ID="Label2" runat="server" Text="Upload Resume"></asp:Label></td><td >
                                                <asp:FileUpload ID="FileUpload1" runat="server" />  </td><td >  </td></tr>
                                        <tr><td ></td><td >  </td><td >  </td></tr>
                                        <tr><td  colspan="3"><asp:Button ID="btnAddAdmin" runat="server" Text="Save" Width="94px" OnClick="btnAddAdmin_Click"  ValidationGroup="c1"  />
                        &nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btnCancel" runat="server" Text="Cancel" OnClick="btnCancel_Click" Width="81px" />  </td></tr>

                                    </table></div>

</asp:Content>


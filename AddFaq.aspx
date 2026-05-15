<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage4.master" AutoEventWireup="true" CodeFile="AddFaq.aspx.cs" Inherits="AddFaq" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
       <div >
      
   <table style=" width:700px" align="center" >
     <tr>
   <td > </td><td > <h1>Add Faq</h1>
       </td></tr>
   <tr>
   <td colspan="2">
   <asp:Label ID="lblException" runat="server" Visible="False" ForeColor="Red"></asp:Label>

  <asp:Label ID="lblError" runat="server" Visible="False" ForeColor="Red"></asp:Label></td></tr>
  
    <tr ><td >  <asp:Label ID="Label3" runat="server" Text="City Name :"></asp:Label></td><td>
                      <asp:TextBox ID="TextBox1" runat="server" Width="350px"></asp:TextBox><asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="TextBox1"
            ErrorMessage="*Please Insert CityName" ValidationGroup="c1"></asp:RequiredFieldValidator></td></tr>
    <tr ><td  > <asp:Label ID="Label1" runat="server" Text="Question :"></asp:Label></td><td>   <asp:TextBox ID="TextBox2" runat="server" Width="350px"></asp:TextBox><asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="TextBox2" ValidationGroup="c1"
            ErrorMessage="*Please Insert Question"></asp:RequiredFieldValidator></td></tr>
   
    <tr ><td >  <asp:Label ID="Label5" runat="server" Text="Answer :"></asp:Label></td><td>   <asp:TextBox ID="TextBox3" runat="server" Width="350px" TextMode="MultiLine" Height="132px"></asp:TextBox> <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="TextBox3" ValidationGroup="c1"
            ErrorMessage="*Please Insert Answer"></asp:RequiredFieldValidator></td></tr>
  
   <tr ><td  ></td>
                    <td ><br />  <asp:Button ID="Button1" runat="server" Text="Submit"  ValidationGroup="c1" OnClick="Button1_Click" /> &nbsp;&nbsp;&nbsp;&nbsp;<asp:Button ID="Button2" runat="server" Text="Cancel" OnClick="Button2_Click" /></td></tr>
        
  </table>
        <br />    <br />     <br />    <br /> 
    </div>
</asp:Content>


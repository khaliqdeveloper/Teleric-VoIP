<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="view.aspx.cs" Inherits="view" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="w3-container w3-content w3-center w3-padding-24" style="max-width:900px; overflow:auto" >
    <asp:GridView ID="GridView1" runat="server" DataKeyNames="FranchiseId"    >

        <Columns>
        
        </Columns>


    </asp:GridView>
       <table style="width: 933px">
         <tr><td><asp:Label ID="Label20" runat="Server" Text="Total Records :" ></asp:Label><asp:Label ID="lblRecCount" runat="server" ></asp:Label>
         <asp:Label ID="lblException1" runat="server" ForeColor="Red" Visible="False"></asp:Label>
         </td>
            </tr>
         </table> 


        <br />  <br />  <br />  <br />  <br />
    </div>
    
</asp:Content>


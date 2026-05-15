<%@ Page Language="C#" AutoEventWireup="true" CodeFile="test.aspx.cs" Inherits="test" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
  
    <form id="form1" runat="server">
    <div>
           <asp:Label ID="Label1" runat="server" Text="Select Program : " AssociatedControlID="CheckBoxList1"></asp:Label>
        <br />
      <asp:CheckBoxList ID="CheckBoxList1" runat="server"  RepeatColumns="1" RepeatDirection="Vertical" RepeatLayout="Table">
          <asp:ListItem Text="Internet" Value="Internet"></asp:ListItem>
            <asp:ListItem Text="TV" Value="TV"></asp:ListItem>
            <asp:ListItem Text="Phone" Value="Phone"></asp:ListItem>
            <asp:ListItem Text="Home Security" Value="Home Security"></asp:ListItem>
      </asp:CheckBoxList>
        <asp:Label ID="Label2" runat="server" Text=""></asp:Label>
        <br />
        <asp:Button ID="Button1" runat="server" Text="Check" OnClick="Button1_Click" />
    </div>
     <%--   <div>
            <asp:DataList ID="DataList1" runat="server" Width="314px">

                  <ItemTemplate>
<table border="1"><tr><td></td></tr>
       <tr><td>
           <asp:Label ID="Label3" runat="server" Text="Internet"></asp:Label></td><td>
               <asp:Label ID="Label4" runat="server" Text="TV"></asp:Label></td><td>
                   <asp:Label ID="Label5" runat="server" Text="Phone"></asp:Label></td><td>
                       <asp:Label ID="Label6" runat="server" Text="Home Security"></asp:Label></td></tr>
     <tr><td>
           <asp:Label ID="Label7" runat="server" Text="Internet"></asp:Label></td><td>
               <asp:Label ID="Label8" runat="server" Text="TV"></asp:Label></td><td>
                   <asp:Label ID="Label9" runat="server" Text="Phone"></asp:Label></td><td>
                       <asp:Label ID="Label10" runat="server" Text="Home Security"></asp:Label></td></tr>
     <%--   <tr><td> <asp:Label ID="Label8" runat="server" Text="TreeType : " ></asp:Label></td><td> <asp:Label ID="Label2" runat="server" Text='<%# Eval("treeType") %>' ></asp:Label></td></tr>
         <tr> <td> <asp:Label ID="Label9" runat="server" Text="TreePrice $ : " ></asp:Label></td><td><asp:Label ID="Label3" runat="server" Text='<%# Eval("price") %>' ></asp:Label></td></tr>
     <tr><td> <asp:Label ID="Label10" runat="server" Text="PlantingPartner: " ></asp:Label></td> <td><asp:Label ID="Label5" runat="server" Text='<%# Eval("FirstName") %>' ></asp:Label></td></tr>
     <tr><td> <asp:Label ID="Label11" runat="server" Text="PlantingDate : " ></asp:Label></td><td> <asp:Label ID="Label6" runat="server" Text='<%# Eval("PlantingDate") %>' ></asp:Label></td></tr>
   
    </table>
        </ItemTemplate>


            </asp:DataList>
        </div>--%>
        <div>

            <asp:Panel ID="Panel1" runat="server"  Visible="false">

                Internet and TV Selected

            </asp:Panel>
        </div>
         <div>

            <asp:Panel ID="Panel2" runat="server" Visible="false">

               Internet and Phone Selected

            </asp:Panel>
        </div>
           <div>

            <asp:Panel ID="Panel3" runat="server" Visible="false">
                Internet and Home Security Selected
              


            </asp:Panel>
        </div>
          <div>

            <asp:Panel ID="Panel4" runat="server" Visible="false">
               
                 TV and Phone Selected

            </asp:Panel>
        </div>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:iteleric1ConnectionString %>" SelectCommand="SELECT * FROM [AddressDetails]"></asp:SqlDataSource>
    </form>
</body>
</html>

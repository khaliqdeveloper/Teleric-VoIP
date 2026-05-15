<%@ Page Language="C#" MasterPageFile="~/Admin/AdminMaster.master" AutoEventWireup="true" CodeFile="EditTVPackagesNew.aspx.cs" Inherits="Admin_EditTVPackages" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        .editTVPackages {
            float: left;
            width: 100%;
            font-family: open_sansregular;
                margin: 10px 0 200px 0;
        }

            .editTVPackages .title span {
                font-family: open_sansregular;
                letter-spacing: inherit;
                font-weight: 600;
                margin-top: 20px;
                margin-bottom: 10px;
                font-size: 30px;
                color: #323232;
                float:left;

            }

            .editTVPackages .tbTVPackages, .editTVPackages .tbaddTVPackages, .editTVPackages .gdTVPackages {
                width: 100%;
                float: left;
            }

        .footer {
            float: left;
            width: 100%;
        }

        .gdTVPackages th {
            padding: 10px;
        }

        .gdTVPackages td {
            padding: 5px 10px;
        }

        .tbTVPackages input[type="submit"], .tbTVPackages .lkbutton {
            padding: 5px 10px;
            background: #0f70b8;
            color: white;
            border: none;
            margin: 2px;
            border-radius: 2px;
            text-transform: uppercase;
                font-weight: 600;
        }
        .editTVPackages .gridheader {
    float: left;
    width: 100%;
}
        .editTVPackages .gridheader .title {
    float: left;
}
        .editTVPackages .gridheader .controls {
    float: right;
}
        .editTVPackages .gridheader .controls a {
    margin: 20px 0;
    float: left;
    background-color: #0f70b8;
    color: whitesmoke;
    padding: 10px 20px;
    text-transform: uppercase;
    font-weight: 600;
    border-radius: 2px;
}
        .gdTVPackages input[type="text"] {
    padding: 5px 10px;
}
        .tbaddTVPackages span {
    font-size: 16px;
    font-weight: 700;
}
        .tbaddTVPackages td.left {
    padding: 15px 80px 15px 10px;
}
      .tbaddTVPackages input[type="text"], .tbaddTVPackages textarea{
    padding: 9px 5px;
    min-width: 300px;
    border: 0.4px solid lightgray;
    background: whitesmoke;
    border-radius: 2px;
}
        .newbutton{
    margin: 20px 0;
    float: left;
    background-color: #0f70b8;
    color: whitesmoke;
    padding: 10px 20px;
    text-transform: uppercase;
    font-weight: 600;
    border-radius: 2px;
    border: none;
        }
          .newbutton-big{
    margin: 20px 0;
    float: left;
    background-color: #0f70b8;
    color: whitesmoke;
    padding: 10px 60px;
    text-transform: uppercase;
    font-weight: 600;
    border-radius: 2px;
    border: none;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <main class="main editTVPackages">
        <div class="container">
            <div class="gridheader">
                <div class="title"> 
                    <asp:Label ID="lblTVPackages" runat="server" Text="TV Packages"></asp:Label>
                    <a href="../TV/TVPackagesNew.aspx" class="page-link" target="_blank">
                        <img src="../images/pagelink.png" />
                    </a>
                    <asp:Label ID="lblTVPackagesnew" runat="server" Text="Create a new TV Package" Visible="false"></asp:Label>
                  
                </div>
                <%--disabling add new package screen for now--%>
                <div class="controls" runat="server" visible="false">
                    <asp:LinkButton ID="lkAddNew" runat="server" Text="Add New" OnClick="lkAddNew_Click"></asp:LinkButton>
                    <asp:LinkButton ID="lkCancel" visible="false" runat="server" Text="Cancel" OnClick="lkCancel_Click"></asp:LinkButton>

                </div>
            </div>

            <asp:Panel ID="pnlist" runat="server">
                <table class="tbTVPackages" style="" align="center">               
                <tr>
                    <td>
                        <asp:GridView CssClass="gdTVPackages" ID="GridView1" runat="server" AutoGenerateColumns="False"  OnRowEditing="GridView1_RowEditing" OnRowUpdating="GridView1_RowUpdating" OnRowCancelingEdit="GridView1_RowCancelingEdit">

                            <HeaderStyle BackColor="#006699" ForeColor="White" HorizontalAlign="Center" />
                            <PagerStyle HorizontalAlign="Center" />
                            <Columns>


                                <asp:TemplateField HeaderText="TV Package Id" ItemStyle-Width="100px">

                                    <ItemTemplate>
                                        <asp:Label ID="lbl_PackageId" runat="server" Text='<%#Eval("Id")%>'></asp:Label></ItemTemplate>

                                </asp:TemplateField>
                              
                                <asp:TemplateField HeaderText="Package Name" ItemStyle-Width="250px">
                                    <ItemTemplate>
                                        <asp:Label ID="lbl_PackageName" runat="server" Text='<%#Eval("Name")%>' ></asp:Label></ItemTemplate>
                                  <%--  <edititemtemplate>
                                        <asp:textbox id="txt_packagename" runat="server" text='<%#eval("name") %>'></asp:textbox>
                                    </edititemtemplate>--%>
                                </asp:TemplateField>
                                  
                               

                                <asp:TemplateField HeaderText="Price ($)" ItemStyle-Width="200px" >
                                    <ItemTemplate>
                                        <asp:Label ID="lbl_Price" runat="server" Text='<%#Eval("Price")%>' ></asp:Label></ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txt_Price" runat="server" Text='<%#Eval("Price") %>'></asp:TextBox>
                                    </EditItemTemplate>
                                </asp:TemplateField>
                                 <asp:TemplateField HeaderText="Created On"  ItemStyle-Width="200px">
                                    <ItemTemplate>
                                        <asp:Label ID="lbl_CreatedOn" runat="server" Text='<%#Eval("CreatedOn")%>' ></asp:Label></ItemTemplate>                                    
                                </asp:TemplateField>
                                <asp:TemplateField ItemStyle-Width="170px">
                                    <ItemTemplate>
                                        <asp:Button ID="btn_Edit" runat="server" Text="Edit" CommandName="Edit" />
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:Button ID="btn_Update" runat="server" Text="Update" CommandName="Update" />
                                        <asp:Button ID="btn_Cancel" runat="server" Text="Cancel" CommandName="Cancel" />
                                    </EditItemTemplate>
                                </asp:TemplateField>                                
                            </Columns>


                        </asp:GridView>
                    </td>
                </tr>
            </table>
            </asp:Panel>
            

            <asp:Panel ID="pnaddnew" runat="server" Visible="false">
                 <table class="tbaddTVPackages" style="" align="center">
              
                <tr>
                    <td colspan="3">
                        <asp:Label ID="lblException" runat="server" Text="lblException" ForeColor="Red" Visible="false"></asp:Label>
                        <asp:Label ID="lblError" runat="server" Visible="False" ForeColor="Red"></asp:Label></td>
                </tr>

               

                <tr>
                    <td class="left">
                        <asp:Label ID="Label9" runat="server" Text="Name"></asp:Label></td>
                    <td>
                        <asp:TextBox ID="txtPackageName" runat="server" Width="170px" MaxLength="50"></asp:TextBox>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="TV Package Name Required" ControlToValidate="txtPackageName" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator></td>
                
                </tr>
                
                <tr>
                    <td class="left">
                        <asp:Label ID="lblPrice" runat="server" Text=" Price"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtPrice" runat="server" Width="170px" MaxLength="20"></asp:TextBox>
                    </td>
                     <td>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Price Required" ControlToValidate="txtPrice" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator></td>
                 </tr>
                
                <tr>
                    <td></td>
                    <td>
                        <asp:Button ID="btnAddPackage" CssClass="newbutton-big" runat="server" Text="Create" OnClick="btnAddPackage_Click" ValidationGroup="c1" />
                    </td>
                    <td></td>
                </tr>
              

            </table>

            </asp:Panel>

           

        </div>





    </main>

</asp:Content>


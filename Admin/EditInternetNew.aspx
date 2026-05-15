<%@ Page Language="C#" MasterPageFile="~/Admin/AdminMaster.master" AutoEventWireup="true" CodeFile="EditInternetNew.aspx.cs" Inherits="Admin_EditInternetNew" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        .editinternet {
            float: left;
            width: 100%;
            font-family: open_sansregular;
                margin: 10px 0 200px 0;
        }

            .editinternet .title span {
                font-family: open_sansregular;
                letter-spacing: inherit;
                font-weight: 600;
                margin-top: 20px;
                margin-bottom: 10px;
                font-size: 30px;
                color: #323232;
                float:left;

            }

            .editinternet .tbinternet, .editinternet .tbaddinternet, .editinternet .gdinternet {
                width: 100%;
                float: left;
            }

        .footer {
            float: left;
            width: 100%;
        }

        .gdinternet th {
            padding: 10px;
        }

        .gdinternet td {
            padding: 5px 10px;
        }

        .tbinternet input[type="submit"], .tbinternet .lkbutton {
            padding: 5px 10px;
            background: #0f70b8;
            color: white;
            border: none;
            margin: 2px;
            border-radius: 2px;
            text-transform: uppercase;
                font-weight: 600;
        }
        .editinternet .gridheader {
    float: left;
    width: 100%;
}
        .editinternet .gridheader .title {
    float: left;
}
        .editinternet .gridheader .controls {
    float: right;
}
        .editinternet .gridheader .controls a {
    margin: 20px 0;
    float: left;
    background-color: #0f70b8;
    color: whitesmoke;
    padding: 10px 20px;
    text-transform: uppercase;
    font-weight: 600;
    border-radius: 2px;
}
        .gdinternet input[type="text"] {
    padding: 5px 10px;
}
        .tbaddinternet span {
    font-size: 16px;
    font-weight: 700;
}
        .tbaddinternet td.left {
    padding: 15px 80px 15px 10px;
}
      .tbaddinternet input[type="text"], .tbaddinternet textarea{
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
    <main class="main editinternet">
        <div class="container">
            <div class="gridheader">
                <div class="title"> 
                    <asp:Label ID="lblinternet" runat="server" Text="Internet Packages"></asp:Label>
                    <a href="../Internet.aspx" class="page-link" target="_blank">
                        <img src="../images/pagelink.png" />
                    </a>
                    <asp:Label ID="lblinternetnew" runat="server" Text="Create New Internet Package" Visible="false"></asp:Label>
                  
                </div>
                <div class="controls">
                    <asp:LinkButton ID="lkAddNew" runat="server" Text="Add New" OnClick="lkAddNew_Click"></asp:LinkButton>
                    <asp:LinkButton ID="lkCancel" visible="false" runat="server" Text="Cancel" OnClick="lkCancel_Click"></asp:LinkButton>

                </div>
            </div>

            <asp:Panel ID="pnlist" runat="server">
                <table class="tbinternet" style="" align="center">               
                <tr>
                    <td>
                        <asp:GridView CssClass="gdinternet" ID="GridView1" runat="server" AutoGenerateColumns="False" OnRowDeleting="GridView1_RowDeleting" OnRowEditing="GridView1_RowEditing" OnRowUpdating="GridView1_RowUpdating" OnRowCancelingEdit="GridView1_RowCancelingEdit">

                            <HeaderStyle BackColor="#006699" ForeColor="White" HorizontalAlign="Center" />
                            <PagerStyle HorizontalAlign="Center" />
                            <Columns>


                                <asp:TemplateField HeaderText="Package Id">

                                    <ItemTemplate>
                                        <asp:Label ID="lbl_PackageId" runat="server" Text='<%#Eval("PackageId")%>'></asp:Label></ItemTemplate>

                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Package Type" >

                                    <ItemTemplate>
                                        <asp:Label ID="lbl_PackageType" runat="server" Text='<%#Eval("PackageType")%>' ></asp:Label></ItemTemplate>

                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Package Name" ItemStyle-Width="200px">
                                    <ItemTemplate>
                                        <asp:Label ID="lbl_PackageName" runat="server" Text='<%#Eval("PackageName")%>' ></asp:Label></ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txt_PackageName" runat="server" Text='<%#Eval("PackageName") %>'></asp:TextBox>
                                    </EditItemTemplate>
                                </asp:TemplateField>
                                  <asp:TemplateField HeaderText="Package Detail" ItemStyle-Width="200px">
                                    <ItemTemplate>
                                        <asp:Label ID="lbl_PackageDetail" runat="server" Text='<%#Eval("PackageDetail")%>'></asp:Label></ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txt_PackageDetail" runat="server" Text='<%#Eval("PackageDetail") %>'></asp:TextBox>
                                    </EditItemTemplate>

                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Periodicity">
                                    <ItemTemplate>
                                        <asp:Label ID="lbl_Periodicity" runat="server" Text='<%#Eval("Periodicity")%>' ></asp:Label></ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txt_Periodicity" runat="server" Text='<%#Eval("Periodicity") %>'></asp:TextBox>
                                    </EditItemTemplate>

                                </asp:TemplateField>
                               

                                <asp:TemplateField HeaderText="Price ($)" >
                                    <ItemTemplate>
                                        <asp:Label ID="Label4" runat="server" Text='<%#Eval("Price")%>' ></asp:Label></ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txt_Price" runat="server" Text='<%#Eval("Price") %>'></asp:TextBox>
                                    </EditItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField >
                                    <ItemTemplate>
                                        <asp:Button ID="btn_Edit" runat="server" Text="Edit" CommandName="Edit" />
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:Button ID="btn_Update" runat="server" Text="Update" CommandName="Update" />
                                        <asp:Button ID="btn_Cancel" runat="server" Text="Cancel" CommandName="Cancel" />
                                    </EditItemTemplate>
                                </asp:TemplateField>
                                 <asp:templatefield itemstyle-width="50px" headertext="">
                    <itemtemplate>
                        <asp:linkbutton id="lbtnDelete" CssClass="lkbutton" runat="server" forecolor="whitesmoke" text="Delete" CommandName="Delete" OnClientClick="return confirm('Are you sure you want to delete this Package?');"></asp:linkbutton>
                    </itemtemplate>
                    <itemstyle horizontalalign="Left" wrap="True" />
                    <controlstyle backcolor="orangered" />
                </asp:templatefield>
                            </Columns>


                        </asp:GridView>
                    </td>
                </tr>
            </table>
            </asp:Panel>
            

            <asp:Panel ID="pnaddnew" runat="server" Visible="false">
                 <table class="tbaddinternet" style="" align="center">
              
                <tr>
                    <td colspan="3">
                        <asp:Label ID="lblException" runat="server" Text="lblException" ForeColor="Red" Visible="false"></asp:Label>
                        <asp:Label ID="lblError" runat="server" Visible="False" ForeColor="Red"></asp:Label></td>
                </tr>

                <tr>
                    <td class="left">
                        <asp:Label ID="Label8" runat="server" Text=" Package Type"></asp:Label></td>
                    <td>
                          <asp:Label ID="Label5" runat="server" Text="Internet"></asp:Label></td>
                    </tr>

                <tr>
                    <td class="left">
                        <asp:Label ID="Label9" runat="server" Text="Package Name"></asp:Label></td>
                    <td>
                        <asp:TextBox ID="txtPackageName" runat="server" Width="170px" MaxLength="50"></asp:TextBox>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Package Name Required" ControlToValidate="txtPackageName" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator></td>
                
                </tr>
                <tr>
                    <td class="left">
                        <asp:Label ID="lblPackageDetail" runat="server" Text="Package Detail"></asp:Label></td>
                    <td>
                        <asp:TextBox ID="txtPackageDetail" runat="server" TextMode="MultiLine" Rows="4" Width="500px" ></asp:TextBox>
                    </td>
                    <td>

                    </td>
                       
                </tr>
                <tr>
                    <td class="left">
                        <asp:Label ID="lblPeriodicity" runat="server" Text=" Periodicity"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtPeriodicity" runat="server" Width="170px"></asp:TextBox>
                    </td>
                    <td></td>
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
                <td class="left">
                    <asp:Label ID="lblComboPrice" runat="server" Text="Combo Price"></asp:Label>
                </td>
                <td>
                    <asp:TextBox ID="txtComboPrice" runat="server" Width="170px" MaxLength="20"></asp:TextBox>
                </td>
    
                   </tr>
                      <tr>
                    <td class="left">
                        <asp:Label ID="lblCreatedBy" runat="server" Text="Created By"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtCreatedBy" runat="server" Width="170px"></asp:TextBox>
                    </td>
                    <td></td>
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


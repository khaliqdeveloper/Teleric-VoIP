<%@ Page Language="C#" MasterPageFile="~/Admin/AdminMaster.master" AutoEventWireup="true" MaintainScrollPositionOnPostback="true" CodeFile="EditPackageChannels.aspx.cs" Inherits="Admin_EditPackageChannels" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        .editPackageChannels {
            float: left;
            width: 100%;
            font-family: open_sansregular;
                margin: 10px 0 200px 0;
        }

            .editPackageChannels .title span {
                font-family: open_sansregular;
                letter-spacing: inherit;
                font-weight: 600;
                margin-top: 20px;
                margin-bottom: 10px;
                font-size: 30px;
                color: #323232;
                float:left;

            }

            .editPackageChannels .tbPackageChannels, .editPackageChannels .tbaddPackageChannels, .editPackageChannels .gdPackageChannels {
                width: 100%;
                float: left;
            }

        .footer {
            float: left;
            width: 100%;
        }

        .gdPackageChannels th {
            padding: 10px;
        }

        .gdPackageChannels td {
            padding: 5px 10px;
        }

        .tbPackageChannels input[type="submit"], .tbPackageChannels .lkbutton {
            padding: 5px 10px;
            background: #0f70b8;
            color: white;
            border: none;
            margin: 2px;
            border-radius: 2px;
            text-transform: uppercase;
                font-weight: 600;
        }
        .editPackageChannels .gridheader {
    float: left;
    width: 100%;
}
        .editPackageChannels .gridheader .title {
    float: left;
}
        .editPackageChannels .gridheader .controls {
    float: right;
}
        .editPackageChannels .gridheader .controls a {
    margin: 20px 0;
    float: left;
    background-color: #0f70b8;
    color: whitesmoke;
    padding: 10px 20px;
    text-transform: uppercase;
    font-weight: 600;
    border-radius: 2px;
}
        .gdPackageChannels input[type="text"] {
    padding: 5px 10px;
}
        .tbaddPackageChannels span {
    font-size: 16px;
    font-weight: 700;
}
        .tbaddPackageChannels td.left {
    padding: 15px 80px 15px 10px;
}
      .tbaddPackageChannels input[type="text"], .tbaddPackageChannels textarea,.tbaddPackageChannels select{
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
          .tbaddPackageChannels input[type="radio"] {
    margin: 9px;
}
          .editPackageChannels table .tick {
    height: auto;
    width: 25px;
    margin: 13% auto;
}
          .editPackageChannels input[type="checkbox"] {
    width: 24px;
    height: 24px;
}
.gdPackageChannels th.economyheader,.gdPackageChannels th.popularheader,.gdPackageChannels th.premierheader{
    text-align:center;
}
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <main class="main editPackageChannels">
        <div class="container">
            <div class="gridheader">
                <div class="title"> 
                    <asp:Label ID="lblPackageChannels" runat="server" Text="TV Package Channels"></asp:Label>
                    <a href="../TV/TVPackagesNew.aspx?menu=channelsmenu" class="page-link" target="_blank">
                        <img src="../images/pagelink.png" />
                    </a>
                </div>
             
            </div>

            <asp:Panel ID="pnlist" runat="server">
                <table class="tbPackageChannels" style="">               
                <tr>
                    <td>
                        <asp:GridView CssClass="gdPackageChannels" ID="GridView1" runat="server" AutoGenerateColumns="False" OnRowCancelingEdit="GridView1_RowCancelingEdit" OnRowEditing="GridView1_RowEditing" OnRowUpdating="GridView1_RowUpdating"    >

                            <HeaderStyle BackColor="#006699" ForeColor="White" HorizontalAlign="Center" />
                            <PagerStyle HorizontalAlign="Center" />
                            <Columns>
                             
                                <asp:TemplateField HeaderText="Image"  ItemStyle-Width="100px">
                                    <ItemTemplate>
                                      <asp:Image ID="img_channel" runat="server" ImageUrl='<%#Eval("ChannelImagePath")%>' /><br />
                                        <asp:Label ID="lbl_name" runat="server" Text='<%#Eval("ChannelName")%>' />
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Channel Id" ItemStyle-Width="100px">
                                    <ItemTemplate>
                                        <asp:Label ID="lbl_Id" runat="server" Text='<%#Eval("ChannelId")%>'></asp:Label></ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Economy"  ItemStyle-Width="200px" ItemStyle-HorizontalAlign="Center" HeaderStyle-CssClass="economyheader">
                                    <ItemTemplate>
                                        <img src="/TV/ImageUpload/checked.svg" runat="server" visible='<%#Eval("Economy")%>' class="img-responsive tick"/>
                                        <%--<asp:CheckBox ID="chk_Economy" runat="server" enabled="false" checked='<%#Eval("Economy")%>' ></asp:CheckBox>--%>
                                    </ItemTemplate>
                                 <EditItemTemplate>
                                        <asp:CheckBox ID="echeck_Economy" runat="server" checked='<%#Eval("Economy") %>'></asp:CheckBox>
                                    </EditItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Popular" ItemStyle-Width="200px" ItemStyle-HorizontalAlign="Center" HeaderStyle-CssClass="popularheader">
                                     <ItemTemplate>
                                        <img src="/TV/ImageUpload/checked.svg" runat="server" visible='<%#Eval("Popular")%>' class="img-responsive tick"/>
                                       <%-- <asp:CheckBox ID="chk_Popular" runat="server" enabled="false" checked='<%#Eval("Popular")%>' ></asp:CheckBox>--%>
                                     </ItemTemplate>
                                 <EditItemTemplate>
                                        <asp:CheckBox ID="echeck_Popular" runat="server" checked='<%#Eval("Popular") %>'></asp:CheckBox>
                                    </EditItemTemplate>

                                </asp:TemplateField>

                                  <asp:TemplateField HeaderText="Premier" ItemStyle-Width="200px" ItemStyle-HorizontalAlign="Center" HeaderStyle-CssClass="premierheader">
                                        <ItemTemplate>
                                        <img src="/TV/ImageUpload/checked.svg" runat="server" visible='<%#Eval("Premier")%>' class="img-responsive tick"/>
                                      <%--  <asp:CheckBox ID="chk_Premier" runat="server" enabled="false" checked='<%#Eval("Premier")%>' ></asp:CheckBox>--%>
                                        </ItemTemplate>
                                 <EditItemTemplate>
                                        <asp:CheckBox ID="echeck_Premier" runat="server" checked='<%#Eval("Premier") %>'></asp:CheckBox>
                                    </EditItemTemplate>
                                </asp:TemplateField>

                                <asp:templatefield itemstyle-width="200px" >
                                    <ItemTemplate>
                                        <asp:Button ID="btn_Edit" runat="server" Text="Edit" CommandName="Edit" />
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:Button ID="btn_Update" runat="server" Text="Update" CommandName="Update" />
                                        <asp:Button ID="btn_Cancel" runat="server" Text="Cancel" CommandName="Cancel" />
                                    </EditItemTemplate>
                                    <%-- <itemtemplate>
                                        <asp:button id="btn_edit" runat="server" text="edit" commandname="edit" commandargument='<%#eval("id")%>' />
                                    </itemtemplate>  --%>                                 
                                </asp:templatefield>

                                
                            </Columns>


                        </asp:GridView>
                    </td>
                </tr>
            </table>
            </asp:Panel>
            


        </div>





    </main>

    

</asp:Content>


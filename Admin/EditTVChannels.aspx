<%@ Page Language="C#" MasterPageFile="~/Admin/AdminMaster.master" AutoEventWireup="true" CodeFile="EditTVChannels.aspx.cs" Inherits="Admin_EditTVChannelNew" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        .editTVChannel {
            float: left;
            width: 100%;
            font-family: open_sansregular;
                margin: 10px 0 200px 0;
        }

            .editTVChannel .title span {
                font-family: open_sansregular;
                letter-spacing: inherit;
                font-weight: 600;
                margin-top: 20px;
                margin-bottom: 10px;
                font-size: 30px;
                color: #323232;
                float:left;

            }

            .editTVChannel .tbTVChannel, .editTVChannel .tbaddTVChannel, .editTVChannel .gdTVChannel {
                width: 100%;
                float: left;
            }

        .footer {
            float: left;
            width: 100%;
        }

        .gdTVChannel th {
            padding: 10px;
        }

        .gdTVChannel td {
            padding: 5px 10px;
        }

        .tbTVChannel input[type="submit"], .tbTVChannel .lkbutton {
            padding: 5px 10px;
            background: #0f70b8;
            color: white;
            border: none;
            margin: 2px;
            border-radius: 2px;
            text-transform: uppercase;
                font-weight: 600;
        }
        .editTVChannel .gridheader {
    float: left;
    width: 100%;
}
        .editTVChannel .gridheader .title {
    float: left;
}
        .editTVChannel .gridheader .controls {
    float: right;
}
        .editTVChannel .gridheader .controls a {
    margin: 20px 0;
    float: left;
    background-color: #0f70b8;
    color: whitesmoke;
    padding: 10px 20px;
    text-transform: uppercase;
    font-weight: 600;
    border-radius: 2px;
}
        .gdTVChannel input[type="text"] {
    padding: 5px 10px;
}
        .tbaddTVChannel span {
    font-size: 16px;
    font-weight: 700;
}
        .tbaddTVChannel td.left {
    padding: 15px 80px 15px 10px;
}
      .tbaddTVChannel input[type="text"], .tbaddTVChannel textarea,.tbaddTVChannel select{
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
          .tbaddTVChannel input[type="radio"] {
    margin: 9px;
}
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <main class="main editTVChannel">
        <div class="container">
            <div class="gridheader">
                <div class="title"> 
                    <asp:Label ID="lblTVChannel" runat="server" Text="TV Channels"></asp:Label>
                    <a href="../TV/TVPackagesNew.aspx?menu=themepackmenu" class="page-link" target="_blank">
                        <img src="../images/pagelink.png" />
                    </a>
                    <asp:Label ID="lblTVChannelnew" runat="server" Text="Add a New TV Channel" Visible="false"></asp:Label>
                    <asp:Label ID="lblTVChannelEdit" runat="server" Text="Edit TV Channel" Visible="false"></asp:Label>
                  
                </div>
                <div class="controls">
                    <asp:LinkButton ID="lkAddNew" runat="server" Text="Add New" OnClick="lkAddNew_Click" CausesValidation="false"></asp:LinkButton>
                    <asp:LinkButton ID="lkCancel" visible="false" runat="server" Text="Cancel" OnClick="lkCancel_Click" CausesValidation="false"></asp:LinkButton>

                </div>
            </div>

            <asp:Panel ID="pnlist" runat="server">
                <table class="tbTVChannel" style="" align="center">               
                <tr>
                    <td>
                        <asp:GridView CssClass="gdTVChannel" ID="GridView1" runat="server" AutoGenerateColumns="False" OnRowDeleting="GridView1_RowDeleting" OnRowCommand="GridView1_RowCommand" >

                            <HeaderStyle BackColor="#006699" ForeColor="White" HorizontalAlign="Center" />
                            <PagerStyle HorizontalAlign="Center" />
                            <Columns>
                                 <asp:TemplateField HeaderText="Image">
                                    <ItemTemplate>
                                      <asp:Image ID="img_channel" runat="server" ImageUrl='<%#Eval("ImagePath")%>' />
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Channel Id">
                                    <ItemTemplate>
                                        <asp:Label ID="lbl_ChannelId" runat="server" Text='<%#Eval("ChannelId")%>'></asp:Label></ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Channel Name" >
                                    <ItemTemplate>
                                        <asp:Label ID="lbl_ChannelName" runat="server" Text='<%#Eval("ChannelName")%>' ></asp:Label></ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Channel Category" ItemStyle-Width="200px">
                                    <ItemTemplate>
                                        <asp:Label ID="lbl_ChannelCategory" runat="server" Text='<%#Eval("ChannelCategory")%>' ></asp:Label></ItemTemplate>                                   
                                </asp:TemplateField>

                                  <asp:TemplateField HeaderText="HD" ItemStyle-Width="200px">
                                    <ItemTemplate>
                                        <asp:Label ID="lbl_HD" runat="server" Text='<%#Eval("HD")%>'></asp:Label></ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Featuring">
                                    <ItemTemplate>
                                        <asp:Label ID="lbl_Featuring" runat="server" Text='<%#Eval("Featuring")%>' ></asp:Label></ItemTemplate>                                  
                                </asp:TemplateField>
                               
                                 <asp:TemplateField HeaderText="Bonus Channel">
                                    <ItemTemplate>
                                        <asp:Label ID="lbl_BonusChannel" runat="server" Text='<%#Eval("BonusChannel")%>' ></asp:Label></ItemTemplate>                                  
                                </asp:TemplateField>

                                 <asp:TemplateField HeaderText="Standalone">
                                    <ItemTemplate>
                                        <asp:Label ID="lbl_Standalone" runat="server" Text='<%#Eval("Standalone")%>' ></asp:Label></ItemTemplate>                                  
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Price ($)" >
                                    <ItemTemplate>
                                        <asp:Label ID="Label4" runat="server" Text='<%#Eval("Price")%>' ></asp:Label></ItemTemplate>                                  
                                </asp:TemplateField>

                                <asp:TemplateField >
                                    <ItemTemplate>
                                        <asp:Button ID="btn_Edit" runat="server" Text="Edit" CommandName="EditChannel" CommandArgument='<%#Eval("ChannelId")%>' />
                                    </ItemTemplate>                                   
                                </asp:TemplateField>

                                 <asp:templatefield itemstyle-width="50px" headertext="">
                    <itemtemplate>
                        <asp:linkbutton id="lbtnDelete" CssClass="lkbutton" runat="server" forecolor="whitesmoke" text="Delete" CausesValidation="false" CommandName="Delete" OnClientClick="return confirm('Are you sure you want to delete this Channel?');"></asp:linkbutton>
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
                 <table class="tbaddTVChannel" style="" align="center">
              
                <tr>
                    <td colspan="3">
                        <asp:Label ID="lblException" runat="server" Text="lblException" ForeColor="Red" Visible="false"></asp:Label>
                        <asp:Label ID="lblError" runat="server" Visible="False" ForeColor="Red"></asp:Label></td>
                </tr>

                <tr>
                    <td class="left">
                        <asp:Label ID="Label8" runat="server" Text="Name"></asp:Label></td>
                    <td>
                         <asp:TextBox ID="txtChannelName" runat="server" Width="170px" MaxLength="50"></asp:TextBox>
                    </td>
                       <td>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Name Required" ControlToValidate="txtChannelName" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator>

                    </td>
                    </tr>

                <tr>
                    <td class="left">
                        <asp:Label ID="Label9" runat="server" Text="Category"></asp:Label></td>
                    <td>
                        <asp:DropDownList ID="ddcategory" runat="server"></asp:DropDownList>                       
                    </td>
                    <td>
                    </td>
                
                </tr>
                <tr>
                    <td class="left">
                        <asp:Label ID="lblIsHD" runat="server" Text="Is HD"></asp:Label></td>
                    <td>
                        <asp:RadioButtonList ID="rbl_HD" runat="server" RepeatDirection="Horizontal" CellSpacing="20" RepeatLayout="table">
                            <asp:ListItem Text="Yes" Value="1"></asp:ListItem>
                            <asp:ListItem Text="No" Value="0"></asp:ListItem>
                        </asp:RadioButtonList>                        
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Is HD Required" ControlToValidate="rbl_HD" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>                       
                </tr>
                     <tr>
                    <td class="left">
                        <asp:Label ID="lbl_featuring" runat="server" Text="Featuring"></asp:Label></td>
                    <td>
                        <asp:RadioButtonList ID="rbl_Featuring" runat="server" RepeatDirection="Horizontal" CellSpacing="20" RepeatLayout="table">
                            <asp:ListItem Text="Yes" Value="1"></asp:ListItem>
                            <asp:ListItem Text="No" Value="0"></asp:ListItem>
                        </asp:RadioButtonList>                        
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="Featuring Required" ControlToValidate="rbl_Featuring" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>                       
                </tr>
                     <tr>
                    <td class="left">
                        <asp:Label ID="lbl_bonus" runat="server" Text="Bonus Channel"></asp:Label></td>
                    <td>
                        <asp:RadioButtonList ID="rbl_bonus" runat="server" RepeatDirection="Horizontal" CellSpacing="20" RepeatLayout="table">
                            <asp:ListItem Text="Yes" Value="1"></asp:ListItem>
                            <asp:ListItem Text="No" Value="0"></asp:ListItem>
                        </asp:RadioButtonList>                        
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ErrorMessage="Bonus Channel Required" ControlToValidate="rbl_bonus" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>                       
                </tr>
                     <tr>
                    <td class="left">
                        <asp:Label ID="lbl_Standalone" runat="server" Text="Standalone"></asp:Label></td>
                    <td>
                        <asp:RadioButtonList ID="rbl_Standalone" runat="server" RepeatDirection="Horizontal" CellSpacing="20" RepeatLayout="table">
                            <asp:ListItem Text="Yes" Value="1"></asp:ListItem>
                            <asp:ListItem Text="No" Value="0"></asp:ListItem>
                        </asp:RadioButtonList>                        
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ErrorMessage="Standalone Required" ControlToValidate="rbl_Standalone" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>                       
                </tr>
                <tr>
                    <td class="left">
                        <asp:Label ID="lblPrice" runat="server" Text=" Price"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtPrice" runat="server" Width="170px"></asp:TextBox>
                    </td>
                    <td><asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Price Required" ControlToValidate="txtPrice" ValidationGroup="c1" ForeColor="Red"></asp:RequiredFieldValidator></td>
                </tr>
              
                
                <tr>
                    <td class="left">
                        <asp:Label ID="lblImage" runat="server" Text="Image"></asp:Label>
                    </td>
                    <td>
                        <asp:Image ID="imgChannelImage" runat="server" />
                       <asp:FileUpload ID="fupImage" runat="server" onchange="ShowImagePreview(this);" />
                        <asp:RegularExpressionValidator id="FileUpLoadValidator" runat="server" ErrorMessage="Upload Jpegs and png only."   
                            ValidationExpression="^(([a-zA-Z]:)|(\\{2}\w+)\$?)(\\(\w[\w].*))(.jpg|.JPG|.png|.PNG)$"   
                            ControlToValidate="fupImage">  
                            </asp:RegularExpressionValidator> 
                    </td>
                    <td></td>
                </tr>
                <tr>
                    <td></td>
                    <td>
                        <asp:Button ID="btnAddChannel" CssClass="newbutton-big" runat="server" Text="Create" OnClick="btnAddChannel_Click" ValidationGroup="c1" />
                        <asp:Button ID="btnUpdateChannel" CssClass="newbutton-big" runat="server" Text="Update" OnClick="btnUpdateChannel_Click" ValidationGroup="c1" />
                    </td>
                    <td></td>
                </tr>
              

            </table>

            </asp:Panel>

           

        </div>





    </main>

     <script type="text/javascript">
        function ShowImagePreview(input) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();
                reader.onload = function (e) {
                    $('#<%=imgChannelImage.ClientID%>').prop('src', e.target.result)
                };
                reader.readAsDataURL(input.files[0]);
                }
            }
    </script>

</asp:Content>


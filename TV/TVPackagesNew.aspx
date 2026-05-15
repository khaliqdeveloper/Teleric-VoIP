<%@ Page Title="" Language="C#" MasterPageFile="~/TV/MasterPage.master" AutoEventWireup="true" CodeFile="TVPackagesNew.aspx.cs" Inherits="TV_TVPackages" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <%--  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css" />--%>
   <%-- <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>--%>
    <script>
        $(document).ready(function () {
            $('[data-toggle="popover"]').popover();
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="container">
        <h2>TV Packages</h2>
        <%-- <p>To make the tabs toggleable, add the data-toggle="tab" attribute to each link. Then add a .tab-pane class with a unique ID for every tab and wrap them inside a div element with class .tab-content.</p>--%>

        <ul class="nav nav-tabs">
            <li class="active packagesmenu"><a data-toggle="tab" href="#home">Packages</a></li>
            <li class="channelsmenu"><a data-toggle="tab" href="#menu1">Channels</a></li>
            <li class="themepackmenu"><a data-toggle="tab" href="#menu2">Theme Packs</a></li>

        </ul>

        <div class="tab-content">
            <div id="home" class="tab-pane fade in active">
                <%--<h2>HOME</h2>
      <p>Lorem ipsum dolor sit amet, consectetur adipisicing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.</p>--%>

                <div class="row">
                    <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                        <div class="row">
                            <div class="col-xs-12 col-sm-6 col-md-4 col-lg-4">
                                <div class="creative_design packages">
                                    <%--   <a href="#"><i class="icon dripicons-monitor"></i></a>--%>
                                    <h4>Economy</h4>
                                    <hr class="home2-hr" />
                                    <p class="big"> <asp:Label ID="lblEconomyTotalChannels" runat="server"></asp:Label>+ Channels <a href='ViewChannelsList.aspx'>View Channels</a></p>
                                    <p>Enjoy local and network TV, live sports + 1 bonus channel.</p>
                                    <br />

                                    <div class="form-group col-sm-10 pl-0 pr-0">
                                        <asp:TextBox ID="txtSearchEconomy" runat="server" class="form-control"></asp:TextBox><cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender11" runat="server" TargetControlID="txtSearchEconomy" WatermarkText="Search package for channel"></cc1:TextBoxWatermarkExtender>
                                    </div>
                                    <div class="col-sm-2 pl-0 pr-0">
                                        <asp:Button ID="Button5" runat="server" class="btn btn-default" Text="Go" data-toggle="modal" OnClick="Button5_Click" /></div>
                                    <%--data-target="#EconomySearchModal"--%>



                                    <p><strong>Featuring:</strong></p>
                                    <div>
                                        <p>List of Channels</p>



                                        <asp:DataList ID="DataList1" runat="server" BackColor="white" DataKeyField="ChannelId" HorizontalAlign="Justify" RepeatColumns="5">

                                            <ItemTemplate>
                                                <div>
                                                    <table>
                                                        <tr>
                                                            <td>
                                                                <div style="padding: 5px; border: .5px solid; border-color: #cac9c9; border-radius: 5px;">
                                                                    <a class="trigger-iframe" href='ViewDetails.aspx?Channel_Id=<%# Eval("ChannelId") %>&type=I&url=default3.aspx'>

                                                                        <asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ImagePath") %>' Width="40" Height="40" /></a>
                                                                </div>
                                                            </td>
                                                            <td>&nbsp;&nbsp;</td>
                                                        </tr>
                                                    </table>

                                                </div>
                                            </ItemTemplate>
                                        </asp:DataList>

                                    </div>
                                    <div class="fadeIn">
                                        <div class="bwide">
                                            <p><strong>Choice Of bonus Channels:</strong></p>
                                            <p>List of Bonus Channels</p>
                                            <asp:DataList ID="DataList12" runat="server" DataKeyField="ChannelId" HorizontalAlign="Justify" RepeatColumns="5">

                                                <ItemTemplate>
                                                    <div>
                                                        <table>
                                                            <tr>
                                                                <td>
                                                                    <div style="padding: 5px; border: .5px solid; border-color: #cac9c9; border-radius: 5px; background-color: white;">
                                                                        <a class="trigger-iframe" href='ViewDetails.aspx?Channel_Id=<%# Eval("ChannelId") %>&type=I&url=default3.aspx'>
                                                                            <asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ImagePath") %>' Width="40" Height="40" /></a>
                                                                    </div>
                                                                </td>
                                                                <td>&nbsp;&nbsp;</td>
                                                            </tr>
                                                        </table>
                                                    </div>
                                                </ItemTemplate>
                                            </asp:DataList>


                                            <br />

                                            <p><a href="ViewTVChannels.aspx">View All Bonus Channels</a></p>
                                            <%-- <p> <a href="#" data-toggle="popover" title="" data-content="Get a bonus channel of your choice2. Options include: CNN, Documentary, Travel & Escape and more.">What's a Bonus Channel</a></p>--%>
                                        </div>
                                        <div class="product_rght">

                                            <div class="ch_avail_btn ">
                                                <asp:DataList ID="DataList15" runat="server">
                                                    <ItemTemplate>
                                                        <h2><i class="fa fa-usd" aria-hidden="true"></i><%# Eval("PackageAmount") %><sup>/mo</sup></h2>
                                                        <a class="trigger-iframe" href="../TV.aspx">How to get it</a>
                                                    </ItemTemplate>
                                                </asp:DataList>
                                            </div>
                                        </div>
                                    </div>
                                    <br />
                                    <br />
                                    <br />
                                </div>
                            </div>
                            <div class="col-xs-12 col-sm-6 col-md-4 col-lg-4">
                                <div class="creative_design packages">

                                    <h4>Poplular </h4>
                                    <hr class="home2-hr" />
                                    <p class="big"><asp:Label ID="lblPopularTotalChannels" runat="server"></asp:Label>+ Channels<a href="ViewChannelsList.aspx">View Channels</a></p>
                                    <p>Everything in Select + movies, sports, and kids channels + 1 bonus channel.</p>
                                    <br />
                                    <div class="form-group col-sm-10 pl-0 pr-0">
                                        <asp:TextBox ID="txtSearchPopular" runat="server" class="form-control"></asp:TextBox><cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender1" runat="server" TargetControlID="txtSearchPopular" WatermarkText="Search package for channel"></cc1:TextBoxWatermarkExtender>
                                    </div>
                                    <div class="col-sm-2 pl-0 pr-0">
                                        <asp:Button ID="Button1" runat="server" class="btn btn-default" Text="Go" data-toggle="modal" OnClick="Button1_Click" /></div>
                                    <p><strong>Featuring:</strong></p>
                                    <div>
                                        <p>List of Channels</p>


                                        <asp:DataList ID="DataList10" runat="server" BackColor="White" DataKeyField="ChannelId" HorizontalAlign="Justify" RepeatColumns="5">

                                            <ItemTemplate>
                                                <div>
                                                    <table>
                                                        <tr>
                                                            <td>
                                                                <div style="padding: 5px; border: .5px solid; border-color: #cac9c9; border-radius: 5px;"><a class="trigger-iframe" href='ViewDetails.aspx?Channel_Id=<%# Eval("ChannelId") %>&type=I&url=default3.aspx'>
                                                                    <asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ImagePath") %>' Width="40" Height="40" /></a></div>
                                                            </td>
                                                            <td>&nbsp;&nbsp;</td>
                                                        </tr>
                                                    </table>

                                                </div>
                                            </ItemTemplate>
                                        </asp:DataList>

                                    </div>

                                    <div class="fadeIn">
                                        <div class="bwide">
                                            <p><strong>Choice Of bonus Channels:</strong></p>
                                            <p>List of Bonus Channels</p>

                                            <asp:DataList ID="DataList13" runat="server" DataKeyField="ChannelId" HorizontalAlign="Justify" RepeatColumns="5">

                                                <ItemTemplate>
                                                    <div>
                                                        <table>
                                                            <tr>
                                                                <td>
                                                                    <div style="padding: 5px; border: .5px solid; border-color: #cac9c9; border-radius: 5px; background-color: white;"><a href="#">
                                                                        <asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ImagePath") %>' Width="40" Height="40" /></a></div>
                                                                </td>
                                                                <td>&nbsp;&nbsp;</td>
                                                            </tr>
                                                        </table>

                                                    </div>
                                                </ItemTemplate>


                                            </asp:DataList><br />

                                            <p><a href="BonusChannels.aspx">View All Bonus Channels</a></p>
                                            <%-- <p> <a href="#" data-toggle="popover" title="" data-content="Get a bonus channel of your choice2. Options include: Comedy Channel, CI, Action and more.">What's a Bonus Channel</a></p>--%>
                                        </div>
                                        <div class="product_rght">

                                            <div class="ch_avail_btn ">
                                                <asp:DataList ID="DataList16" runat="server">
                                                    <ItemTemplate>
                                                        <h2><i class="fa fa-usd" aria-hidden="true"></i><%# Eval("PackageAmount") %><sup>/mo</sup></h2>
                                                        <a class="trigger-iframe" href="../TV.aspx">How to get it</a>
                                                    </ItemTemplate>
                                                </asp:DataList>
                                            </div>
                                        </div>
                                    </div>

                                    <br />
                                    <br />
                                    <br />
                                </div>
                            </div>
                            <div class="col-xs-12 col-sm-6 col-md-4 col-lg-4">
                                <div class="creative_design packages">

                                    <h4>Premier</h4>

                                    <hr class="home2-hr" />
                                    <p class="big"><asp:Label ID="lblPremierTotalChannels" runat="server"></asp:Label>+ Channels<a href="ViewChannelsList.aspx">View Channels</a></p>
                                    <p>Everything in Popular + our widest selection of movie and lifestyle channels + 1 bonus channel.</p>
                                    <br />
                                    <div class="form-group col-sm-10 pl-0 pr-0">
                                        <asp:TextBox ID="txtSearchPremier" runat="server" class="form-control"></asp:TextBox><cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender2" runat="server" TargetControlID="TextBox2" WatermarkText="Search package for channel"></cc1:TextBoxWatermarkExtender>
                                    </div>
                                    <div class="col-sm-2 pl-0 pr-0">
                                        <asp:Button ID="Button2" runat="server" class="btn btn-default" Text="Go" data-toggle="modal" OnClick="Button2_Click" /></div>
                                    <p><strong>Featuring:</strong></p>
                                    <div>
                                        <p>List of Channels</p>


                                        <asp:DataList ID="DataList11" runat="server" BackColor="White" DataKeyField="ChannelId" HorizontalAlign="Justify" RepeatColumns="5">

                                            <ItemTemplate>
                                                <div>
                                                    <table>
                                                        <tr>
                                                            <td>
                                                                <div style="padding: 5px; border: .5px solid; border-color: #cac9c9; border-radius: 5px;"><a class="trigger-iframe" href='ViewDetails.aspx?Channel_Id=<%# Eval("ChannelId") %>&type=I&url=default3.aspx'>
                                                                    <asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ImagePath") %>' Width="40" Height="40" /></a></div>
                                                            </td>
                                                            <td>&nbsp;&nbsp;</td>
                                                        </tr>
                                                    </table>

                                                </div>
                                            </ItemTemplate>
                                        </asp:DataList>

                                    </div>

                                    <div class="fadeIn">
                                        <div class="bwide">
                                            <p><strong>Choice Of bonus Channels:</strong></p>
                                            <p>List of Bonus Channels</p>
                                            <asp:DataList ID="DataList14" runat="server" DataKeyField="ChannelId" HorizontalAlign="Justify" RepeatColumns="5">
                                                <ItemTemplate>
                                                    <div>

                                                        <table>
                                                            <tr>
                                                                <td>
                                                                    <div style="padding: 5px; border: .5px solid; border-color: #cac9c9; border-radius: 5px; background-color: white;"><a class="trigger-iframe" href='ViewDetails.aspx?Channel_Id=<%# Eval("ChannelId") %>&type=I&url=default3.aspx'>
                                                                        <asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ImagePath") %>' Width="40" Height="40" /></a></div>
                                                                </td>
                                                                <td>&nbsp;&nbsp;</td>
                                                            </tr>
                                                        </table>

                                                    </div>
                                                </ItemTemplate>


                                            </asp:DataList><br />

                                            <p><a href="BonusChannelsPremier.aspx">View All Bonus Channels</a></p>
                                            <%-- <p>    <a href="#">What's a Bonus Channel</a></p>--%>
                                            <%-- <p> <a href="#" data-toggle="popover" title="" data-content="Get a bonus channel of your choice2. Options include: DejaView, Smithsonian Channel, TLN and more.">What's a Bonus Channel</a></p>--%>
                                        </div>
                                        <div class="product_rght">

                                            <div class="ch_avail_btn ">
                                                <asp:DataList ID="DataList17" runat="server">
                                                    <ItemTemplate>
                                                        <h2><i class="fa fa-usd" aria-hidden="true"></i><%# Eval("PackageAmount") %><sup>/mo</sup></h2>
                                                        <a class="trigger-iframe" href="../TV.aspx">How to get it</a>
                                                    </ItemTemplate>
                                                </asp:DataList>
                                            </div>
                                        </div>
                                    </div>
                                    <br />
                                    <br />
                                    <br />
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div id="menu1" class="tab-pane fade">

                <div class="row">
                    <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">

                        <%--   <div id="SearchChannels">
                                <asp:Label ID="Label1" runat="server" Text="Sort Channels by"></asp:Label>
                                <asp:DropDownList  ID="drpOption" class="form-control" runat="server" Width="250px" AutoPostBack="True" OnSelectedIndexChanged="drpOption_SelectedIndexChanged" >
                                    <asp:ListItem>Select any option</asp:ListItem>
                                       <asp:ListItem Value="A - Z">A - Z</asp:ListItem>
                                    <asp:ListItem Value="Category">Category</asp:ListItem>
                                          <asp:ListItem Value="Packages">Packages</asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                        --%>
                        <!--
                                <table style=" border-style: double; border-color: #003300; #0000FF; width:800px; border-top-width: thin; border-right-width: thin; border-bottom-width: thin; border-left-width: thin;" align="center" >
                    <tr><td colspan="2">&nbsp;</td></tr>
                  <tr><td colspan="2">
        <asp:Label ID="lblException" runat="server" Text="Label" Visible="false"></asp:Label>
      </td></tr>
     <tr>  <td>&nbsp;&nbsp;&nbsp;&nbsp;
            </td>
            <td>
                  &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td></tr>
                   <tr><td>&nbsp;</td></tr>
               </table> 
               -->

                        <div id="channels">


                            <table class="table">
                                <thead>
                                    <tr>
                                        <th width="20%">Channels</th>
                                        <th width="16%">Economy<br />
                                            $<asp:Label ID="lblEconomyprice" runat="server"></asp:Label>/mo<br />
                                            <asp:Label ID="lblEconomyTotalChannels2" runat="server"></asp:Label>+ Channels
                                            <asp:Button ID="Button3" runat="server" Text="Select" class="btn btn-head" OnClick="Button3_Click" /></th>
                                        <th width="16%">Popular<br />
                                            $<asp:Label ID="lblPopularPrice" runat="server"></asp:Label>/mo<br />
                                            <asp:Label ID="lblPopularTotalChannels2" runat="server"></asp:Label>+ Channels
                                            <asp:Button ID="Button4" runat="server" Text="Select" class="btn btn-head" OnClick="Button4_Click" /></th>
                                        <th width="16%">Premier<br />
                                            $<asp:Label ID="lblPremierPrice" runat="server"></asp:Label>/mo<br />
                                            <asp:Label ID="lblPremierTotalChannels2" runat="server"></asp:Label>+ Channels
                                            <asp:Button ID="Button6" runat="server" Text="Select" class="btn btn-head" OnClick="Button6_Click" /></th>
                                        <%--<th width="16%">Standalone</th>--%>
                                        <th width="16%">Theme Pack</th>
                                    </tr>
                                </thead>
                                <asp:DataList ID="DataList18" runat="server" RepeatLayout="Flow" RepeatDirection="Horizontal">
                                    <ItemTemplate>
                                        <tbody>

                                            <tr>
                                                <td width="20%" class="limg">
                                                    <div class="d-inline-block one">
                                                        <asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ImagePath") %>' class="img-responsive clogo" /></div>
                                                    <br />
                                                    <div class="d-inline-block two"><a href="#">
                                                        <asp:Label ID="Label1" runat="server" Text='<%# Eval("ChannelName") %>'></asp:Label></div>
                                                </td>
                                                <td width="16%">
                                                    <img src="/TV/ImageUpload/checked.svg" runat="server" visible='<%#Eval("Economy")%>' class="img-responsive tick" /></td>
                                                <td width="16%">
                                                    <img src="/TV/ImageUpload/checked.svg" runat="server" visible='<%#Eval("Popular")%>' class="img-responsive tick" /></td>
                                                <td width="16%">
                                                    <img src="/TV/ImageUpload/checked.svg" runat="server" visible='<%#Eval("Premier")%>' class="img-responsive tick" /></td>
                                                <%--<td width="16%"><img runat="server" src="/TV/ImageUpload/checked.svg" visible='<%# Eval("Standalone")!=null?(bool)Eval("Standalone"):false %>' class="img-responsive tick" />

                                                </td>--%>
                                                <td width="16%"><a href="ThemePack.aspx">Theme Pack details</a></td>
                                            </tr>

                                        
                                        </tbody>
                                    </ItemTemplate>
                                </asp:DataList>
                            </table>



                            <%--<asp:GridView ID="GridView1" runat="server" DataKeyNames="Channel_Id" AutoGenerateColumns="False" PageSize="15"  AllowPaging="True"  OnPageIndexChanging="GridView1_PageIndexChanging"   >
      
        <HeaderStyle BackColor="#0066CC" ForeColor="White" Font-Overline="False"  HorizontalAlign="Center" />
            <FooterStyle BackColor="#0066CC" Font-Bold="True" ForeColor="White" />
           <PagerStyle BackColor="#0066CC" ForeColor="White" HorizontalAlign="Center" />
           <Columns>
                  <asp:TemplateField HeaderText="Channel"  HeaderStyle-Width="120px"  ><ItemStyle  HorizontalAlign="Center"  />
                
                <ItemTemplate>
                    <asp:Image ImageUrl='<%# Bind("imageName") %>' Width="120px" runat="server" ID="image" />
                   <%-- <asp:Label ID="Label4" runat="server" Text='<%# Bind("imageName") %>'></asp:Label>-
                </ItemTemplate>
                </asp:TemplateField>
                  <asp:TemplateField HeaderText="Basic / Internet Plus 10+"  HeaderStyle-Width="250px" ><ItemStyle  HorizontalAlign="Center" />
                      
            <ItemTemplate><asp:CheckBox ID="CheckBox1" runat="server"   Checked='<%# Eval("BasicPlus") %>' Enabled="false" Width="150px"   /></ItemTemplate>
                           </asp:TemplateField>
                 <asp:TemplateField HeaderText="Economy 100+"  HeaderStyle-Width="250px" ><ItemStyle  HorizontalAlign="Center" />
            <ItemTemplate><asp:CheckBox ID="CheckBox2" runat="server"  Checked='<%# Eval("Economy") %>' Enabled="false" Width="100px"/></ItemTemplate>
  
            </asp:TemplateField>
                  <asp:TemplateField HeaderText="Starter 140+"  HeaderStyle-Width="250px"><ItemStyle  HorizontalAlign="Center" />
            <ItemTemplate><asp:CheckBox ID="CheckBox3" runat="server"  Checked='<%# Eval("Starter") %>' Enabled="false" Width="100px"/></ItemTemplate>

            </asp:TemplateField>
               <asp:TemplateField HeaderText="Preffered 220+" HeaderStyle-Width="250px"><ItemStyle  HorizontalAlign="Center" />
            <ItemTemplate><asp:CheckBox ID="CheckBox4" runat="server"  Checked='<%# Eval("Preffered") %>' Enabled="false" Width="100px"/></ItemTemplate>

            </asp:TemplateField>
                  <asp:TemplateField HeaderText="Preffered Plus 230+"  HeaderStyle-Width="250px"><ItemStyle  HorizontalAlign="Center" />
            <ItemTemplate><asp:CheckBox ID="CheckBox5" runat="server"  Checked='<%# Eval("PrefferedPlus") %>' Enabled="false" Width="120px"/></ItemTemplate>

            </asp:TemplateField>
                <asp:TemplateField HeaderText="Premier 260+"  HeaderStyle-Width="250px"><ItemStyle  HorizontalAlign="Center" />
            <ItemTemplate><asp:CheckBox ID="CheckBox6" runat="server"  Checked='<%# Eval("Premier") %>' Enabled="false" Width="100px" /></ItemTemplate>
                
            </asp:TemplateField>
                
                  
               </Columns>
              <PagerSettings FirstPageText="First" LastPageText="Last" Mode="NextPreviousFirstLast" NextPageText="Next" PreviousPageText="Previous" />
    </asp:GridView>--%>
                        </div>
                    </div>
                </div>
            </div>
            <div id="menu2" class="tab-pane fade">
                <div class="h30 clearfix"></div>

                <div class="tb_full_list">
                    <h4>SPORTS</h4>
                    <p>Included Channels</p>
                    <%--  <ul class="ch_list">
      <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/espn2hd.png" /></a></li>
      <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/espndeportes.png" /></a></li>
      <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/foxdeportes.png" /></a></li>
      </ul>--%>

                    <asp:DataList ID="DataList2" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" HorizontalAlign="Justify" RepeatColumns="5">

                        <ItemTemplate>
                            <div>
                                <table>
                                    <tr>
                                        <td>
                                            <div style="padding-right: 20px;"><a href='ViewDetails.aspx?Channel_Id=<%# Eval("ChannelId") %>&type=I&url=default3.aspx' class="thumbnail">
                                                <asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ImagePath") %>' /></a></div>
                                        </td>
                                    </tr>
                                </table>

                            </div>

                        </ItemTemplate>

                    </asp:DataList>

                </div>

                <div class="tb_full_list">
                    <h4>ENTERTAINMENT</h4>
                    <p>Included Channels</p>
                    <%-- <ul class="ch_list">
 <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/amc.png" /></a></li>
      <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/axstv.png" /></a></li>--%>


                    <asp:DataList ID="DataList3" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" HorizontalAlign="Justify" RepeatColumns="5" CellPadding="2">
                        <ItemTemplate>
                            <div>
                                <table>
                                    <tr>
                                        <td>
                                            <div style="padding-right: 20px;"><a href='ViewDetails.aspx?Channel_Id=<%# Eval("ChannelId") %>&type=I&url=default3.aspx' class="thumbnail">
                                                <asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ImagePath") %>' /></a></div>
                                        </td>
                                    </tr>
                                </table>

                            </div>

                        </ItemTemplate>
                    </asp:DataList>

                </div>

                <div class="tb_full_list">
                    <h4>KIDS & FAMILY</h4>
                    <p>Included Channels</p>
                    <%--<ul class="ch_list">
      <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/animalplanet.png" /></a></li>
      </ul>--%>

                    <asp:DataList ID="DataList4" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" HorizontalAlign="Justify" RepeatColumns="5">
                        <ItemTemplate>
                            <div>
                                <table>
                                    <tr>
                                        <td>
                                            <div style="padding-right: 20px;"><a href='ViewDetails.aspx?Channel_Id=<%# Eval("ChannelId") %>&type=I&url=default3.aspx' class="thumbnail">
                                                <asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ImagePath") %>' /></a></div>
                                        </td>
                                    </tr>
                                </table>

                            </div>

                        </ItemTemplate>
                    </asp:DataList>

                </div>

                <div class="tb_full_list">
                    <h4>NEWS</h4>
                    <p>Included Channels</p>
                    <%-- <ul class="ch_list">
      <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/bbcamericahd.png" /></a></li>
      <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/destinationamerica.png" /></a></li>
      <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/destinationamericahd.png" /></a></li>
      <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/cspan.png" /></a></li>
      <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/cspan2.png" /></a></li>
      <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/cnbc.png" /></a></li>
      </ul>--%>

                    <asp:DataList ID="DataList5" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" HorizontalAlign="Justify" RepeatColumns="5">
                        <ItemTemplate>
                            <div>
                                <table>
                                    <tr>
                                        <td>
                                            <div style="padding-right: 20px;"><a href='ViewDetails.aspx?Channel_Id=<%# Eval("ChannelId") %>&type=I&url=default3.aspx' class="thumbnail">
                                                <asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ImagePath") %>' /></a></div>
                                        </td>
                                    </tr>
                                </table>

                            </div>

                        </ItemTemplate>
                    </asp:DataList>

                </div>

                <div class="tb_full_list">
                    <h4>LOCAL</h4>
                    <p>Included Channels</p>
                    <%-- <ul class="ch_list">
      <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/espn2.png" /></a></li>
      <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/americanheroeschannel.png" /></a></li>
      </ul>--%>

                    <asp:DataList ID="DataList6" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" HorizontalAlign="Justify" RepeatColumns="5">
                        <ItemTemplate>
                            <div>
                                <table>
                                    <tr>
                                        <td>
                                            <div style="padding-right: 20px;"><a href='ViewDetails.aspx?Channel_Id=<%# Eval("ChannelId") %>&type=I&url=default3.aspx' class="thumbnail">
                                                <asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ImagePath") %>' /></a></div>
                                        </td>
                                    </tr>
                                </table>

                            </div>

                        </ItemTemplate>
                    </asp:DataList>

                </div>

                <div class="tb_full_list">
                    <h4>PREMIUMS</h4>
                    <p>Included Channels</p>
                    <%--  <ul class="ch_list">
      <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/actionmaxeast.png" /></a></li>
      </ul>--%>

                    <asp:DataList ID="DataList7" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" HorizontalAlign="Justify" RepeatColumns="5">
                        <ItemTemplate>
                            <div>
                                <table>
                                    <tr>
                                        <td>
                                            <div style="padding-right: 20px;"><a href='ViewDetails.aspx?Channel_Id=<%# Eval("ChannelId") %>&type=I&url=default3.aspx' class="thumbnail">
                                                <asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ImagePath") %>' /></a></div>
                                        </td>
                                    </tr>
                                </table>

                            </div>

                        </ItemTemplate>
                    </asp:DataList>

                </div>

                <div class="tb_full_list">
                    <h4>MOVIES</h4>
                    <p>Included Channels</p>

                    <asp:DataList ID="DataList8" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" HorizontalAlign="Justify" RepeatColumns="5">
                        <ItemTemplate>
                            <div>
                                <table>
                                    <tr>
                                        <td>
                                            <div style="padding-right: 20px;"><a href='ViewDetails.aspx?Channel_Id=<%# Eval("ChannelId") %>&type=I&url=default3.aspx' class="thumbnail">
                                                <asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ImagePath") %>' /></a></div>
                                        </td>
                                    </tr>
                                </table>

                            </div>

                        </ItemTemplate>
                    </asp:DataList>

                </div>

                <div class="tb_full_list">
                    <h4>MUSIC</h4>
                    <p>Included Channels</p>

                    <asp:DataList ID="DataList9" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" HorizontalAlign="Justify" RepeatColumns="5">
                        <ItemTemplate>
                            <div>
                                <table>
                                    <tr>
                                        <td>
                                            <div style="padding-right: 20px;"><a href='ViewDetails.aspx?Channel_Id=<%# Eval("ChannelId") %>&type=I&url=default3.aspx' class="thumbnail">
                                                <asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ImagePath") %>' /></a></div>
                                        </td>
                                    </tr>
                                </table>

                            </div>

                        </ItemTemplate>
                    </asp:DataList>

                </div>

            </div>

        </div>
    </div>


    <!-- Modal -->
    <div class="modal fade" id="channelPop" tabindex="-1" role="dialog" aria-labelledby="channelPop">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                    <h4 class="modal-title">Channel Name</h4>
                </div>
                <div class="modal-body">
                    <div class="col-xs-12 col-md-3">
                        <img id="popimg" src="http://sandbox.iteleric.com/ImageUpload/actionmaxeast.png" class="img-responsive" />
                    </div>
                    <div class="col-xs-12 col-md-9">
                        <p>Sportsnet broadcasts National NHL games including Hockey Night in Canada and the Stanley Cup Playoffs. It is home to all 162 Toronto Blue Jays regular season games, MLB playoffs and the World Series, CHL, NFL, Toronto Raptors, NBA, Grand Slam of Curling and more.</p>
                    </div>
                    <div class="clearfix"></div>
                </div>
            </div>
        </div>
    </div>


    <div class="modal fade" id="EconomySearchModal" role="dialog">
        <div class="modal-dialog modal-lg">

            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                    <h4 class="modal-title">Unfortunately that channel is not in this package.</h4>
                </div>
                <div class="modal-body">
                    <p>However, your search for the channel may have results in another TV package.</p>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
                </div>
            </div>
        </div>
    </div>
    <div class="modal fade" id="EconomySearchModal1" role="dialog">
        <div class="modal-dialog modal-lg">

            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                    <h4 class="modal-title">Channel List</h4>
                </div>
                <div class="modal-body">
                    <asp:DataList ID="DataList19" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" HorizontalAlign="Justify" RepeatColumns="5" CellPadding="2">
                        <ItemTemplate>
                            <div>
                                <table>
                                    <tr>
                                        <td>
                                            <div style="padding-right: 20px;"><a href='ViewDetails.aspx?Channel_Id=<%# Eval("CID") %>&type=I&url=default3.aspx' class="thumbnail">
                                                <asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ChannelImage") %>' /></a></div>
                                        </td>
                                    </tr>
                                </table>

                            </div>

                        </ItemTemplate>
                    </asp:DataList>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
                </div>
            </div>
        </div>
    </div>


    <div class="modal fade" id="PopularSearchModal" role="dialog">
        <div class="modal-dialog modal-lg">

            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                    <h4 class="modal-title">Channel List</h4>
                </div>
                <div class="modal-body">
                    <asp:DataList ID="DataList20" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" HorizontalAlign="Justify" RepeatColumns="5" CellPadding="2">
                        <ItemTemplate>
                            <div>
                                <table>
                                    <tr>
                                        <td>
                                            <div style="padding-right: 20px;"><a href='ViewDetails.aspx?Channel_Id=<%# Eval("CID") %>&type=I&url=default3.aspx' class="thumbnail">
                                                <asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ChannelImage") %>' /></a></div>
                                        </td>
                                    </tr>
                                </table>

                            </div>

                        </ItemTemplate>
                    </asp:DataList>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
                </div>
            </div>
        </div>
    </div>


    <div class="modal fade" id="PremierSearchModal" role="dialog">
        <div class="modal-dialog modal-lg">

            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                    <h4 class="modal-title">Channel List</h4>
                </div>
                <div class="modal-body">
                    <asp:DataList ID="DataList21" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" HorizontalAlign="Justify" RepeatColumns="5" CellPadding="2">
                        <ItemTemplate>
                            <div>
                                <table>
                                    <tr>
                                        <td>
                                            <div style="padding-right: 20px;"><a href='ViewDetails.aspx?Channel_Id=<%# Eval("CID") %>&type=I&url=default3.aspx' class="thumbnail">
                                                <asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ChannelImage") %>' /></a></div>
                                        </td>
                                    </tr>
                                </table>

                            </div>

                        </ItemTemplate>
                    </asp:DataList>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
                </div>
            </div>
        </div>
    </div>

    <div class="modal fade" id="PopularBonusModal" role="dialog">
        <div class="modal-dialog modal-sm">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                    <h4 class="modal-title"></h4>
                </div>
                <div class="modal-body">
                    <p>Get a bonus channel of your choice2. Options include: Comedy Channel, CI, Action and more.</p>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
                </div>
            </div>
        </div>
    </div>

    <div class="modal fade" id="PremierBonusModal" role="dialog">
        <div class="modal-dialog modal-sm">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                    <h4 class="modal-title"></h4>
                </div>
                <div class="modal-body">
                    <p>Get a bonus channel of your choice2. Options include: Comedy Channel, CI, Action and more.</p>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
                </div>
            </div>
        </div>
    </div>

    <script>
        // script for reading query string and opening the requested section
        function getUrlVars() {
            var vars = [], hash;
            var hashes = window.location.href.slice(window.location.href.indexOf('?') + 1).split('&');
            for (var i = 0; i < hashes.length; i++) {
                hash = hashes[i].split('=');
                vars.push(hash[0]);
                vars[hash[0]] = hash[1];
            }
            return vars;
        }


        $(document).ready(function () {

            var menu = getUrlVars()["menu"];
            debugger;
            if (menu != null || menu != undefined) {
                if (menu == "packagesmenu") {
                    $('.packagesmenu a').click();
                }
                else if (menu == "channelsmenu") {
                    $('.channelsmenu a').click();
                }
                else if (menu == "themepackmenu") {
                    $('.themepackmenu a').click();
                }
            }
        });


    </script>

</asp:Content>


<%@ Page Title="" Language="C#" MasterPageFile="~/TV/MasterPage.master" AutoEventWireup="true" CodeFile="Default3.aspx.cs" Inherits="TV_Default3" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <div class="container pt-5 pb-5">
  <h2>TV Packages</h2>9
 <%-- <p>To make the tabs toggleable, add the data-toggle="tab" attribute to each link. Then add a .tab-pane class with a unique ID for every tab and wrap them inside a div element with class .tab-content.</p>--%>

  <ul class="nav nav-tabs pack_tabs">
    <li class="active"><a data-toggle="tab" href="#home">Packages</a></li>
    <li><a data-toggle="tab" href="#menu1">Channels</a></li>
    <li><a data-toggle="tab" href="#menu2">Theme Packs</a></li>
   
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
                                               <h4>Select</h4>
                                                  <hr class="home2-hr"/>
                                            <p class="big">100+ Channels <a class="trigger-iframe" href='ViewTVChannels.aspx'>View Channels</a></p>
                                            <p>Enjoy local and network TV, live sports + 1 bonus channel.</p><br />
                                            
                                           <div class="form-group col-sm-10 pl-0 pr-0"><asp:TextBox ID="TextBox11" runat="server" class="form-control"></asp:TextBox><cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender11" runat="server" TargetControlID="TextBox11" WatermarkText="Search package for channel" ></cc1:TextBoxWatermarkExtender></div><div class="col-sm-2 pl-0 pr-0"><asp:Button ID="Button5" runat="server" class="btn btn-default" Text="Go" /></div>
                                             
                                                    
                                                    
                                                 <p><strong>Featuring:</strong></p>
                                            <div>
                                                <p>List of Channels</p>
                                                <ul class="ch_list">
                                                <li><a href="#" data-toggle="modal" data-target="#channelPop"><img src="http://sandbox.iteleric.com/ImageUpload/actionmaxeast.png" /></a></li>
                                                <li><a href="#" data-toggle="modal" data-target="#channelPop"><img src="http://sandbox.iteleric.com/ImageUpload/espn2hd.png" /></a></li>
                                                <li><a href="#" data-toggle="modal" data-target="#channelPop"><img src="http://sandbox.iteleric.com/ImageUpload/americanheroeschannel.png" /></a></li>
                                                <li><a href="#" data-toggle="modal" data-target="#channelPop"><img src="http://sandbox.iteleric.com/ImageUpload/cnbc.png" /></a></li>
                                                <li><a href="#" data-toggle="modal" data-target="#channelPop"><img src="http://sandbox.iteleric.com/ImageUpload/amc.png" /></a></li>
                                                </ul>
                                                
                                                <!--
                                                  <asp:DataList ID="DataList1" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" CellPadding="1" CellSpacing="2"
                                DataKeyField="CID"  HorizontalAlign="Justify" RepeatColumns="5" GridLines="Both"  >

                                <ItemTemplate>
                                 <div >
                                        <asp:Image ID="Image1" runat="server" ImageUrl='<%# Eval("ChannelImage") %>'  Width="60px" BorderStyle="Solid" BorderColor="Black" /></div>&nbsp;
                                </ItemTemplate>
                                    </asp:DataList>
                                    -->
                                            </div>
                                            <div class="fadeIn">
                                            <div class="bwide">
                                            <p><strong>Choice Of bonus Channels:</strong></p>
                                                <p>List of Bonus Channels</p>
                                                <ul class="ch_list">
                                                <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/actionmaxeast.png" /></a></li>
                                                <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/espn2hd.png" /></a></li>
                                                <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/americanheroeschannel.png" /></a></li>
                                                <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/cnbc.png" /></a></li>
                                                <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/amc.png" /></a></li>
                                                </ul>
                                               <p> <a href="#">View All Bonus Channels</a></p>
                                               <p>    <a href="#">What's a Bonus Channel</a></p>
                                            </div>
                                                 <div class="product_rght">
                                               
                                                        <div class="ch_avail_btn ">
                                                             <h2><i class="fa fa-usd" aria-hidden="true"></i><%# Eval("PackageAmount", "{0:,00}") %><sup>.00/mo</sup></h2>
                                                            <a class="trigger-iframe" href='<%--CheckAvailability.aspx?cartid=<%# Eval("PackageId") %>&type=I&url=internet.aspx--%>'>How to get it</a>
                                                        </div></div>
                                            </div>
                                                         <br /><br /><br />
                                                                  </div>
                                                               </div>
                                                          <div class="col-xs-12 col-sm-6 col-md-4 col-lg-4">
                                                      <div class="creative_design packages">
                                                
                                           <h4>Poplular </h4>
                                                           <hr class="home2-hr"/>
                                             <p class="big">130+ Channels<a href="#">View Channels</a></p>
                                            <p>Everything in Select + movies, sports, and kids channels + 1 bonus channel.</p><br />
                                             <div class="form-group col-sm-10 pl-0 pr-0"><asp:TextBox ID="TextBox1" runat="server" class="form-control"></asp:TextBox><cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender1" runat="server" TargetControlID="TextBox1" WatermarkText="Search package for channel" ></cc1:TextBoxWatermarkExtender></div><div class="col-sm-2 pl-0 pr-0"><asp:Button ID="Button1" runat="server" class="btn btn-default" Text="Go" /></div>
                                                 <p><strong>Featuring:</strong></p>
                                                           <div>
                                                <p>List of Channels</p>
                                                <ul class="ch_list">
                                                <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/actionmaxeast.png" /></a></li>
                                                <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/espn2hd.png" /></a></li>
                                                <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/americanheroeschannel.png" /></a></li>
                                                <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/cnbc.png" /></a></li>
                                                <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/amc.png" /></a></li>
                                                </ul>
                                                <!--
                                                  <asp:DataList ID="DataList10" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" CellPadding="1" CellSpacing="2"
                                DataKeyField="CID"  HorizontalAlign="Justify" RepeatColumns="5" GridLines="Both">

                                <ItemTemplate>
                                 <div >
                                        <asp:Image ID="Image1" runat="server" ImageUrl='<%# Eval("ChannelImage") %>'  Width="60px" BorderStyle="Solid" BorderColor="Black" /></div>&nbsp;
                                </ItemTemplate>
                                    </asp:DataList>
                                    -->
                                            </div>
                                            
                                            <div class="fadeIn">
                                            <div class="bwide">
                                            <p><strong>Choice Of bonus Channels:</strong></p>
                                                <p>List of Bonus Channels</p>
                                                <ul class="ch_list">
                                                <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/actionmaxeast.png" /></a></li>
                                                <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/espn2hd.png" /></a></li>
                                                <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/americanheroeschannel.png" /></a></li>
                                                <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/cnbc.png" /></a></li>
                                                <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/amc.png" /></a></li>
                                                </ul>
                                               <p> <a href="#">View All Bonus Channels</a></p>
                                               <p>    <a href="#">What's a Bonus Channel</a></p>
                                            </div>
                                                 <div class="product_rght">
                                               
                                                        <div class="ch_avail_btn ">
                                                             <h2><i class="fa fa-usd" aria-hidden="true"></i><%# Eval("PackageAmount", "{0:,00}") %><sup>.00/mo</sup></h2>
                                                            <a class="trigger-iframe" href='<%--CheckAvailability.aspx?cartid=<%# Eval("PackageId") %>&type=I&url=internet.aspx--%>'>How to get it</a>
                                                        </div></div>
                                            </div>
                                     
                               <br /><br /><br />
                    </div>
                         </div>
                              <div class="col-xs-12 col-sm-6 col-md-4 col-lg-4">
                                    <div class="creative_design packages">
                                         
                                               <h4>Premier</h4>
                                                  
                                         <hr class="home2-hr"/>
                                             <p class="big">170+ Channels<a href="#">View Channels</a></p>
                                            <p>Everything in Popular + our widest selection of movie and lifestyle channels + 1 bonus channel.</p><br />
                                             <div class="form-group col-sm-10 pl-0 pr-0"><asp:TextBox ID="TextBox2" runat="server" class="form-control"></asp:TextBox><cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender2" runat="server" TargetControlID="TextBox2" WatermarkText="Search package for channel" ></cc1:TextBoxWatermarkExtender></div><div class="col-sm-2 pl-0 pr-0"><asp:Button ID="Button2" runat="server" class="btn btn-default" Text="Go" /></div>
                                                 <p><strong>Featuring:</strong></p>
                                         <div>
                                                <p>List of Channels</p>
                                                <ul class="ch_list">
                                                <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/actionmaxeast.png" /></a></li>
                                                <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/espn2hd.png" /></a></li>
                                                <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/americanheroeschannel.png" /></a></li>
                                                <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/cnbc.png" /></a></li>
                                                <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/amc.png" /></a></li>
                                                </ul>
                                                <!--
                                                  <asp:DataList ID="DataList11" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" CellPadding="1" CellSpacing="2"
                                DataKeyField="CID"  HorizontalAlign="Justify" RepeatColumns="5" GridLines="Both">

                                <ItemTemplate>
                                 <div >
                                        <asp:Image ID="Image1" runat="server" ImageUrl='<%# Eval("ChannelImage") %>'  Width="60px" BorderStyle="Solid" BorderColor="Black" /></div>&nbsp;
                                </ItemTemplate>
                                    </asp:DataList>
                                    -->
                                            </div>
                                            
                                            <div class="fadeIn">
                                            <div class="bwide">
                                           <p><strong>Choice Of bonus Channels:</strong></p>
                                                <p>List of Bonus Channels</p>
                                                <ul class="ch_list">
                                                <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/actionmaxeast.png" /></a></li>
                                                <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/espn2hd.png" /></a></li>
                                                <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/americanheroeschannel.png" /></a></li>
                                                <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/cnbc.png" /></a></li>
                                                <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/amc.png" /></a></li>
                                                </ul>
                                               <p> <a href="#">View All Bonus Channels</a></p>
                                               <p>    <a href="#">What's a Bonus Channel</a></p>
                                            </div>
                                                 <div class="product_rght">
                                               
                                                        <div class="ch_avail_btn ">
                                                             <h2><i class="fa fa-usd" aria-hidden="true"></i><%# Eval("PackageAmount", "{0:,00}") %><sup>.00/mo</sup></h2>
                                                            <a class="trigger-iframe" href='<%--CheckAvailability.aspx?cartid=<%# Eval("PackageId") %>&type=I&url=internet.aspx--%>'>How to get it</a>
                                                        </div></div>
                                            </div>
                                                  <br /><br /><br />
                                            </div>
                                      </div>
                               </div></div></div></div>
    <div id="menu1" class="tab-pane fade">
      <h3>Menu 1</h3>
                        <div class="row">
                            <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">

                                <div id="SearchChannels">
                                <asp:Label ID="Label1" runat="server" Text="Sort Channels by"></asp:Label>
                                <asp:DropDownList  ID="drpOption" class="form-control" runat="server" Width="250px" AutoPostBack="True" OnSelectedIndexChanged="drpOption_SelectedIndexChanged" >
                                    <asp:ListItem>Select any option</asp:ListItem>
                                       <asp:ListItem Value="A - Z">A - Z</asp:ListItem>
                                    <asp:ListItem Value="Category">Category</asp:ListItem>
                                          <asp:ListItem Value="Packages">Packages</asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                                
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
          <th width="16%">Select<br />$49.99/mo<br />100+ Channels <button type="button" class="btn btn-head">Select</button></th>
          <th width="16%">Popular<br />$74.99/mo<br />130+ Channels <button type="button" class="btn btn-head">Select</button></th>
          <th width="16%">Premier<br />$99.99/mo<br />170+ Channels <button type="button" class="btn btn-head">Select</button></th>
          <th width="16%">Standalone</th>
          <th width="16%">Theme Pack</th>
        </tr>
      </thead>
      <tbody>
        <tr>
          <td class="limg"><div class="d-inline-block one"><img src="http://sandbox.iteleric.com/ImageUpload/actionmaxeast.png" class="img-responsive clogo" /></div><div class="d-inline-block two"><a href="#">102.1 The Edge Toronto</a> <span>Digital Audio</span></div><div class="d-block cno">CH 929</div></td>
          <td><img src="http://sandbox.iteleric.com/TV/ImageUpload/checked.svg" class="img-responsive tick" /></td>
          <td><img src="http://sandbox.iteleric.com/TV/ImageUpload/checked.svg" class="img-responsive tick" /></td>
          <td><img src="http://sandbox.iteleric.com/TV/ImageUpload/checked.svg" class="img-responsive tick" /></td>
          <td></td>
          <td><a href="#">Theme Pack details</a></td>
        </tr>
        <tr>
          <td class="limg"><div class="d-inline-block one"><img src="http://sandbox.iteleric.com/ImageUpload/amchd.png" class="img-responsive clogo" /></div><div class="d-inline-block two"><a href="#">104.5 CHUM FM Toronto</a> <span>Digital Audio</span></div><div class="d-block cno">CH 929</div></td>
          <td><img src="http://sandbox.iteleric.com/TV/ImageUpload/checked.svg" class="img-responsive tick" /></td>
          <td><img src="http://sandbox.iteleric.com/TV/ImageUpload/checked.svg" class="img-responsive tick" /></td>
          <td><img src="http://sandbox.iteleric.com/TV/ImageUpload/checked.svg" class="img-responsive tick" /></td>
          <td></td>
          <td><a href="#">Theme Pack details</a></td>
        </tr>
        <tr>
          <td class="limg"><div class="d-inline-block one"><img src="http://sandbox.iteleric.com/ImageUpload/americanheroeschannel.png" class="img-responsive clogo" /></div><div class="d-inline-block two"><a href="#">4K Entertainment</a> <span>Digital Audio</span></div><div class="d-block cno">CH 929</div></td>
          <td><img src="http://sandbox.iteleric.com/TV/ImageUpload/checked.svg" class="img-responsive tick" /></td>
          <td><img src="http://sandbox.iteleric.com/TV/ImageUpload/checked.svg" class="img-responsive tick" /></td>
          <td><img src="http://sandbox.iteleric.com/TV/ImageUpload/checked.svg" class="img-responsive tick" /></td>
          <td class="pbtn">$7.99/mo <button type="button" class="btn stnd-btn">Add</button></td>
          <td></td>
        </tr>
      </tbody>
    </table>

      
         
    <asp:GridView ID="GridView1" runat="server" DataKeyNames="Channel_Id" AutoGenerateColumns="False" PageSize="15"  AllowPaging="True"  OnPageIndexChanging="GridView1_PageIndexChanging"   >
      
        <HeaderStyle BackColor="#0066CC" ForeColor="White" Font-Overline="False"  HorizontalAlign="Center" />
            <FooterStyle BackColor="#0066CC" Font-Bold="True" ForeColor="White" />
           <PagerStyle BackColor="#0066CC" ForeColor="White" HorizontalAlign="Center" />
           <Columns>
                  <asp:TemplateField HeaderText="Channel"  HeaderStyle-Width="120px"  ><ItemStyle  HorizontalAlign="Center"  />
                
                <ItemTemplate>
                    <asp:Image ImageUrl='<%# Bind("imageName") %>' Width="120px" runat="server" ID="image" />
                   <%-- <asp:Label ID="Label4" runat="server" Text='<%# Bind("imageName") %>'></asp:Label>--%>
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
    </asp:GridView>
    
	</div>
                                </div></div></div>
    <div id="menu2" class="tab-pane fade">
    <div class="h30 clearfix"></div>
    
      <div class="tb_full_list">
      <h4>SPORTS</h4>
      <p>Included Channels</p>
      <ul class="ch_list">
      <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/espn2hd.png" /></a></li>
      <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/espndeportes.png" /></a></li>
      <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/foxdeportes.png" /></a></li>
      </ul>
      <!-- 
      <asp:DataList ID="DataList2" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" HorizontalAlign="Justify" RepeatColumns="5">
      <ItemTemplate><asp:Image ID="Image2" runat="server" ImageUrl='<%# Eval("ChannelImage") %>'  /></ItemTemplate>
      </asp:DataList>
      -->
      </div>
      
      <div class="tb_full_list">
      <h4>ENTERTAINMENT</h4>
      <p>Included Channels</p>
      <ul class="ch_list">
      <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/amc.png" /></a></li>
      <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/axstv.png" /></a></li>
      </ul>
      <!--
      <asp:DataList ID="DataList3" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" HorizontalAlign="Justify" RepeatColumns="5">
      <ItemTemplate><asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ChannelImage") %>'  /></ItemTemplate>
      </asp:DataList>
      -->
      </div>
      
      <div class="tb_full_list">
      <h4>KIDS & FAMILY</h4>
      <p>Included Channels</p>
      <ul class="ch_list">
      <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/animalplanet.png" /></a></li>
      </ul>
      <!--
      <asp:DataList ID="DataList4" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" HorizontalAlign="Justify" RepeatColumns="5">
      <ItemTemplate><asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ChannelImage") %>'  /></ItemTemplate>
      </asp:DataList>
      -->
      </div>
      
      <div class="tb_full_list">
      <h4>NEWS</h4>
      <p>Included Channels</p>
      <ul class="ch_list">
      <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/bbcamericahd.png" /></a></li>
      <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/destinationamerica.png" /></a></li>
      <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/destinationamericahd.png" /></a></li>
      <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/cspan.png" /></a></li>
      <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/cspan2.png" /></a></li>
      <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/cnbc.png" /></a></li>
      </ul>
      <!--
      <asp:DataList ID="DataList5" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" HorizontalAlign="Justify" RepeatColumns="5">
      <ItemTemplate><asp:Image ID="Image5" runat="server" ImageUrl='<%# Eval("ChannelImage") %>'  /></ItemTemplate>
      </asp:DataList>
      -->
      </div>
      
      <div class="tb_full_list">
      <h4>LOCAL</h4>
      <p>Included Channels</p>
      <ul class="ch_list">
      <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/espn2.png" /></a></li>
      <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/americanheroeschannel.png" /></a></li>
      </ul>
      <!--
      <asp:DataList ID="DataList6" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" HorizontalAlign="Justify" RepeatColumns="5">
      <ItemTemplate><asp:Image ID="Image6" runat="server" ImageUrl='<%# Eval("ChannelImage") %>'  /></ItemTemplate>
      </asp:DataList>
      -->
      </div>
      
      <div class="tb_full_list">
      <h4>PREMIUMS</h4>
      <p>Included Channels</p>
      <ul class="ch_list">
      <li><a href="#"><img src="http://sandbox.iteleric.com/ImageUpload/actionmaxeast.png" /></a></li>
      </ul>
      <!--
      <asp:DataList ID="DataList7" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" HorizontalAlign="Justify" RepeatColumns="5">
      <ItemTemplate><asp:Image ID="Image7" runat="server" ImageUrl='<%# Eval("ChannelImage") %>'  /></ItemTemplate>
      </asp:DataList>
      -->
      </div>
      
      <div class="tb_full_list">
      <h4>MOVIES</h4>
      <p>Included Channels</p>
      <!--
      <asp:DataList ID="DataList8" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" HorizontalAlign="Justify" RepeatColumns="5">
      <ItemTemplate><asp:Image ID="Image8" runat="server" ImageUrl='<%# Eval("ChannelImage") %>'  /></ItemTemplate>
      </asp:DataList>
      -->
      </div>
      
      <div class="tb_full_list">
      <h4>MUSIC</h4>
      <p>Included Channels</p>
      <!--
      <asp:DataList ID="DataList9" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" HorizontalAlign="Justify" RepeatColumns="5">
      <ItemTemplate><asp:Image ID="Image9" runat="server" ImageUrl='<%# Eval("ChannelImage") %>'  /></ItemTemplate>
      </asp:DataList>
      -->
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

</asp:Content>


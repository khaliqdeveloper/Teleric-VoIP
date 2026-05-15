<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ViewChannelsList.aspx.cs" Inherits="TV_ViewChannelsList"  %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
     <title>Teleric</title>

  <%--  <link rel="stylesheet" href="css/animate.css" />--%>
    <link rel="stylesheet" href="css/bootstrap.min.css" />
    <link rel="stylesheet" href="css/formValidation.min.css" />
    <link rel="stylesheet" href="css/font-awesome.min.css" />
    <link rel="stylesheet" href="css/webfont.css" />
    <link rel="stylesheet" href="css/owl.carousel.min.css" />
    <link rel="stylesheet" href="css/owl.theme.min.css" />
    <link rel="stylesheet" href="css/fonts.css" />
    <link rel="stylesheet" href="css/style.css" />
     <link rel="stylesheet" href="css/modal.css" />
   
</head>

		<body data-spy="scroll" data-target="#navbar-example" style="position: relative; overflow: auto">
			
	<section id="about_what_we_do" class="about_what_we_do about_what_we_do_border pad_btm0">
		
                <div class="container">
                    <div class="what_we_do_points">
                        <div class="row">
                            <div class="col-xs-12 col-sm-offset-1 col-sm-10 col-lg-10 text-center">
                                <div class="plan-text wow fadeInRight">

    <form id="form1" runat="server">     
      <h2>Channel List</h2>
      <div class="tb_full_list">
      <h4>SPORTS</h4>
      <p>Included Channels</p>
    
       
      <asp:DataList ID="DataList2" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" HorizontalAlign="Justify" RepeatColumns="5">
     
           <ItemTemplate> 
         <div>
             <table><tr><td>
                 <div style="padding-right: 20px;"><a href='ViewDetails.aspx?Channel_Id=<%# Eval("CID") %>&type=I&url=default3.aspx' class="thumbnail"><asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ChannelImage") %>'  /></a></div></td></tr></table>
             
         </div>
          
        </ItemTemplate>
        
      </asp:DataList>
      
      </div>
      
      <div class="tb_full_list">
      <h4>ENTERTAINMENT</h4>
      <p>Included Channels</p>
          
     
     
      <asp:DataList ID="DataList3" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" HorizontalAlign="Justify" RepeatColumns="5" CellPadding="2">
      <ItemTemplate> 
         <div>
             <table><tr><td>
                 <div style="padding-right: 20px;"><a href='ViewDetails.aspx?Channel_Id=<%# Eval("CID") %>&type=I&url=default3.aspx' class="thumbnail"><asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ChannelImage") %>'  /></a></div></td></tr></table>
             
         </div>
          
        </ItemTemplate>
      </asp:DataList>
     
      </div>
      
      <div class="tb_full_list">
      <h4>KIDS & FAMILY</h4>
      <p>Included Channels</p>
     
      
      <asp:DataList ID="DataList4" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" HorizontalAlign="Justify" RepeatColumns="5">
         <ItemTemplate> 
         <div>
             <table><tr><td>
                 <div style="padding-right: 20px;"><a href='ViewDetails.aspx?Channel_Id=<%# Eval("CID") %>&type=I&url=default3.aspx' class="thumbnail"><asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ChannelImage") %>'  /></a></div></td></tr></table>
             
         </div>
          
        </ItemTemplate>
      </asp:DataList>
      
      </div>
      
      <div class="tb_full_list">
      <h4>NEWS</h4>
      <p>Included Channels</p>
    
      
      <asp:DataList ID="DataList5" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" HorizontalAlign="Justify" RepeatColumns="5">
        <ItemTemplate> 
         <div>
             <table><tr><td>
                 <div style="padding-right: 20px;"><a href='ViewDetails.aspx?Channel_Id=<%# Eval("CID") %>&type=I&url=default3.aspx' class="thumbnail"><asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ChannelImage") %>'  /></a></div></td></tr></table>
             
         </div>
          
        </ItemTemplate>
      </asp:DataList>
      
      </div>
      
      <div class="tb_full_list">
      <h4>LOCAL</h4>
      <p>Included Channels</p>
     
      
      <asp:DataList ID="DataList6" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" HorizontalAlign="Justify" RepeatColumns="5">
    <ItemTemplate> 
         <div>
             <table><tr><td>
                 <div style="padding-right: 20px;"><a href='ViewDetails.aspx?Channel_Id=<%# Eval("CID") %>&type=I&url=default3.aspx' class="thumbnail"><asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ChannelImage") %>'  /></a></div></td></tr></table>
             
         </div>
          
        </ItemTemplate>
      </asp:DataList>
      
      </div>
      
      <div class="tb_full_list">
      <h4>PREMIUMS</h4>
      <p>Included Channels</p>
   
      
      <asp:DataList ID="DataList7" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" HorizontalAlign="Justify" RepeatColumns="5">
       <ItemTemplate> 
         <div>
             <table><tr><td>
                 <div style="padding-right: 20px;"><a href='ViewDetails.aspx?Channel_Id=<%# Eval("CID") %>&type=I&url=default3.aspx' class="thumbnail"><asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ChannelImage") %>'  /></a></div></td></tr></table>
             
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
             <table><tr><td>
                 <div style="padding-right: 20px;"><a href='ViewDetails.aspx?Channel_Id=<%# Eval("CID") %>&type=I&url=default3.aspx' class="thumbnail"><asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ChannelImage") %>'  /></a></div></td></tr></table>
             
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
             <table><tr><td>
                 <div style="padding-right: 20px;"><a href='ViewDetails.aspx?Channel_Id=<%# Eval("CID") %>&type=I&url=default3.aspx' class="thumbnail"><asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ChannelImage") %>'  /></a></div></td></tr></table>
             
         </div>
          
        </ItemTemplate>
      </asp:DataList>
      
     
    
    </form>
</div></div></div></div></div>
</section>
			
		</body>
</html>

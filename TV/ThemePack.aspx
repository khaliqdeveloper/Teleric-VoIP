<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ThemePack.aspx.cs" Inherits="TV_ThemePack" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
    <head>
<meta charset="UTF-8">
<title>Open Bootstrap Modal on Page Load</title>
<link rel="stylesheet" href="css/bootstrap.min.css" />
<link rel="stylesheet" href="css/bootstrap-theme.min.css" />
<script src="https://code.jquery.com/jquery-1.11.2.min.js" ></script>
<script src="js/bootstrap.min.js"></script>
          <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css" />
  <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
  <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>
<script type="text/javascript">
    $(document).ready(function () {
        $("#myModal").modal('show');
    });
</script>
</head>
<body>
    <form id="form1" runat="server">
 
         
    </form>
    <div id="myModal" class="modal fade">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal" aria-hidden="true">&times;</button>
                <h4 class="modal-title">Theme Pack Channel List</h4>
            </div>
            <div class="modal-body">
             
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
             <table><tr><td>
                 <div style="padding-right: 20px;"><a href='ViewDetails.aspx?Channel_Id=<%# Eval("CID") %>&type=I&url=default3.aspx' class="thumbnail"><asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ChannelImage") %>'  /></a></div></td></tr></table>
             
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
             <table><tr><td>
                 <div style="padding-right: 20px;"><a href='ViewDetails.aspx?Channel_Id=<%# Eval("CID") %>&type=I&url=default3.aspx' class="thumbnail"><asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ChannelImage") %>'  /></a></div></td></tr></table>
             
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
             <table><tr><td>
                 <div style="padding-right: 20px;"><a href='ViewDetails.aspx?Channel_Id=<%# Eval("CID") %>&type=I&url=default3.aspx' class="thumbnail"><asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ChannelImage") %>'  /></a></div></td></tr></table>
             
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
             <table><tr><td>
                 <div style="padding-right: 20px;"><a href='ViewDetails.aspx?Channel_Id=<%# Eval("CID") %>&type=I&url=default3.aspx' class="thumbnail"><asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ChannelImage") %>'  /></a></div></td></tr></table>
             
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
             <table><tr><td>
                 <div style="padding-right: 20px;"><a href='ViewDetails.aspx?Channel_Id=<%# Eval("CID") %>&type=I&url=default3.aspx' class="thumbnail"><asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("ChannelImage") %>'  /></a></div></td></tr></table>
             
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
      
      </div>

            </div>
        </div>
    </div>
</div>
</body>
</html>
<html lang="en">


<body>

</body>
</html>
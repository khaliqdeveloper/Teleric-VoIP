<%@ Page Language="C#" AutoEventWireup="true" CodeFile="NewsLetter.aspx.cs" Inherits="NewsLetter" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link rel="stylesheet" href="css/animate.css" />
    <link rel="stylesheet" href="css/bootstrap.min.css" />
    <link rel="stylesheet" href="css/formValidation.min.css" />
    <link rel="stylesheet" href="css/font-awesome.min.css" />
    <link rel="stylesheet" href="css/webfont.css" />
    <link rel="stylesheet" href="css/owl.carousel.min.css" />
    <link rel="stylesheet" href="css/owl.theme.min.css" />
    <link rel="stylesheet" href="css/fonts.css" />
    <link rel="stylesheet" href="css/style.css" />
     <style>
        .col-sm-6.no_padding {
    width: 100%;
    margin: 1%;
}
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <div style=" margin:10px; width: 900px; height:auto">
         <div style="padding: 20px;">
           
                            <h2 class="text-center">News Letter</h2>
 
                       <%--<div id="checkavailable">--%>
                       
                                <div class="col-sm-6 no_padding">
                                    <label>Email</label>
                                    <asp:TextBox ID="txtEmail" runat="server" required class="form-control" placeholder=""></asp:TextBox>
                                        
                              <%--    <input class="form-control" placeholder="Street Address" type="text">--%>
                                </div>
              <div class="col-sm-6 no_padding">
                                    <label>Name</label>
                                    <asp:TextBox ID="txtName" runat="server" required class="form-control" placeholder=""></asp:TextBox>
                                        
                              <%--    <input class="form-control" placeholder="Street Address" type="text">--%>
                                </div>  
                               
                                <div class="col-sm-12 text-center no_padding">
                                   
                                    <asp:Button ID="Button2" runat="server" Text="Submit" class="btn btn-primary" OnClick="Button2_Click" />
                                <%--    <input class="form-control" value="Submit" type="submit">--%>
                                </div>
                         <div class="clearfix"></div>
                        </div>
        
    </div>
        </div>
    </form>
</body>
</html>

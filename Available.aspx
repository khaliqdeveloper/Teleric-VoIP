<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Available.aspx.cs" Inherits="Available" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>.:: teleric ::.</title>
    <link rel="stylesheet" href="css/animate.css" />
    <link rel="stylesheet" href="css/formValidation.min.css" />
    <link rel="stylesheet" href="css/font-awesome.min.css" />
    <link rel="stylesheet" href="css/webfont.css" />
    <link rel="stylesheet" href="css/owl.carousel.min.css" />
    <link rel="stylesheet" href="css/owl.theme.min.css" />
    <link rel="stylesheet" href="css/fonts.css" />
    <link rel="stylesheet" href="css/style.css" />
    <link rel="stylesheet" href="css/bootstrap.min.css" />
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2 style="text-align: center">Yes, Service is available at the address below</h2>
        </div>
        <div style="padding: 20px;">
            <div class="row">
                <div class="col-sm-12">

                    <div style="border: solid 1px #ccc; padding: 20px; margin: 10px;">
                        <h4>Address</h4>
                        <p>
                            <b>StructureName: </b><%Response.Write(Session["StructureName"]);%><br />
                            <b>Unit: </b><%Response.Write(Session["Unit"]);%><br />
                            <b>Zipcode: </b><%Response.Write(Session["zipcode"]);%>
                        </p>
                    </div>
                </div>
                <div class="col-sm-6">
                    <div style="border: solid 1px #ccc; padding: 20px; margin: 10px;">                        
                        <p>
                           Please Select the services by clicking next button
                        </p>
                    </div>
                </div>
                <div class="col-sm-6 text-right">
                                  <div style="padding: 6px; margin: 8px;">             
                        <input type="button" class="btn btn-primary" onclick="Go();" value="Next" />
                   
                </div>
                </div>

            </div>


        </div>
    </form>
    <script>
      
        function Go() {
            window.parent.location.href = "custompackage.aspx";
        }
    </script>
</body>
</html>

<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Install.aspx.cs" Inherits="Install" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
        <meta charset="utf-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1">
<meta name="viewport" content="width=device-width, initial-scale=1">
    <title></title>
    <link rel="stylesheet" href="https://bootswatch.com/flatly/bootstrap.min.css">
    <link rel="stylesheet" href="./style.css">
    <link href="https://www.jqueryscript.net/css/jquerysctipttop.css" rel="stylesheet" type="text/css">
    <script src="https://code.jquery.com/jquery-1.12.4.min.js"></script>
    <script type="text/javascript" src="./calendar7.js"></script>
    <style>
    body { font-family:'Roboto'; background-color:#f7f7f7;}
    input { background-color:#f7f7f7; }
    .container { margin:150px auto; max-width:450px;}
    </style>
    <script type="text/javascript"
src="https://pagead2.googlesyndication.com/pagead/show_ads.js">
</script>

    <style type="text/css">
        .auto-style8 {
            width: 508px;
        }
        .auto-style9 {
            width: 242px;
        }
        .auto-style10 {
            width: 428px;
        }
        .auto-style11 {
            left: 50px;
            width: 428px;
        }
        .auto-style12 {
            width: 38px;
        }
        .auto-style13 {
            width: 108px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">

        <div style="border: 0.5px ridge #3399FF;  position: absolute; top: 10px; left: 10px; width: 694px; height: 651px;"><table style="width: 571px; position: absolute; top: 0px; left: 60px;" align="center">
            <tr><td colspan="2" class="auto-style10">
                <asp:Label ID="Label1" runat="server" Text=" Please Select Appointment Date to Schedule a professional Installation "></asp:Label></td></tr>
               <tr><td colspan="2" class="auto-style10"></td></tr>
            <tr ><td colspan="2" class="auto-style11"> <%-- <asp:Calendar ID="Calendar1" runat="server" SelectionMode="Day" Height="278px" Width="381px"  NextPrevFormat="FullMonth"  OnSelectionChanged="Calendar1_SelectionChanged"></asp:Calendar>--%>
        </td></tr></table><table style="width: 572px; position: absolute; top: 340px; left: 60px;">
            <tr><td class="auto-style9">
                <asp:Label ID="Label2" runat="server" Text="Appointment Date"></asp:Label></td><td class="auto-style8">    <asp:TextBox ID="TextBox1" runat="server" ReadOnly="true" ></asp:TextBox> <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Select Appoinetmnet Date to Install" ControlToValidate="TextBox1" ForeColor="Red" ValidationGroup="c1" ></asp:RequiredFieldValidator></td></tr>
     
                <tr><td class="auto-style9">
                    <asp:Label ID="Label3" runat="server" Text="Contact No"></asp:Label></td><td class="auto-style8">
                        <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox></td></tr>
                <tr><td class="auto-style9">
                    <asp:Label ID="Label4" runat="server" Text="Special Instructions"></asp:Label></td><td class="auto-style8">
                        <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox></td></tr>
                <tr><td colspan="2">
                    <asp:Label ID="Label5" runat="server" Text="Create Account" style="font-weight: 700"></asp:Label></td></tr>
                <tr><td class="auto-style9">
                    <asp:Label ID="Label6" runat="server" Text="First Name"></asp:Label></td><td class="auto-style8">
                        <asp:TextBox ID="TextBox4" runat="server"></asp:TextBox></td></tr>
                <tr><td class="auto-style9">
                    <asp:Label ID="Label7" runat="server" Text="Last Name"></asp:Label></td><td class="auto-style8">
                        <asp:TextBox ID="TextBox5" runat="server"></asp:TextBox></td></tr>
                <tr><td class="auto-style9">
                    <asp:Label ID="Label8" runat="server" Text="Phone No"></asp:Label></td><td class="auto-style8">
                        <asp:TextBox ID="TextBox6" runat="server"></asp:TextBox></td></tr>
             <tr><td class="auto-style9">
                    <asp:Label ID="Label10" runat="server" Text="Email"></asp:Label></td><td class="auto-style8">
                        <asp:TextBox ID="TextBox8" runat="server"></asp:TextBox></td></tr>
                <tr><td class="auto-style9">
                    <asp:Label ID="Label9" runat="server" Text="Service Address"></asp:Label></td><td class="auto-style8">
                        <asp:TextBox ID="TextBox7" runat="server" TextMode="MultiLine" Width="170px" ReadOnly="true"></asp:TextBox></td></tr>
               
              <tr><td colspan="2"></td></tr>   
             
            
              <tr><td class="auto-style9" ></td><td class="auto-style8">
                  <asp:Button ID="Button1" runat="server" Text="Place Order" ValidationGroup="c1" OnClick="Button1_Click" />
                  </td></tr>

             </table> 
          
          
        </div>

     <div style="border: 0.5px ridge #3399FF; position: absolute; top: 15px; left: 734px; width: 280px; height: 288px;">
         <table style="width: 260px"><tr><td class="auto-style13">  <asp:Label ID="Label11" runat="server" Text="Monthly Plan $"></asp:Label></td><td class="auto-style12">  <asp:Label ID="Label12" runat="server" Text="Label"></asp:Label></td></tr>
             <tr><td class="auto-style13"></td><td class="auto-style12"></td></tr>
             <tr><td class="auto-style13">  <asp:Label ID="Label13" runat="server" Text="Total $ "></asp:Label></td><td class="auto-style12">  <asp:Label ID="Label14" runat="server" Text="Label" style="font-weight: 700"></asp:Label></td></tr>

         </table>

     </div>

<%--    <div>
     
        <table><tr><td class="auto-style1">Sun</td><td class="auto-style2">Mon</td><td class="auto-style3">Tue</td><td class="auto-style4">Wed</td><td class="auto-style5">Thu</td><td class="auto-style6">Fri</td><td class="auto-style6">Sat</td></tr>
        <tr><td class="auto-style1"></td><td class="auto-style2"></td><td class="auto-style3"></td><td class="auto-style4"></td><td class="auto-style5"></td><td class="auto-style6"></td><td class="auto-style6">&nbsp;</td></tr>
            <tr><td class="auto-style1"></td><td class="auto-style2"></td><td class="auto-style3"></td><td class="auto-style4"></td><td class="auto-style5"></td><td class="auto-style6"></td><td class="auto-style6">&nbsp;</td></tr>
            <tr><td class="auto-style1"></td><td class="auto-style2"></td><td class="auto-style3"></td><td class="auto-style4"></td><td class="auto-style5"></td><td class="auto-style6"></td><td class="auto-style6">&nbsp;</td></tr>
        <tr><td>Number to Contact you before Installation</td></tr> 
            <tr><td>773-555-1212</td></tr>
            <tr><td>Special Instructions</td></tr>
            <tr><td>;askdjf;askdj</td></tr>   
        
        </table>
        <table>
            <tr><td>Create Account</td></tr>
             <tr><td>First Name</td><td>Last Name</td></tr>
            <tr><td>Field</td><td>Field</td></tr>
            <tr><td>Phone #</td><td>Service Address</td></tr>
            <tr><td></td><td></td></tr>
            <tr><td>Email</td><td></td></tr>
            <tr><td></td><td></td></tr>
            <tr><td>Card Holder Name</td><td></td></tr>
            <tr><td>FirstName</td><td>MI</td><td>Last Name</td></tr>
            <tr><td>FirstName Field</td><td>MI Field</td><td>Last Name Field</td></tr>
            <tr><td>Card Number</td><td>CVV Number</td><td></td></tr>
            <tr><td>Card Number File</td><td>CVV Number Field</td><td></td></tr>
            <tr><td>Expiration Date</td><td></td><td></td></tr>
            <tr><td>FirstName</td><td>MI</td><td>Last Name</td></tr>
            <tr><td>Billing Address</td><td>APT</td><td></td></tr>
            <tr><td>Billing Address Field</td><td>APT Field</td><td></td></tr>
            <tr><td>City</td><td>State</td><td>Zip Code</td></tr>
            <tr><td>City Field</td><td>State Field</td><td>Zip Code Field</td></tr>
            <tr><td></td><td></td><td>Place Order</td></tr>



        </table>
    </div>--%>
    </form>
</body>
    <script>
        jQuery('.calendar7').Calendar7({
            allowTimeStart: '8:00',
            allowTimeEnd: '18:00'
        })
    </script>
    <script type="text/javascript">

  var _gaq = _gaq || [];
  _gaq.push(['_setAccount', 'UA-36251023-1']);
  _gaq.push(['_setDomainName', 'jqueryscript.net']);
  _gaq.push(['_trackPageview']);

  (function() {
    var ga = document.createElement('script'); ga.type = 'text/javascript'; ga.async = true;
    ga.src = ('https:' == document.location.protocol ? 'https://ssl' : 'http://www') + '.google-analytics.com/ga.js';
    var s = document.getElementsByTagName('script')[0]; s.parentNode.insertBefore(ga, s);
  })();

</script>
</html>

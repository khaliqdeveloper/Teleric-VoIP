<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Calendar.aspx.cs" Inherits="Calendar" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    
    <meta charset="utf-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1">
<meta name="viewport" content="width=device-width, initial-scale=1">
    <title></title>
    <link rel="stylesheet" href="https://bootswatch.com/flatly/bootstrap.min.css">
    <link rel="stylesheet" href="Calendar/style.css">
    <link href="https://www.jqueryscript.net/css/jquerysctipttop.css" rel="stylesheet" type="text/css">
    <script src="https://code.jquery.com/jquery-1.12.4.min.js"></script>
    <script type="text/javascript" src="Calendar/calendar7.js"></script>
    <style>
    body { font-family:'Roboto'; background-color:#f7f7f7;}
    input { background-color:#f7f7f7; }
    .container { margin:150px auto; max-width:450px;}
        .auto-style1 {
            width: 174px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
 <%--<div id="jquery-script-menu">
<div class="jquery-script-center">
<ul>
<li><a href="//www.jqueryscript.net/angular-tree-dropdown-directive/">Download This Plugin</a></li>
<li><a href="//www.jqueryscript.net/">Back To jQueryScript.Net</a></li>
</ul>
<div class="jquery-script-ads"><script type="text/javascript"><!--
google_ad_client = "ca-pub-2783044520727903";
/* jQuery_demo */
google_ad_slot = "2780937993";
google_ad_width = 728;
google_ad_height = 90;
//-->
</script>--%>
<script type="text/javascript"
src="https://pagead2.googlesyndication.com/pagead/show_ads.js">
</script>
<div class="jquery-script-clear"></div>
    <div style="border: 0.5px ridge #3399FF; position: absolute; top: 17px; left: 544px; width: 280px; height: 136px;">

         <table style="width: 260px">      <tr><td class="auto-style13">
                   <asp:Label ID="lblException" runat="server" Text=""></asp:Label></td><td class="auto-style12">
                       <asp:Label ID="Label28" runat="server" Text="Label" Visible="false"></asp:Label></td></tr>
             <tr><td class="auto-style13">  <asp:Label ID="Label11" runat="server" Text="Monthly Plan $"></asp:Label></td><td class="auto-style12">  <asp:Label ID="Label12" runat="server" Text="Label"></asp:Label></td></tr>
             <tr><td class="auto-style13"></td><td class="auto-style12"></td></tr>
             <tr><td class="auto-style13">  <asp:Label ID="Label13" runat="server" Text="Total $ "></asp:Label></td><td class="auto-style12">  <asp:Label ID="Label14" runat="server" Text="Label" style="font-weight: 700"></asp:Label></td></tr>
         
         </table>

     </div>

<div class="container">
   
<%--<h1>Calendar 7 jQuery Plugin Demo</h1>--%>
    <%--<input class="calendar7 form-control">--%>
    <table><tr><td class="auto-style1">
        <asp:Label ID="Label1" runat="server" Text="Select Appointment"></asp:Label></td><td><asp:TextBox ID="txtAppointment" runat="server" class="calendar7 form-control" ReadOnly="true" ></asp:TextBox> <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Select Appoinetmnet Date to Install" ControlToValidate="txtAppointment" ForeColor="Red" ValidationGroup="c1" ></asp:RequiredFieldValidator></td></tr>
         <tr><td  colspan="2">
                    <asp:Label ID="Label26" runat="server" Text="Contact Information We may need to contact you with important information regarding your installation."></asp:Label></td></tr>
           <tr><td class="auto-style1">
                    <asp:Label ID="Label3" runat="server" Text="Contact No"></asp:Label></td><td class="auto-style8">
                        <asp:TextBox ID="txtContact" runat="server"></asp:TextBox></td></tr>
           <tr><td  colspan="2">
                    <asp:Label ID="Label27" runat="server" Text="Feel free to leave instructions or notes for your technician."></asp:Label></td></tr>
                <tr><td class="auto-style1">
                    <asp:Label ID="Label4" runat="server" Text="Special Instructions"></asp:Label></td><td class="auto-style8">
                        <asp:TextBox ID="txtInstructions" runat="server"></asp:TextBox></td></tr>
      <tr><td colspan="2">Teleric Customer Commitment
We’re committed to delivering the best experience possible. We take pride in our products which is why we offer a 30-day money-back guarantee. And, we deliver service on your terms, including 24/7 support and two-hour appointment windows with a guaranteed, automatic $20 credit if we’re late.

As a courtesy, we will call you before we arrive at your home. Please be sure an adult 18 years or older is present when your technician arrives.</td></tr>
                <tr><td colspan="2">
                    <asp:Label ID="Label5" runat="server" Text="Create Account" style="font-weight: 700"></asp:Label></td></tr>
                <tr><td class="auto-style1">
                    <asp:Label ID="Label6" runat="server" Text="First Name"></asp:Label></td><td class="auto-style8">
                        <asp:TextBox ID="txtFirstName" runat="server"></asp:TextBox></td></tr>
                <tr><td class="auto-style1">
                    <asp:Label ID="Label7" runat="server" Text="Last Name"></asp:Label></td><td class="auto-style8">
                        <asp:TextBox ID="txtLastName" runat="server"></asp:TextBox></td></tr>
                <tr><td class="auto-style1">
                    <asp:Label ID="Label8" runat="server" Text="Mobile No"></asp:Label></td><td class="auto-style8">
                        <asp:TextBox ID="txtMobile" runat="server"></asp:TextBox></td></tr>
             <tr><td class="auto-style1">
                    <asp:Label ID="Label10" runat="server" Text="Email"></asp:Label></td><td class="auto-style8">
                        <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox></td></tr>
         <tr><td class="auto-style1">
                    <asp:Label ID="Label24" runat="server" Text="Password"></asp:Label></td><td class="auto-style8">
                        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"></asp:TextBox></td></tr>

                <tr><td class="auto-style1">
                    <asp:Label ID="Label9" runat="server" Text="Service Address"></asp:Label></td><td class="auto-style8">
                        <asp:TextBox ID="txtServiceAddress" runat="server" TextMode="MultiLine" Width="170px" ReadOnly="true"></asp:TextBox></td></tr>
               
              <tr><td colspan="2"></td></tr>   
             
            
              <tr><td class="auto-style1" ></td><td class="auto-style8">
                  <asp:Button ID="Button1" runat="server" Text="Place Order" ValidationGroup="c1" OnClick="Button1_Click" />
                  </td></tr>






    </table>
     <div style="position: absolute; top: 178px; left: 850px;">
    <table><tr><td colspan="2">
                    <asp:Label ID="Label2" runat="server" Text="Credit Card Details" style="font-weight: 700"></asp:Label></td></tr>
        <tr><td>
                    <asp:Label ID="Label15" runat="server" Text="First Name"></asp:Label></td><td>  <asp:TextBox ID="txtCfName" runat="server"></asp:TextBox></td></tr>
        <tr><td>
                  <asp:Label ID="Label16" runat="server" Text="Middle Name"></asp:Label></td><td>  <asp:TextBox ID="txtCMname" runat="server"></asp:TextBox></td></tr>
        <tr><td>
                       <asp:Label ID="Label19" runat="server" Text="Last Name"></asp:Label> </td><td>  <asp:TextBox ID="txtCLname" runat="server"></asp:TextBox></td><td>  &nbsp;</td></tr>
        <tr><td><asp:Label ID="Label17" runat="server" Text="Credit Card Number"></asp:Label></td><td>  <asp:TextBox ID="txtCCNumber" runat="server"></asp:TextBox></td></tr>
        <tr><td><asp:Label ID="Label18" runat="server" Text="Expiration Date"></asp:Label></td><td>  <asp:TextBox ID="txtExpDate" runat="server"></asp:TextBox><cc1:CalendarExtender ID="CalendarExtender1" runat="server" TargetControlID="txtExpDate"></cc1:CalendarExtender></td></tr>
         <tr><td><asp:Label ID="Label25" runat="server" Text="Card Type"></asp:Label></td><td>
             <asp:TextBox ID="txtCardtype" runat="server"></asp:TextBox></td></tr>
        <tr><td><asp:Label ID="Label20" runat="server" Text="Billing Address"></asp:Label></td><td>  <asp:TextBox ID="txtBillingAddress" runat="server"></asp:TextBox></td></tr>
        <tr><td><asp:Label ID="Label21" runat="server" Text="City"></asp:Label></td><td>  <asp:TextBox ID="txtCity" runat="server"></asp:TextBox></td></tr>
        <tr> <td><asp:Label ID="Label22" runat="server" Text="Sate"></asp:Label></td><td>  <asp:TextBox ID="txtState" runat="server"></asp:TextBox></td>  </tr>
        <tr><td><asp:Label ID="Label23" runat="server" Text="Zip"></asp:Label></td><td>  <asp:TextBox ID="txtZip" runat="server"></asp:TextBox></td></tr>
        <%--<tr><td></td><td>
                  <asp:Button ID="Button2" runat="server" Text="Place Order" ValidationGroup="c1" />
                  </td></tr>--%>
          </table>

    </div>
    <script>
        jQuery('.calendar7').Calendar7({
            allowTimeStart: '8:00',
            allowTimeEnd: '20:00'
        })
    </script>
    <script type="text/javascript">

        var _gaq = _gaq || [];
        _gaq.push(['_setAccount', 'UA-36251023-1']);
        _gaq.push(['_setDomainName', 'jqueryscript.net']);
        _gaq.push(['_trackPageview']);

        (function () {
            var ga = document.createElement('script'); ga.type = 'text/javascript'; ga.async = true;
            ga.src = ('https:' == document.location.protocol ? 'https://ssl' : 'http://www') + '.google-analytics.com/ga.js';
            var s = document.getElementsByTagName('script')[0]; s.parentNode.insertBefore(ga, s);
        })();

</script>
    </form>
</body>
</html>

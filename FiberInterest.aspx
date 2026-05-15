<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="FiberInterest.aspx.cs" Inherits="FiberInterest" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<div class="ready_fiber text-center">
<div class="container">
<h2 style="font-family: Arial, Helvetica, sans-serif; font-size: xx-large; font-weight: 300; font-style: normal; color: #fff; text-align: center; vertical-align: baseline; line-height: normal">Fiber for Building Owners and Developers</h2>
</div>
</div>

<div class="fiber_form">
<div class="container">
<div class="col-md-8 col-md-offset-2">

<div class="form-group"><asp:TextBox ID="TextBox1" runat="server" class="form-control"></asp:TextBox><cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender7" runat="server" TargetControlID="TextBox1" WatermarkText="Ownership Name"></cc1:TextBoxWatermarkExtender></div>

<div class="form-group"><asp:TextBox ID="TextBox2" runat="server" class="form-control"></asp:TextBox><cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender8" runat="server" TargetControlID="TextBox2" WatermarkText="Property Name"></cc1:TextBoxWatermarkExtender></div>

<div class="form-group"><asp:TextBox ID="TextBox3" runat="server" class="form-control"></asp:TextBox><cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender1" runat="server" TargetControlID="TextBox3" WatermarkText="Street"></cc1:TextBoxWatermarkExtender></div>

<div class="form-group"><asp:TextBox ID="TextBox4" runat="server" class="form-control"></asp:TextBox><cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender2" runat="server" TargetControlID="TextBox4" WatermarkText="City"></cc1:TextBoxWatermarkExtender></div>

<div class="form-group"><asp:TextBox ID="TextBox5" runat="server" class="form-control"></asp:TextBox><cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender3" runat="server" TargetControlID="TextBox5" WatermarkText="State"></cc1:TextBoxWatermarkExtender></div>

<div class="form-group"><asp:TextBox ID="TextBox6" runat="server" class="form-control"></asp:TextBox><cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender4" runat="server" TargetControlID="TextBox6" WatermarkText="Zipcode"></cc1:TextBoxWatermarkExtender></div>

<div class="form-group"><asp:TextBox ID="TextBox7" runat="server" class="form-control"></asp:TextBox><cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender5" runat="server" TargetControlID="TextBox7" WatermarkText="No. of Units / Suites"></cc1:TextBoxWatermarkExtender></div>

<%--<div class="form-group"><asp:TextBox ID="TextBox8" runat="server" class="form-control"></asp:TextBox><cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender6" runat="server" TargetControlID="TextBox8" WatermarkText="Type of Building you manage"></cc1:TextBoxWatermarkExtender></div>--%>

<div class="form-group"><asp:TextBox ID="TextBox9" runat="server" class="form-control"></asp:TextBox><cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender9" runat="server" TargetControlID="TextBox9" WatermarkText="Is Property fully built?"></cc1:TextBoxWatermarkExtender></div>

<div class="form-group"><asp:TextBox ID="TextBox10" runat="server" class="form-control"></asp:TextBox><cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender10" runat="server" TargetControlID="TextBox10" WatermarkText="Is there anything else we should know about this property?"></cc1:TextBoxWatermarkExtender></div>

<div class="form-group"><asp:TextBox ID="TextBox11" runat="server" class="form-control"></asp:TextBox><cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender11" runat="server" TargetControlID="TextBox11" WatermarkText="Your relationship to property"></cc1:TextBoxWatermarkExtender></div>

<div class="form-group"><asp:TextBox ID="TextBox12" runat="server" class="form-control"></asp:TextBox><cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender12" runat="server" TargetControlID="TextBox12" WatermarkText="First Name "></cc1:TextBoxWatermarkExtender></div>

<div class="form-group"><asp:TextBox ID="TextBox13" runat="server" class="form-control"></asp:TextBox><cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender13" runat="server" TargetControlID="TextBox13" WatermarkText="Last Name "></cc1:TextBoxWatermarkExtender></div>

<div class="form-group"><asp:TextBox ID="TextBox14" runat="server" class="form-control"></asp:TextBox><cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender14" runat="server" TargetControlID="TextBox14" WatermarkText="Email "></cc1:TextBoxWatermarkExtender></div>

<div class="form-group"><asp:TextBox ID="TextBox15" runat="server" class="form-control"></asp:TextBox><cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender15" runat="server" TargetControlID="TextBox15" WatermarkText=" Phone number  "></cc1:TextBoxWatermarkExtender></div>

<div class="form-group"><asp:CheckBox ID="CheckBox1" runat="server"  Text="I accept Teleric's Terms and Conditions and acknowledge that my information will be used in accordance with Teleric's Privacy Policy."/></div>

<div class="form-group"><asp:Button ID="Button4" runat="server" Text="Submit" class="btn btn-blue"></asp:Button></div>

</div>
</div>
 
</asp:Content>


<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="PaymentSuccess.aspx.cs" Inherits="PaymentSuccess" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="container">
        <div style="min-height: 450px; margin-top: 50px;">
            <div class="alert alert-success">
                <center><h4>Payment successfully processed</h4></center>
            </div>
            <div class="col-md-12">
                <div style="border: 1px solid #eee; border-radius: 5px; background-color: #f8f8f8; padding: 10px; margin-top: 20px;">
                    <h4>Your Selected Packages</h4>
                    <div id="dvPackages" runat="server">
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>


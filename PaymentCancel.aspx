<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="PaymentCancel.aspx.cs" Inherits="PaymentCancel" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div style="min-height: 450px;">
        <div class="container">
            <div style="margin-top:50px;">
                <div class="row">
                <div class="col-md-6">
                    <div class="alert alert-danger">
                        <h2>You have abandoned your Payment</h2>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="alert alert-warning">
                        <h4>Your Package Details</h4>
                        <div>
                            <div><h2 id="dvPackage" runat="server"></h2></div>
                            <div><h2 id="dvPackageAmount" runat="server"></h2></div>
                        </div>
                    </div>
                </div>
            </div>
            </div>
        </div>
    </div>
</asp:Content>


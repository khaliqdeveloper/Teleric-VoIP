<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Modem.aspx.cs" Inherits="Modem" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
   
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <asp:HiddenField ID="hdnPromo" Value="" runat="server" />
    <asp:HiddenField ID="PromoStart" Value="" runat="server" />
    <asp:HiddenField ID="PromoEnd" Value="" runat="server" />
    <asp:HiddenField ID="PurchasePrice" Value="" runat="server" />
    <asp:HiddenField ID="LeasePrice" Value="" runat="server" />
    <div style="margin: 100px">
        <h2>Select your Modem and Check out</h2>
        <div class="row">
            <div class="col-md-5">                
                <div style="border: 1px solid #ccc; padding: 10px;">
                    <div class="row">
                        <div class="col-md-7">
                            <asp:RadioButtonList ID="ModemOption" runat="server" AutoPostBack="true" OnSelectedIndexChanged="RadioButton_CheckedChanged" Height="80px" ValidationGroup="A">
                                <asp:ListItem Value="rbtBuy"> I would like to buy Modem</asp:ListItem>
                                <asp:ListItem Value="rbtLease"> I would like to lease  Modem</asp:ListItem>
                            </asp:RadioButtonList>                            
                        </div>
                        <div class="col-md-5">
                             <b>Price: </b>
                            <asp:Label ID="lblModemPurchase" runat="server" Text="$300.00/-"></asp:Label><br /><br />
                            <b>Price: </b>
                            <asp:Label ID="lblModemLease" runat="server" Text="$15.00/-"></asp:Label>
                        </div>
                    </div>                    
                </div>
                <asp:ValidationSummary ID="VS1" runat="server" ShowMessageBox="false" ShowSummary="true" ForeColor="Red" ValidationGroup="A" />
                <asp:RequiredFieldValidator ID="RFV1" runat="server" ControlToValidate="ModemOption" ValidationGroup="A" ErrorMessage="Please select modem option" Display="None"></asp:RequiredFieldValidator>
            </div>

            <div class="col-md-3">
                <div style="border: 1px solid #ccc; padding: 10px;">
                    <b>Package Price ($): </b>
                    <asp:TextBox ID="TextBox1" runat="server" Enabled="False" Style="text-align: right" CssClass="form-control"></asp:TextBox>
                    <br />
                    <b>Modem Price/Lease Price ($): </b>
                    <asp:TextBox ID="TextBox2" runat="server" Enabled="False" Style="text-align: right" CssClass="form-control"></asp:TextBox>
                </div>
            </div>
            <div class="col-md-4">
                <div style="border: 1px solid #ccc; padding: 10px;">
                    <h4>Total Price ($): <span id="totPrice" runat="server" class="pull-right"></span></h4>
                    <h5><span style="color:red;">Total Less ($):</span> <span id="totLess" runat="server" class="pull-right" style="color:red;"></span></h5>
                    <hr />
                    <h4>Final Amount ($): <span id="FinalAmount" runat="server" class="pull-right"></span></h4>
                    <asp:Label ID="Label10" runat="server" Text="Label" Style="font-weight: 700" Visible="False"></asp:Label>
                </div>
            </div>
        </div>
        <div class="row">
            <div class="col-md-7">
                <div id="dvOfferArea" runat="server" visible="false">
                    <h4><span style="color:red;">Offer: Get free Modem if you book our service in between below mention date</span></h4>
                   <div id="dvOffer" runat="server"></div>
                </div>
            </div>
            <div class="col-md-5">
                <span class="pull-right">
                    <asp:Button ID="Button1" runat="server" ValidationGroup="A" Text="Checkout & Proceed to Pay" CssClass="btn btn-primary" OnClick="Button1_Click" />
                </span>
            </div>
        </div>
    </div>
</asp:Content>

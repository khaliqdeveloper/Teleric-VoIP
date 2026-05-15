<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="payment.aspx.cs" Inherits="payment" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
   
    <script type="text/javascript" src="https://static-na.payments-amazon.com/OffAmazonPayments/us/sandbox/js/Widgets.js"></script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <asp:HiddenField ID="SellerId" Value="" runat="server" />
    <asp:HiddenField ID="paymentAmount" Value="" runat="server" />
    <asp:HiddenField ID="amountCurrencyCode" Value="USD" runat="server" />
    <asp:HiddenField ID="noteToBuyer" Value="" runat="server" />
    <asp:HiddenField ID="returnURL" Value="" runat="server" />
    <asp:HiddenField ID="cancelReturnURL" Value="" runat="server" />
    <asp:HiddenField ID="accessKey" Value="" runat="server" />
    <asp:HiddenField ID="Signature" Value="" runat="server" />
    <asp:HiddenField ID="OrderReference" Value="" runat="server" />
    <asp:HiddenField ID="lwaClientId" Value="" runat="server" />
    <div class="container">
        <div id="dvPaymentOption" runat="server">
            <div class="row">
                <div class="col-md-12">
                    <div style="border: 1px solid #eee; border-radius: 5px; background-color: #f8f8f8; padding: 10px; margin-top:20px;">
                        <h4>Your Selected Packages</h4>
                        <div id="dvPackages" runat="server">

                        </div>
                    </div>
                    <div style="border: 1px solid #ccc; margin: 20px; padding: 10px; background-color: #f8f8f8;">
                        <div>
                            <div id="dvPackage" runat="server"></div>
                            <div id="dvAmount" runat="server"></div>
                        </div>
                        <div id="AmazonPayButton"></div>
                        <div>
                            <script type="text/javascript">
                                OffAmazonPayments.Button("AmazonPayButton", "A259QXCQR766RI", {

                                    type: "hostedPayment",

                                    hostedParametersProvider: function (done) {

                                        $.ajax({
                                            type: "POST",
                                            url: "Payment.aspx/AddRequiredParameters",
                                            contentType: "application/json",
                                            data: JSON.stringify({
                                                Amount: $("#<%=paymentAmount.ClientID %>").val(),
                                                CurrencyCode: "USD",
                                                SellerNote: $("#<%=noteToBuyer.ClientID %>").val(),
                                                CustomerPackageId: $("#<%=OrderReference.ClientID %>").val()
                                            }),
                                            dataType: "json",
                                            cache: false,
                                            success: function (data) {
                                                done(JSON.parse(data.d));
                                            }
                                        });
                                    },
                                    onError: function (errorCode) {
                                        console.log(errorCode.getErrorCode() + " " + errorCode.getErrorMessage());
                                    }
                                });
    </script>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

</asp:Content>


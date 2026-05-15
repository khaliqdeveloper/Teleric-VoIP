<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="checkout.aspx.cs" Inherits="checkout" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
  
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
    <asp:HiddenField ID="lwaClientId" Value="" runat="server" />


    <div class="container">
        <h4>Checkout</h4>
        <div class="row">
            <div class="col-md-12">
                <asp:Label ID="lblException" runat="server" Text=""></asp:Label><br />
                <asp:Label ID="Label28" runat="server" Text="Label" Visible="false"></asp:Label>
                <div style="border: 1px solid #ccc; padding: 10px;">
                    <table class="table table-responsive">
                        <tr>
                            <td>
                                <h4>Package Name: <span id="spnPackage" runat="server"></span></h4>
                            </td>
                            <td>
                                <h4>Package Type: <span id="spnPackageType" runat="server"></span></h4>
                            </td>
                            <td>
                                <h4>Total Amount ($): <span id="spnTotalAmount" runat="server"></span></h4>
                            </td>
                        </tr>
                    </table>
                </div>
            </div>
        </div>
        <div class="row">
            <div class="col-md-12"></div>
        </div>
        <div class="row">
            <div class="col-md-12">
                <div id="dvMsg" runat="server" class="alert alert-danger" visible="false"></div>
            </div>
        </div>
        <div id="dvCustomerInfo" runat="server">
            <div class="row">
                <div class="col-md-8">
                    <div style="border: 1px solid #ccc; padding: 10px;">
                        <p>Contact Information We may need to contact you with important information regarding your installation. </p>
                        <div class="form-group">
                            <div class="col-sm-6">
                                <label for="txtAppointment">Select Appointment</label>
                                <asp:TextBox ID="txtAppointment" runat="server" cssclass="form-control" ValidationGroup="CC" ClientIDMode="Static"></asp:TextBox>
                            </div>
                            <div class="col-sm-6">
                                <label for="txtContactNo">Contact No</label>
                                <asp:TextBox ID="txtContactNo" runat="server" MaxLength="20" ValidationGroup="CC" CssClass="form-control"></asp:TextBox>
                            </div>
                        </div>
                        <div class="form-group">
                            <div class="col-sm-12">
                                <label for="txtInstructions">Feel free to leave instructions or notes for your technician.</label>
                                <asp:TextBox ID="txtInstructions" runat="server" CssClass="form-control" TextMode="MultiLine" MaxLength="200"></asp:TextBox>
                            </div>
                        </div>
                        <p>
                          <b>Teleric Customer Commitment:</b> We are committed to delivering the best experience possible. We take pride in our products which is why we offer a 30-day money-back guarantee. And, we deliver service on your terms, including 24/7 support and two-hour appointment windows with a guaranteed, automatic $20 credit if we’re late.
                          As a courtesy, we will call you before we arrive at your home. Please be sure an adult 18 years or older is present when your technician arrives.
                        </p>
                        <h4>Create Account</h4>
                        <div class="form-group">
                            <div class="col-sm-6">
                                <label for="txtFirstName">First Name</label>
                                <asp:TextBox ID="txtFirstName" runat="server" MaxLength="50" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-sm-6">
                                <label for="txtLastName">Last Name</label>
                                <asp:TextBox ID="txtLastName" runat="server" MaxLength="50" CssClass="form-control"></asp:TextBox>
                            </div>
                        </div>
                        <div class="form-group">
                            <div class="col-sm-6">
                                <label for="txtMobile">Mobile No</label>
                                <asp:TextBox ID="txtMobile" runat="server" MaxLength="12" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-sm-6">
                                <label for="txtEmail">Email</label>
                                <asp:TextBox ID="txtEmail" runat="server" MaxLength="100" CssClass="form-control"></asp:TextBox>
                            </div>
                        </div>
                        <div class="form-group">
                            <div class="col-sm-6">
                                <label for="txtServiceAddress">Address</label>
                                <asp:TextBox ID="txtServiceAddress" runat="server" MaxLength="200" TextMode="MultiLine" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-sm-6">
                                <label for="txtPassword">Password</label>
                                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" MaxLength="15"></asp:TextBox>
                            </div>
                        </div>
                        <div class="clearfix"></div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div style="border: 1px solid #ccc; padding: 10px;">
                        <h4>Credit Card Details</h4>
                        <div class="form-group">
                            <label for="txtCCName">Name on Credit Card</label>
                            <asp:TextBox ID="txtCCName" runat="server" MaxLength="100" CssClass="form-control"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label for="txtCCNumber">Credit card Number</label>
                            <asp:TextBox ID="txtCCNumber" runat="server" CssClass="form-control" MaxLength="16"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label for="txtExpDate">Expiration Date</label>
                            <asp:TextBox ID="txtExpDate" runat="server" CssClass="form-control" MaxLength="7"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label for="txtCardtype">Card Type</label>
                            <asp:TextBox ID="txtCardtype" runat="server" CssClass="form-control" MaxLength="20"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label for="">Billing Address</label>
                            <asp:TextBox ID="txtBillingAddress" runat="server" CssClass="form-control" MaxLength="200" TextMode="MultiLine"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label for="txtCity">City</label>
                            <asp:TextBox ID="txtCity" runat="server" CssClass="form-control" MaxLength="50"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label for="txtState">State</label>
                            <asp:TextBox ID="txtState" runat="server" CssClass="form-control" MaxLength="50"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label for="txtZip">Zip</label>
                            <asp:TextBox ID="txtZip" runat="server" CssClass="form-control" MaxLength="10"></asp:TextBox>
                        </div>
                    </div>
                    <div class="form-group">
                        <div class="pull-right">
                            <asp:Button ID="Button1" runat="server" Text="Place Order" ValidationGroup="CC" CssClass="btn btn-primary" OnClick="Button1_Click" />
                        </div>
                    </div>
                </div>
            </div>
            <div class="row">
                <div class="col-md-12">
                    <div>
                        <asp:ValidationSummary ID="VS1" ValidationGroup="CC" runat="server" ShowMessageBox="true" ShowSummary="false" />
                        <asp:RequiredFieldValidator ID="RFV1" runat="server" ErrorMessage="Select appoinetmnet date to install" ControlToValidate="txtAppointment" Display="None" ValidationGroup="CC" SetFocusOnError="true"></asp:RequiredFieldValidator>
                        <asp:RequiredFieldValidator ID="RFV2" runat="server" ErrorMessage="Please enter your contact no" ControlToValidate="txtContactNo" Display="None" ValidationGroup="CC" SetFocusOnError="true"></asp:RequiredFieldValidator>
                        <asp:RequiredFieldValidator ID="RFV3" runat="server" ErrorMessage="Please enter your first name" ControlToValidate="txtFirstName" Display="None" ValidationGroup="CC" SetFocusOnError="true"></asp:RequiredFieldValidator>
                        <asp:RequiredFieldValidator ID="RFV4" runat="server" ErrorMessage="Please enter your last name" ControlToValidate="txtLastName" Display="None" ValidationGroup="CC" SetFocusOnError="true"></asp:RequiredFieldValidator>
                        <asp:RequiredFieldValidator ID="RFV5" runat="server" ErrorMessage="Please enter your mobile number" ControlToValidate="txtMobile" Display="None" ValidationGroup="CC" SetFocusOnError="true"></asp:RequiredFieldValidator>
                        <asp:RequiredFieldValidator ID="RFV6" runat="server" ErrorMessage="Please enter your email id" ControlToValidate="txtEmail" Display="None" ValidationGroup="CC" SetFocusOnError="true"></asp:RequiredFieldValidator>
                        <asp:RequiredFieldValidator ID="RFV7" runat="server" ErrorMessage="Please enter your service address" ControlToValidate="txtServiceAddress" Display="None" ValidationGroup="CC" SetFocusOnError="true"></asp:RequiredFieldValidator>
                        <asp:RequiredFieldValidator ID="RFV8" runat="server" ErrorMessage="Please enter your password" ControlToValidate="txtPassword" Display="None" ValidationGroup="CC" SetFocusOnError="true"></asp:RequiredFieldValidator>
                        <asp:RequiredFieldValidator ID="RFV9" runat="server" ErrorMessage="Please enter your name on credit card" ControlToValidate="txtCCName" Display="None" ValidationGroup="CC" SetFocusOnError="true"></asp:RequiredFieldValidator>
                        <asp:RequiredFieldValidator ID="RFV10" runat="server" ErrorMessage="Please enter your credit card number" ControlToValidate="txtCCNumber" Display="None" ValidationGroup="CC" SetFocusOnError="true"></asp:RequiredFieldValidator>
                        <asp:RequiredFieldValidator ID="RFV11" runat="server" ErrorMessage="Please enter your credit card expiration date" ControlToValidate="txtExpDate" Display="None" ValidationGroup="CC" SetFocusOnError="true"></asp:RequiredFieldValidator>
                        <asp:RequiredFieldValidator ID="RFV12" runat="server" ErrorMessage="Please enter your credit card billing address" ControlToValidate="txtBillingAddress" Display="None" ValidationGroup="CC" SetFocusOnError="true"></asp:RequiredFieldValidator>
                        <asp:RequiredFieldValidator ID="RFV13" runat="server" ErrorMessage="Please enter your city" ControlToValidate="txtCity" Display="None" ValidationGroup="CC" SetFocusOnError="true"></asp:RequiredFieldValidator>
                        <asp:RequiredFieldValidator ID="RFV14" runat="server" ErrorMessage="Please enter your state" ControlToValidate="txtState" Display="None" ValidationGroup="CC" SetFocusOnError="true"></asp:RequiredFieldValidator>
                        <asp:RequiredFieldValidator ID="RFV15" runat="server" ErrorMessage="Please enter your zip code" ControlToValidate="txtZip" Display="None" ValidationGroup="CC" SetFocusOnError="true"></asp:RequiredFieldValidator>
                    </div>
                </div>
            </div>
            <div class="row">
                <div class="col-md-12">
                </div>
            </div>
        </div>
        <%--<div id="dvPaymentOption" runat="server" visible="false">
            <div class="row">
                <div class="col-md-8">
                    <div>                         
                        <div id="AmazonLoginButton"></div>
                            <script type="text/javascript">
                                var authRequest;
                                OffAmazonPayments.Button("AmazonLoginButton", "A259QXCQR766RI", {
                                    type: "LwA",
                                    color: "Gold",
                                    authorization: function () {
                                        loginOptions = { scope: "profile postal_code payments:widget payments:shipping_address", popup: true };
                                        authRequest = amazon.Login.authorize(loginOptions, "https://iteleric.com/payment.aspx");
                                    },
                                    onError: function (error) {
                                        // something bad happened
                                    }
                                });
                            </script>
                    </div>
                </div>
            </div>
        </div>--%>
    </div>
</asp:Content>


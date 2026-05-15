using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Text;
using System.Web;

public partial class checkout : System.Web.UI.Page
{
    // SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["packageid"] == null)
        {
            Response.Redirect("~/alldeals.aspx");
        }
        else
        {
            //spnPackage.InnerHtml = Session["packageid"].ToString();
            spnPackage.InnerHtml = Session["packagename"].ToString();
            spnPackageType.InnerHtml = Session["packagetype"].ToString();
            spnTotalAmount.InnerHtml = Convert.ToDouble(Session["total"].ToString()).ToString("#0.00");
            string structname = Session["StructureName"].ToString();
            string unit = Session["Unit"].ToString();
            string zipcode = Session["zipcode"].ToString();

            txtServiceAddress.Text = structname + ", " + unit + ", " + zipcode;
        }
        if (!IsPostBack)
        {
            //dvCustomerInfo.Visible = true;
            //dvPaymentOption.Visible = false;
            SellerId.Value = ConfigurationManager.AppSettings["merchant_id"].ToString();
            paymentAmount.Value = Session["total"].ToString();
            amountCurrencyCode.Value = ConfigurationManager.AppSettings["currency_code"].ToString();
            noteToBuyer.Value = "Payment made for booking our following package " + Session["packagename"].ToString();
            returnURL.Value = ConfigurationManager.AppSettings["ReturnURL"].ToString();
            cancelReturnURL.Value = ConfigurationManager.AppSettings["CancelUrl"].ToString();
            accessKey.Value = ConfigurationManager.AppSettings["access_key"].ToString();
            Signature.Value = ConfigurationManager.AppSettings["ClientSecret"].ToString();
            lwaClientId.Value = ConfigurationManager.AppSettings["ClientID"].ToString();
        }
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        try
        {
            //if (conn.State != ConnectionState.Open)
            //{
            //    conn.Open();
            //}
            int customerId = SaveClient();
            if (customerId > 0)
            {
                Session["CustomerId"] = customerId;
                string packageId = Session["packageid"].ToString();
                string packageName = Session["packagename"].ToString();
                string packageType = Session["packagetype"].ToString();
                string subscriptionType = Session["subscriptionType"].ToString();
                double TotalAmount = Convert.ToDouble(Session["total"].ToString());
                int CustomerPackageId = AddCustomerPackage(customerId, packageId, packageName, packageType, subscriptionType);
                int PaymentId= AddPayment(customerId, CustomerPackageId, TotalAmount,LIVE_GlobalVars.EnCrypt(txtCCNumber.Text), LIVE_GlobalVars.EnCrypt(txtExpDate.Text), txtCCName.Text);
                Session["PaymentId"] = PaymentId;
                //noteToBuyer.Value = "Payment made for booking our following package " + Session["packagename"].ToString();
                //dvCustomerInfo.Visible = false;
                // dvPaymentOption.Visible = true;
                // dvMsg.Visible = false;

                Response.Redirect("payment.aspx");
            }
            else
            {
                dvMsg.InnerHtml = "Sorry !!! This email id is associated with other customer.";
                dvMsg.Visible = true;
            }
        }
        catch (Exception ex)
        {
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "checkout.aspx.cs", "Button1_Click");
            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','checkout.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Admin_Click'", conn);
            //cmd.ExecuteNonQuery();
        }
        //finally
        //{
        //    conn.Close(); //
        //}
    }

    protected int SaveClient()
    {
        int CustomerId = 0;
        using(SqlConnection conn= new SqlConnection(ctr))
        {
            SqlCommand custCommand = new SqlCommand("SP_InsertCustomers", conn);
            custCommand.CommandType = CommandType.StoredProcedure;
            custCommand.Parameters.Add("@FirstName", SqlDbType.VarChar).Value = txtFirstName.Text.Trim();
            custCommand.Parameters.Add("@LastName", SqlDbType.VarChar).Value = txtLastName.Text.Trim();
            custCommand.Parameters.Add("@Email", SqlDbType.VarChar).Value = txtEmail.Text.Trim();
            custCommand.Parameters.Add("@Password", SqlDbType.VarChar).Value = txtPassword.Text.Trim();
            custCommand.Parameters.Add("@ContactNo", SqlDbType.VarChar).Value = txtContactNo.Text.Trim();
            custCommand.Parameters.Add("@AppointmentDate", SqlDbType.DateTime).Value = Convert.ToDateTime(txtAppointment.Text);
            custCommand.Parameters.Add("@MobileNumber", SqlDbType.VarChar).Value = txtMobile.Text.Trim();
            custCommand.Parameters.Add("@ServiceAdddress", SqlDbType.VarChar).Value = txtServiceAddress.Text.Trim();
            custCommand.Parameters.Add("@BillingAddress", SqlDbType.VarChar).Value = txtBillingAddress.Text.Trim();
            custCommand.Parameters.Add("@City", SqlDbType.VarChar).Value = txtCity.Text.Trim();
            custCommand.Parameters.Add("@State", SqlDbType.VarChar).Value = txtState.Text.Trim();
            custCommand.Parameters.Add("@Zip", SqlDbType.VarChar).Value = txtZip.Text.Trim();
            custCommand.Parameters.Add("@CCName", SqlDbType.VarChar).Value = txtCCName.Text.Trim();
            custCommand.Parameters.Add("@CCNumber", SqlDbType.VarChar).Value = txtCCName.Text.Trim();
            custCommand.Parameters.Add("@CCType", SqlDbType.VarChar).Value = txtCardtype.Text.Trim();
            custCommand.Parameters.Add("@CCExpDate", SqlDbType.VarChar).Value = txtExpDate.Text.Trim();
            custCommand.Parameters.Add("@id", SqlDbType.Int).Direction = ParameterDirection.Output;
            conn.Open();
            custCommand.ExecuteNonQuery();
            CustomerId = int.Parse(custCommand.Parameters["@id"].Value.ToString());           
        }
        return CustomerId;
    }
    protected int AddCustomerPackage(int customerid, string PackageId, string PackageName, string PackageType, string SubscriptionType)
    {
        int CustomerPackageId = 0;
        using(SqlConnection conn= new SqlConnection(ctr))
        {
            SqlCommand pkgCommand = new SqlCommand("Sp_AddCustomerPackage", conn);
            pkgCommand.CommandType = CommandType.StoredProcedure;
            pkgCommand.Parameters.Add("@CustomerId", SqlDbType.Int).Value = customerid;
            pkgCommand.Parameters.Add("@PackageId", SqlDbType.VarChar).Value = PackageId;
            pkgCommand.Parameters.Add("@PackageName", SqlDbType.VarChar).Value = PackageName;
            pkgCommand.Parameters.Add("@PackageType", SqlDbType.VarChar).Value = PackageType;
            // pkgCommand.Parameters.Add("@ValidFrom", SqlDbType.DateTime).Value = ValidFrom;
            // pkgCommand.Parameters.Add("@ValidTo", SqlDbType.DateTime).Value = ValidTo;
            pkgCommand.Parameters.Add("@SubscriptionType", SqlDbType.VarChar).Value = SubscriptionType;
            pkgCommand.Parameters.Add("@id", SqlDbType.Int).Direction = ParameterDirection.Output;
            conn.Open();
            pkgCommand.ExecuteNonQuery();
            CustomerPackageId = int.Parse(pkgCommand.Parameters["@id"].Value.ToString());
        }
      
        return CustomerPackageId;
    }
    protected int AddPayment(int CustomerId, int CustomerPackageId, double TotalAmount, string CCNumber, string CCExpDate, string CCName)
    {
        int PaymentId = 0;
        using(SqlConnection conn= new SqlConnection(ctr))
        {
            SqlCommand payCommand = new SqlCommand("SP_InsertPayment", conn);
            payCommand.CommandType = CommandType.StoredProcedure;
            payCommand.Parameters.Add("@PaymentDate", SqlDbType.DateTime).Value = DateTime.Now;
            payCommand.Parameters.Add("@CustomerId", SqlDbType.Int).Value = CustomerId;
            payCommand.Parameters.Add("@CustomerPackageId", SqlDbType.Int).Value = CustomerPackageId;
            payCommand.Parameters.Add("@TotalAmount", SqlDbType.Money).Value = TotalAmount;
            payCommand.Parameters.Add("@CCNumberEnc", SqlDbType.VarChar).Value = CCNumber;
            payCommand.Parameters.Add("@CCExpDate", SqlDbType.VarChar).Value = CCExpDate;
            payCommand.Parameters.Add("@CCName", SqlDbType.VarChar).Value = CCName;
            payCommand.Parameters.Add("@id", SqlDbType.Int).Direction = ParameterDirection.Output;
            conn.Open();
            payCommand.ExecuteNonQuery();
            PaymentId = int.Parse(payCommand.Parameters["@id"].Value.ToString());

        }
        
        return PaymentId;


    }

    //protected void btnPayNow_Click(object sender, EventArgs e)
    //{
    //    string Url = "https://static-na.payments-amazon.com/OffAmazonPayments/us/sandbox/js/Widgets.js";
    //    string formId = "PaymentForm";

    //    StringBuilder htmlForm = new StringBuilder();
    //    htmlForm.AppendLine("<html>");
    //    htmlForm.AppendLine(String.Format("<body onload='document.forms[\"{0}\"].submit()'>", formId));
    //    htmlForm.AppendLine(String.Format("<form id='{0}' method='POST' action='{1}'>", formId, Url));
    //    htmlForm.AppendLine("<input type='hidden' name='SellerId' value='" + ConfigurationManager.AppSettings["merchant_id"].ToString() + "' />");
    //    htmlForm.AppendLine("<input type='hidden' name='immediateReturn' value='0' />");
    //    htmlForm.AppendLine("<input type='hidden' name='signature' value='" + ConfigurationManager.AppSettings["ClientSecret"].ToString() + "'/>");
    //    htmlForm.AppendLine("<input type='hidden' name=\"amount\" value='" + Convert.ToDouble(Session["total"].ToString()) + "' />");
    //    htmlForm.AppendLine("<input type='hidden' name=\"currencyCode\" value='" + ConfigurationManager.AppSettings["currency_code"].ToString() + "' />");
    //    htmlForm.AppendLine("<input type='hidden' name=\"signatureMethod\" value=\"HmacSHA256\" />");
    //    htmlForm.AppendLine("<input type='hidden' name=\"sellerNote\" value='Payment made for booking our following package " + Session["packagename"].ToString() + "' />");
    //    htmlForm.AppendLine("<input type='hidden' name=\"ipnUrl\" value=\"http://localhost:11548/payment.aspx\" />");
    //    htmlForm.AppendLine("<input type='hidden' name=\"accessKey\" value='AKIAJVV3ZQUCB5JKNDBQ' />");
    //    htmlForm.AppendLine("<input type='hidden' name=\"lwaClientId\" value='" + ConfigurationManager.AppSettings["ClientID"].ToString() + "' />");
    //    htmlForm.AppendLine("<input type='hidden' name=\"processImmediate\" value=\"1\" />");
    //    htmlForm.AppendLine("<input type='hidden' name=\"returnUrl\" value=\"http://localhost:11548/paymentsuccess.aspx\" />");
    //    htmlForm.AppendLine("<input type='hidden' name=\"referenceId\" value='" + Session["packageid"].ToString() + "' />");
    //    htmlForm.AppendLine("</form>");
    //    htmlForm.AppendLine("</body>");
    //    htmlForm.AppendLine("</html>");

    //    HttpContext.Current.Response.Clear();
    //    HttpContext.Current.Response.Write(htmlForm.ToString());
    //    HttpContext.Current.Response.End();
    //}
}
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Security.Cryptography;
using System.Text;
using Newtonsoft.Json;
using System.Data.SqlClient;
using System.Data;

public partial class payment : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["PaymentId"] == null)
            {
                Response.Redirect("alldeals.aspx");
            }

            OrderReference.Value = Session["PaymentId"].ToString();
            paymentAmount.Value = Session["total"].ToString();
            dvAmount.InnerHtml = "<h2>Payment Amount: $" + Convert.ToDecimal(Session["total"].ToString()).ToString("#0.00") + "</h2>";
            amountCurrencyCode.Value = ConfigurationManager.AppSettings["currency_code"].ToString();
            noteToBuyer.Value = "Payment made for booking our following package " + Session["packagename"].ToString();
            dvPackage.InnerHtml = "<h2>Payment made for booking our following package " + Session["packagename"].ToString() + "</h2>";

            string txtPackage = "<table class=\"table table-responsive table-bordered\">";
            txtPackage = txtPackage + "<thead><tr><th>S. No</th><th>Package Type</th><th>Package Name</th><th style='text-align:right;'>Price</th></tr></thead>";
            txtPackage = txtPackage + "<tbody>";
            using (SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
            {
                conn.Open();
                SqlCommand myComm = new SqlCommand("ShowCustomer_Package", conn);
                myComm.CommandType = CommandType.StoredProcedure;
                myComm.Parameters.Add("@packageId", SqlDbType.Int).Value = Convert.ToInt32(Session["PaymentId"].ToString());
                SqlDataReader Dr = myComm.ExecuteReader();
                decimal totalAmount = 0.0M;
                if (Dr.HasRows)
                {
                    int i = 0;
                    while (Dr.Read())
                    {
                        i++;
                        txtPackage = txtPackage + "<tr><td>" + i + "</td><td>" + Dr["PackageType"] + "</td><td>" + Dr["PackageName"] + "</td><td style='text-align:right;'>$" + Convert.ToDecimal(((decimal)Dr["Price"]).ToString()).ToString("0.00") + "</td></tr>";
                        totalAmount = totalAmount + (decimal)Dr["Price"];
                    }
                }
            }
            //if (conn.State != ConnectionState.Open)
            //{
            //    conn.Open();
            //}
            
            txtPackage = txtPackage + "<tr><td colspan='3' style='text-align:right;'><h4>Total Amount:</h4></td><td style='text-align:right;'><h4>$ " +/* totalAmount.ToString*/("0.00") + "</h4></td></tr>";
            txtPackage = txtPackage + "</tbody></table>";
            dvPackages.InnerHtml = txtPackage;
            //if (conn.State != ConnectionState.Closed)
            //{
            //    conn.Close();
            //}
        }
    }
    protected override void OnInit(EventArgs e)
    {
        ViewStateUserKey = Session.SessionID;
        base.OnInit(e);
    }
    [System.Web.Services.WebMethod]
    public static string AddRequiredParameters(string Amount, string CurrencyCode, string SellerNote, string CustomerPackageId)
    {
        // Mandatory fields
        string sellerId = ConfigurationManager.AppSettings["merchant_id"].ToString();
        string accessKey = ConfigurationManager.AppSettings["access_key"].ToString();
        string secretKey = ConfigurationManager.AppSettings["secret_key"].ToString();
        string lwaClientId = ConfigurationManager.AppSettings["ClientID"].ToString();

        if (String.IsNullOrEmpty(sellerId))
            throw new ArgumentNullException("sellerId", "sellerId is NULL, set the value in the configuration file ");
        if (String.IsNullOrEmpty(accessKey))
            throw new ArgumentNullException("accessKey", "accessKey is NULL, set the value in the configuration file ");
        if (String.IsNullOrEmpty(secretKey))
            throw new ArgumentNullException("secretKey", "secretKey is NULL, set the value in the configuration file ");
        if (String.IsNullOrEmpty(lwaClientId))
            throw new ArgumentNullException("lwaClientId", "lwaClientId is NULL, set the value in the configuration file ");

        string amount = Amount;

        /* Add http:// or https:// before your Return URL
         * Return URL - The webpage of your site where the buyer should be redirected to after the payment is successful.
         * Cancel Return URL - The webpage of your site where the buyer should be redirected to if the buyer abandons the checkout
         * or the transaction fails.
         */
        string returnURL = ConfigurationManager.AppSettings["ReturnURL"].ToString(); ;
        string cancelReturnURL = ConfigurationManager.AppSettings["CancelUrl"].ToString();

        // Optional fields
        string currencyCode = CurrencyCode;
        string sellerNote = SellerNote;
        string sellerOrderId = CustomerPackageId;
        string shippingAddressRequired = "true";
        string paymentAction = "AuthorizeAndCapture";

        IDictionary<String, String> parameters = new Dictionary<String, String>();
        parameters.Add("accessKey", accessKey);
        parameters.Add("sellerId", sellerId);
        parameters.Add("amount", amount);
        parameters.Add("returnURL", returnURL);
        parameters.Add("cancelReturnURL", cancelReturnURL);
        parameters.Add("lwaClientId", lwaClientId);
        parameters.Add("sellerNote", sellerNote);
        parameters.Add("sellerOrderId", sellerOrderId);
        parameters.Add("currencyCode", currencyCode);
        parameters.Add("shippingAddressRequired", shippingAddressRequired);
        parameters.Add("paymentAction", paymentAction);

        string Signature = SignParameters(parameters, secretKey);

        IDictionary<String, String> SortedParameters =
                  new SortedDictionary<String, String>(parameters, StringComparer.Ordinal);
        SortedParameters.Add("signature", UrlEncode(Signature, false));

        var jsonSerializer = new System.Web.Script.Serialization.JavaScriptSerializer();
        return (jsonSerializer.Serialize(SortedParameters));

    }
    private static string GetParametersAsString(IDictionary<String, String> parameters)
    {
        StringBuilder data = new StringBuilder();
        foreach (String key in (IEnumerable<String>)parameters.Keys)
        {
            String value = parameters[key];
            if (value != null)
            {
                data.Append(key);
                data.Append('=');
                data.Append(UrlEncode(value, false));
                data.Append('&');
            }
        }
        String result = data.ToString();
        return result.Remove(result.Length - 1);
    }
    private static String SignParameters(IDictionary<String, String> parameters, String key)
    {
        String signatureVersion = "2";

        KeyedHashAlgorithm algorithm = new HMACSHA256();

        String stringToSign = null;
        if ("2".Equals(signatureVersion))
        {
            String signatureMethod = "HmacSHA256";
            algorithm = KeyedHashAlgorithm.Create(signatureMethod.ToUpper());
            stringToSign = CalculateStringToSignV2(parameters);
        }
        else
        {
            throw new Exception("Invalid Signature Version specified");
        }
        return Sign(stringToSign, key, algorithm);
    }
    private static String CalculateStringToSignV2(IDictionary<String, String> parameters)
    {
        StringBuilder data = new StringBuilder();
        IDictionary<String, String> sorted =
              new SortedDictionary<String, String>(parameters, StringComparer.Ordinal);
        data.Append("POST");
        data.Append("\n");
        data.Append("payments.amazon.com");
        data.Append("\n");
        data.Append("/");
        data.Append("\n");
        foreach (KeyValuePair<String, String> pair in sorted)
        {
            if (pair.Value != null)
            {
                data.Append(UrlEncode(pair.Key, false));
                data.Append("=");
                data.Append(UrlEncode(pair.Value, false));
                data.Append("&");
            }

        }

        String result = data.ToString();
        return result.Remove(result.Length - 1);
    }
    private static String UrlEncode(String data, bool path)
    {
        StringBuilder encoded = new StringBuilder();
        String unreservedChars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789-_.~" + (path ? "/" : "");

        foreach (char symbol in System.Text.Encoding.UTF8.GetBytes(data))
        {
            if (unreservedChars.IndexOf(symbol) != -1)
            {
                encoded.Append(symbol);
            }
            else
            {
                encoded.Append("%" + String.Format("{0:X2}", (int)symbol));
            }
        }

        return encoded.ToString();

    }
    private static String Sign(String data, String key, KeyedHashAlgorithm algorithm)
    {
        Encoding encoding = new UTF8Encoding();
        algorithm.Key = encoding.GetBytes(key);
        return Convert.ToBase64String(algorithm.ComputeHash(
            encoding.GetBytes(data.ToCharArray())));
    }


}
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class PaymentSuccess : System.Web.UI.Page
{
    //SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    protected void Page_Load(object sender, EventArgs e)
    {
        string TransactionId = "";
        string TransactionCode = "";
        string TransactionAction = "";
        string sellerOrderId = "";
        if (string.IsNullOrEmpty(Request.QueryString["resultCode"]))
        {
            Response.Redirect("~/");
        }
        if (!IsPostBack)
        {
            foreach (string key in Request.QueryString)
            {
                if(key== "resultCode")
                {
                    TransactionCode = Request.QueryString[key];
                }
                if (key == "orderReferenceId")
                {
                    TransactionId = Request.QueryString[key];
                }
                if (key == "paymentAction")
                {
                    TransactionAction = Request.QueryString[key];
                }
                if(key== "sellerOrderId")
                {
                    sellerOrderId= Request.QueryString[key];
                }
            }
          using( SqlConnection conn = new SqlConnection(ctr))
            {
                conn.Open();
                string sqlQuery = "Update Payments set TransactionId='" + TransactionId + "', TransactionCode='" + TransactionCode + "',TransactionAction='" + TransactionAction + "' where PaymentId=" + Convert.ToUInt32(sellerOrderId);
                SqlCommand myCommand = new SqlCommand(sqlQuery, conn);
                myCommand.CommandType = CommandType.Text;
                myCommand.ExecuteNonQuery();

                string txtPackage = "<table class=\"table table-responsive table-bordered\">";
                txtPackage = txtPackage + "<thead><tr><th>S. No</th><th>Package Type</th><th>Package Name</th><th style='text-align:right;'>Price</th></tr></thead>";
                txtPackage = txtPackage + "<tbody>";

                SqlCommand myComm = new SqlCommand("ShowCustomer_Package", conn);
                myComm.CommandType = CommandType.StoredProcedure;
                myComm.Parameters.Add("@packageId", SqlDbType.Int).Value = Convert.ToInt32(sellerOrderId);
                SqlDataReader Dr = myComm.ExecuteReader();
                decimal totalAmount = 0.0M;
                string strPackage = "";
                if (Dr.HasRows)
                {
                    int i = 0;
                    while (Dr.Read())
                    {
                        i++;
                        txtPackage = txtPackage + "<tr><td>" + i + "</td><td>" + Dr["PackageType"] + "</td><td>" + Dr["PackageName"] + "</td><td style='text-align:right;'>$" + Convert.ToDecimal(((decimal)Dr["Price"]).ToString()).ToString("0.00") + "</td></tr>";
                        strPackage = strPackage + Dr["PackageName"] + "<br>";
                        totalAmount = totalAmount + (decimal)Dr["Price"];
                    }
                }
                txtPackage = txtPackage + "<tr><td colspan='3' style='text-align:right;'><h4>Total Amount:</h4></td><td style='text-align:right;'><h4>$ " + totalAmount.ToString("0.00") + "</h4></td></tr>";
                txtPackage = txtPackage + "</tbody></table>";
                dvPackages.InnerHtml = txtPackage;
                SendConfirmation(TransactionId, strPackage, totalAmount.ToString("0.00"));
            }
            //if (conn.State != ConnectionState.Open)
            //{

            //}

            //if (conn.State != ConnectionState.Closed)
            //{
            //    conn.Close();
            //}
          

        }
        clearSession();
    }
    protected void SendConfirmation(string TransactionId, string PackageName, string PackageAmount)
    {
        try
        {
            //if (conn.State != ConnectionState.Open)
            //{
            //    conn.Open();
            //}
            using(SqlConnection conn= new SqlConnection(ctr))
            {
                conn.Open();
                var custid = int.Parse(Session["CustomerId"].ToString());
                var SqlQuery = "Select * from Customers where customerid=" + custid;
                SqlCommand myCommand = new SqlCommand(SqlQuery, conn);
                SqlDataReader DR = myCommand.ExecuteReader();
                string Uname = "", Uemail = "", Uaddress = "";

                if (DR.HasRows)
                {
                    DR.Read();
                    Uname = DR["FirstName"].ToString() + " " + DR["LastName"].ToString();
                    Uemail = DR["Email"].ToString();
                    Uaddress = DR["ServiceAdddress"].ToString();
                }
                var mailContents = System.IO.File.ReadAllText(Server.MapPath(@"~/Mailer/ConfirmBooking.html"));
                mailContents = mailContents.Replace("#Name#", Uname);
                mailContents = mailContents.Replace("#TransactionId#", TransactionId);
                mailContents = mailContents.Replace("#PaymentStatus#", "Success");
                mailContents = mailContents.Replace("#BookingDate#", DateTime.Now.ToString());
                mailContents = mailContents.Replace("#PackageName# ", PackageName);
                mailContents = mailContents.Replace("#PackageAmount#", PackageAmount);
                mailContents = mailContents.Replace("#InstallationAddress#", Uaddress);

                var objMail = new SendMail();
                objMail.SendGoDaddyMail(Uemail,
                      ConfigurationManager.AppSettings["FROM"],
                      ConfigurationManager.AppSettings["CC"],
                      ConfigurationManager.AppSettings["SMTP"],
                      Convert.ToInt32(ConfigurationManager.AppSettings["PORT"]),
                      ConfigurationManager.AppSettings["PASSWORD"],
                      "Iteleric - Booking Confirmed",
                      mailContents);
            }
            
        }
        catch (Exception ex)
        {
            Response.Write(ex);
        }
    }
    public void clearSession()
    {
        Session.Abandon();
        Session.Clear();
    }
}
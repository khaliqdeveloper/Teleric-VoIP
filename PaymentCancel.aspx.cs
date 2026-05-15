using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class PaymentCancel : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (string.IsNullOrEmpty(Request.QueryString["resultCode"]))
        {
            Response.Redirect("~/");
        }
        string resultCode = "";
        string failureCode = "";
        if(!string.IsNullOrEmpty(Request.QueryString["resultCode"]))
        {
            resultCode = Request.QueryString["resultCode"].ToString();
        }
        if (!string.IsNullOrEmpty(Request.QueryString["failureCode"]))
        {
            failureCode = Request.QueryString["failureCode"].ToString();
        }
        Request.QueryString["failureCode"].ToString();

       
            string PaymentId = "";
        if(Session["PaymentId"] !=null)
        {
            PaymentId = Session["PaymentId"].ToString();
        }
        using (SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
        {
            conn.Open();
            string sqlQuery = "Update payments set TransactionCode=@TransactionCode, TransactionAction=@TransactionAction where PaymentId=@PaymentId";

            SqlCommand myCommand = new SqlCommand(sqlQuery, conn);
            myCommand.Parameters.AddWithValue("@TransactionCode", resultCode);
            myCommand.Parameters.AddWithValue("@TransactionAction", failureCode);
            myCommand.Parameters.AddWithValue("@PaymentId", Convert.ToUInt32(PaymentId));
            myCommand.CommandType = CommandType.Text;
            myCommand.ExecuteNonQuery();

        }
        //if (conn.State != ConnectionState.Open)
        //{
        //    conn.Open();
        //}
        //if (conn.State != ConnectionState.Closed)
        //{
        //    conn.Close();
        //}
        string packageName="";
        string packageAmount="";
        if (Session["packagename"] != null)
        {
            packageName = Session["packagename"].ToString();
        }
        if (Session["total"] != null)
        {
            packageAmount = Session["total"].ToString();
        }
        dvPackage.InnerText = packageName;
        dvPackageAmount.InnerText = "Package Amount: $" +  Convert.ToUInt32(packageAmount).ToString("0.00");
    }
}
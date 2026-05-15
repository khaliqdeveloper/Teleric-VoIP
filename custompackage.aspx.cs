using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class AllDeals : System.Web.UI.Page
{
    // SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    int intCount = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        ShowPackages();
    }
    public void ShowPackages()
    {
        try
        {
            string strSql1 = "Select PackageType from Packages group by PackageType";
            //if (conn.State != ConnectionState.Open)
            //{
            //    conn.Open();
            //}
            using (SqlConnection conn = new SqlConnection(ctr))
            {
                SqlDataAdapter da = new SqlDataAdapter(strSql1, conn);
                DataSet ds = new DataSet();
                conn.Open();
                da.Fill(ds, "group");
                string txtPackage = "<div class=\"row\">";
                foreach (DataRow dr in ds.Tables["group"].Rows)
                {
                    string strSql = "Select * from Packages where PackageType ='" + dr["PackageType"] + "'";
                    SqlDataAdapter da1 = new SqlDataAdapter(strSql, conn);
                    DataSet ds1 = new DataSet();
                    da1.Fill(ds1, "details");
                    txtPackage = txtPackage + "<div class=\"col-md-12\">";
                    txtPackage = txtPackage + "<h4>" + dr["PackageType"] + "</h4><table class=\"table table-responsive table-bordered\">";
                    foreach (DataRow dr1 in ds1.Tables["details"].Rows)
                    {
                        var chkVal = dr1["PackageId"] + "~" + dr["PackageType"] + "~" + dr1["PackageName"] + "~" + Convert.ToDecimal(dr1["Price"].ToString()).ToString("#0.00");
                        txtPackage = txtPackage + "<tr><td width='10%'><input value=\"" + chkVal + "\" type=\"radio\" name=\"" + dr["PackageType"] + "\"></td><td width='75%'>" + dr1["PackageName"] + "</td><td width='15%' align='right'>$" + Convert.ToDecimal(dr1["Price"].ToString()).ToString("#0.00") + "</td></tr>";
                    }
                    txtPackage = txtPackage + "</table></div>";
                }
                txtPackage = txtPackage + "</div>";
                dvPackage.InnerHtml = txtPackage;
            }

        }
        catch (Exception ex)
        {

        }
        //finally
        //{
        //    conn.Close();
        //}
    }


}
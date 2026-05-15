using System;
using System.Collections;
using System.Configuration;
using System.Data;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Data.SqlClient;



public partial class ShoppingCart : System.Web.UI.Page
{
    // SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    protected void Page_Load(object sender, EventArgs e)
    {
        //conn.Open();
        Label7.Text = Session["packageid"].ToString();
        var PkgType = Session["subscriptionType"].ToString();
        LoadPlanDetails(PkgType);
    }

    public void LoadPlanDetails(string PkgType)
    {
        string SqlQuery = "";
        if(PkgType=="C")
        {
            using(SqlConnection conn= new SqlConnection(ctr))
            {
                SqlQuery = "SELECT PackageId,PackageType,PackageName,Periodicity,Price, PackageDetail FROM Packages where PackageId in (" + Session["packageid"].ToString() + ")";
                SqlCommand cmd = new SqlCommand(SqlQuery, conn);
                SqlDataReader dr;
                conn.Open();
                dr = cmd.ExecuteReader();
                Session["packagetype"] = "Custom Package";
                Session["packagename"] = "Custom Package";
                decimal price = 0.0M;
                string PackageDetails = "";
                if (dr.HasRows)
                {
                    int i = 1;
                    while (dr.Read())
                    {
                        price = price + Convert.ToDecimal(dr["Price"].ToString());
                        if (i == 1)
                        {
                            PackageDetails = PackageDetails + dr["PackageName"].ToString();
                        }
                        else
                        {
                            PackageDetails = PackageDetails + ", " + dr["PackageName"].ToString();
                        }
                        i++;
                    }
                    if (!dr.IsClosed)
                    {
                        dr.Close();
                    }
                }
            
                Label1.Text = PackageDetails;
                Label2.Text = Session["packagename"].ToString();
                Session["packagedetail"] = PackageDetails;
                Session["price"] = price;
                Label4.Text = Convert.ToDouble(price).ToString("#0.00");
            }
        }
        else if (PkgType == "O")
        {
            SqlQuery = "Select * from ComboOffer where id=" + Session["packageid"].ToString();
            using(SqlConnection conn= new SqlConnection(ctr))
            {
                SqlCommand cmd = new SqlCommand(SqlQuery, conn);
                cmd.CommandType = CommandType.Text;
                SqlDataReader dr;
                conn.Open();
                dr = cmd.ExecuteReader();
                if (dr.HasRows)
                {
                    dr.Read();
                    Session["packagetype"] = "Combo Offer";
                    Session["packagename"] = "Combo Offer";
                    Session["price"] = dr["Price"].ToString();
                    Session["packagedetail"] = dr["Internet"].ToString() + " " + dr["TV"].ToString() + " Channel " + dr["Phone"].ToString() + " " + dr["HomeSecurity"].ToString();
                    Label1.Text = Session["packagedetail"].ToString();
                    Label2.Text = Session["packagename"].ToString();
                    string price = Session["price"].ToString();
                    Label4.Text = Convert.ToDouble(price).ToString("#0.00");
                }
                if (!dr.IsClosed)
                {
                    dr.Close();
                }
            }
            
        }
        else
        {
            using(SqlConnection conn= new SqlConnection(ctr))
            {
                SqlQuery = "SELECT PackageId,PackageType,PackageName,Periodicity,Price, PackageDetail FROM Packages where PackageId = " + Session["packageid"].ToString();
                SqlCommand cmd = new SqlCommand(SqlQuery, conn);
                cmd.CommandType = CommandType.Text;
                SqlDataReader dr;
                conn.Open();
                dr = cmd.ExecuteReader();
                if (dr.HasRows)
                {
                    dr.Read();
                    Session["packagetype"] = dr["PackageType"];
                    Session["packagename"] = dr["PackageName"];
                    Session["price"] = dr["Price"].ToString();
                    Session["packagedetail"] = dr["PackageDetail"].ToString();
                    Label1.Text = Session["packagedetail"].ToString();
                    Label2.Text = Session["packagename"].ToString();
                    string price = Session["price"].ToString();
                    Label4.Text = Convert.ToDouble(price).ToString("#0.00");
                }
                if (!dr.IsClosed)
                {
                    dr.Close();
                }
            }
            
        }       
      
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/Modem.aspx");
    }
}
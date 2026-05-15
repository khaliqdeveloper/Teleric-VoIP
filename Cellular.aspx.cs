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

public partial class Cellular : System.Web.UI.Page
{
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();

    protected void Page_Load(object sender, EventArgs e)
    {
        LoadDataListDetails();
    }


    public void LoadDataListDetails()
    {
        try
        {
            string s1 = "Cellular";
            using(SqlConnection conn= new SqlConnection(ctr))
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT PackageId,PackageType,PackageName,Periodicity,Price FROM Packages where PackageType = '" + s1.ToString() + "' order by createddate desc", conn);
                DataSet ds = new DataSet();
                conn.Open();
                da.Fill(ds, "Packages");
                DataList1.DataSource = ds;
                DataList1.DataBind();
            }            
        }
        catch (Exception ex)
        {
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "Cellular.aspx", "LoadDataListDetails");
            
        }
    }
}
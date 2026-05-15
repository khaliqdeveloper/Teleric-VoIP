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

public partial class Internet : System.Web.UI.Page
{

    // SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    //SqlDataAdapter adp = new SqlDataAdapter();  // for fetch the records acc. to condition
    //DataTable dt = new DataTable(); // fill the fetched records
    //DataTable tb; // will store the session
    //TextBox txt_qty; // for Product Quantity
    //Label lb_Footer_total = null; // for total Product Price
    //DataRowView r; // for Datarows

    protected void Page_Load(object sender, EventArgs e)
    {
      //  conn.Open();
        LoadDataListDetails();

    }


    public void LoadDataListDetails()
    {
        try
        {
            //conn.Open();
            string s1 = "Internet";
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
            //lblException.Visible = true;
            //lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "Internet.aspx", "LoadDataListDetails");
            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','Internet.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Page_Load'", conn);
            //cmd.ExecuteNonQuery();
        }
        //finally
        //{
        //    //
        //}
    }
}
using System;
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

public partial class view : System.Web.UI.Page
{
    //SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    protected void Page_Load(object sender, EventArgs e)
    {
        //conn.Open();
        if (!IsPostBack)
        {
            showFranchise();
        }

    }
    public void showFranchise()
    {
        try
        {
            //if (conn.State != ConnectionState.Open)
            //{
            //    conn.Open();
            //}
            using(SqlConnection conn= new SqlConnection(ctr))
            {
                SqlDataAdapter da = new SqlDataAdapter("select  FranchiseId,FirstName,LastName,Telephone,Mobile,EmailId,Address,City,State,Zipcode from FranchiseApplication", conn);
                DataSet ds = new DataSet();
                conn.Open();
                da.Fill(ds, "FranchiseApplication");
                GridView1.DataSource = ds;
                GridView1.DataBind();
                SqlCommand cmd = new SqlCommand("select COUNT(*) from FranchiseApplication", conn);
                int intCount = int.Parse(cmd.ExecuteScalar().ToString());
                lblRecCount.Text = intCount.ToString();
            }
           

        }
        catch (Exception ex)
        {
            lblException1.Visible = true;
            lblException1.Text = "ERROR :" + ex.Message;


        }
        //finally
        //{
        //  //  conn.Close(); //
        //}

    }
}
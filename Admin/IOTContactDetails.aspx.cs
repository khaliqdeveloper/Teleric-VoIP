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

public partial class Admin_IOTContactDetails : System.Web.UI.Page
{
    

    protected void Page_Load(object sender, EventArgs e)
    {
//conn.Open();
        ViewContactDetails(); 

      

    }
    public void ViewContactDetails()
    {
        using(SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
        {
            try
            {
                if (conn.State != ConnectionState.Open)
                {
                    conn.Open();
                }
                SqlDataAdapter da = new SqlDataAdapter("select * from  IOTContact", conn);
                DataSet ds = new DataSet();
                da.Fill(ds, "IOTContact");
                GridView1.DataSource = ds;
                GridView1.DataBind();
                SqlCommand cmd = new SqlCommand("select COUNT(*) from IOTContact", conn);
                int intCount = int.Parse(cmd.ExecuteScalar().ToString());
                lblRecCount.Text = intCount.ToString();

            }
            catch (Exception ex)
            {
                lblException1.Visible = true;
                lblException1.Text = "ERROR :" + ex.Message;


            }
            finally
            {
                //conn.Close(); //
            }
        }
       

    }



    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GridView1.PageIndex = e.NewPageIndex;
        ViewContactDetails();
    }
}
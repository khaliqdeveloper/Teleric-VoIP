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


public partial class Admin_Role : System.Web.UI.Page
{
    // SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();

    protected void Page_Load(object sender, EventArgs e)
    {
        //conn.Open();
        if (!IsPostBack)
        { }

    }
    protected void btnAddAdmin_Click(object sender, EventArgs e)
    {
        try
        {
           using(SqlConnection conn= new SqlConnection(ctr))
            {

                conn.Open();
                string sqlStr = "INSERT INTO Role values(@role)";

                SqlCommand cmd = new SqlCommand(sqlStr, conn);
                cmd.Parameters.AddWithValue("@role", txtrole.Text.ToString());
                cmd.ExecuteNonQuery();

                txtrole.Text = "";

                Response.Write("<script> alert('Saved Successfully')</script>");
              

            }

        }


        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
           
        }
        
    }
   
    protected void btnCancel_Click(object sender, EventArgs e)
    {
        txtrole.Text = "";
    }
}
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


public partial class AdminLogin : System.Web.UI.Page
{
    //SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    public int intLoginStatus = 10;
    //int intTitleId = 0;

    protected void Page_Load(object sender, EventArgs e)
    {
      //  conn.Open();
    }
    public void btnLogin_Click(object sender, EventArgs e)
    {
        intLoginStatus = 15;
        Session["LoginStatus"] = intLoginStatus;
        //if (conn.State != ConnectionState.Open)
        //{
        //    conn.Open();
        //}
        using(SqlConnection conn= new SqlConnection(ctr))
        {
            SqlCommand cmd = new SqlCommand("select id,loginid,password from Admin where LoginId= @LoginID and Password = @Password", conn);
            cmd.Parameters.AddWithValue("@LoginID", txtUserName.Text.Replace("'", "''").Trim());
            cmd.Parameters.AddWithValue("@Password", txtPassword.Text.Replace("'", "''").Trim());
            SqlDataReader dr;
            conn.Open();
            dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                Session["AdminId"] = dr["id"].ToString();
                Session["loginName"] = dr["loginid"].ToString();
                Session["LoginType"] = "SU";
                Session["LoginStatus"] = "10";
                FormsAuthentication.RedirectFromLoginPage(txtUserName.Text, true);
                Response.Redirect("~/Admin/Admin.aspx");
            }
            else
            {
                //Response.Write("Invalid Login Id and Password");
                Response.Write("<script>alert('Invalid Login Id and Password')</script>");
            }
            dr.Close();
        }
       
        //if (conn != null) conn.Close();
    }

    protected void btnCancel_Click(object sender, EventArgs e)
    {
        txtUserName.Text = "";
        txtPassword.Text = "";
      
    }
}
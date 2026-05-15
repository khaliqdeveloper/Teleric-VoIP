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
    public int intLoginStatus = 10;
    //int intTitleId = 0;

    protected void Page_Load(object sender, EventArgs e)
    {
     //   conn.Open();
    }
    public void btnLogin_Click(object sender, EventArgs e)
    {
        intLoginStatus = 15;
        Session["LoginStatus"] = intLoginStatus;
        using (SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
        {
            conn.Open();
            SqlCommand cmd = new SqlCommand("select id,loginid,password from Admin where LoginId=@LoginId and Password =@Password", conn);
            cmd.Parameters.AddWithValue("@LoginId", txtUserName.Text.Replace("'", "''").Trim());
            cmd.Parameters.AddWithValue("@Password", txtPassword.Text.Replace("'", "''").Trim());
            SqlDataReader dr;
            dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                Session["AdminId"] = dr["id"].ToString();
                Session["loginName"] = dr["loginid"].ToString();
                Session["LoginType"] = "SU";
                Session["LoginStatus"] = "10";
                FormsAuthentication.RedirectFromLoginPage(txtUserName.Text, true);
                Response.Redirect("~/Admin.aspx");
            }
            else
            {
                //Response.Write("Invalid Login Id and Password");
                Response.Write("<script>alert('Invalid Login Id and Password')</script>");
            }
            dr.Close();
        }
        
    }

    protected void btnCancel_Click(object sender, EventArgs e)
    {
        txtUserName.Text = "";
        txtPassword.Text = "";
      
    }
}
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

public partial class Admin : System.Web.UI.Page
{
    string strAdminId = "";
    string created = "";
    //SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);

    protected void Page_Load(object sender, EventArgs e)
    {
      //  conn.Open();
        if (!IsPostBack)
        {


            if (Session["AdminId"] == null && Session["loginName"] == null)
            {
                //strAdminId = "null";
                Response.Redirect("~/AdminLogin.aspx");
            }
          

        }
    }
}
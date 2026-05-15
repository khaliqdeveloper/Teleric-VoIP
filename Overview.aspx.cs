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
using System.Web.Mail;

public partial class Overview : System.Web.UI.Page
{
    //SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["Name"] == null && Session["Name"] == null)
        {
            //strAdminId = "null";
            Response.Redirect("~/Login.aspx");
        }
        else
        {
            lblName.Text = (string)(Session["Name"]);
        }
    }
}
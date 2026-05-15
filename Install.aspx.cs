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

public partial class Install : System.Web.UI.Page
{
   // SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    protected void Page_Load(object sender, EventArgs e)
    {
        Session["packageid"] = Label1.Text.ToString();
        string structname =   Session["StructureName"].ToString();
        string unit =  Session["Unit"].ToString();
        string zipcode = Session["zipcode"].ToString();

        TextBox7.Text =  structname + ", "  + unit  + ", " + zipcode;
        Label12.Text = Session["total"].ToString();
        Label14.Text = Session["total"].ToString();
            
    }

    //protected void Calendar1_SelectionChanged(object sender, EventArgs e)
    //{
    //    TextBox1.Text = Calendar1.SelectedDate.ToString("dd/MM/yyyy");
    //}

    protected void Button1_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/CreditCard.aspx");
    }
}
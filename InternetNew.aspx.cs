using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
//using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class InternetNew : System.Web.UI.Page
{
    string cstring = ConfigurationManager.AppSettings["CONN"].ToString();
    // SqlConnection conn = new SqlConnection(cstring);
    public int intLoginStatus = 10;
    DataTable dt = new DataTable();
    DataSet ds = new DataSet();
    int x;
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnAvaiability_Click(object sender, EventArgs e)
    {
        using (SqlConnection conn = new SqlConnection(cstring))
        {
            conn.Open();
            string sqlStr = "SELECT id,StructureName,Unit,Zip FROM AddressDetails WHERE StructureName = @StructureName OR Unit = @Unit OR Zip =@Zip";
            SqlDataAdapter da = new SqlDataAdapter(sqlStr, conn);
            da.SelectCommand.Parameters.AddWithValue("@StructureName", txtStreetAddress.Text.Trim());
            da.SelectCommand.Parameters.AddWithValue("@Unit", txtUnit.Text.Trim());
            da.SelectCommand.Parameters.AddWithValue("@Zip", txtZip.Text.Trim());

            da.Fill(ds);

            if (ds.Tables[0].Rows.Count == 0)
            {
                //Response.Redirect(Url.Value);
                Session["StructureName"] = txtStreetAddress.Text.Trim();
                Session["Unit"] = txtUnit.Text.Trim();
                Session["zipcode"] = txtZip.Text.Trim();
                Response.Write("<script src='https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js'></script><script>$(document).ready(function(){$('#returnfalse').click();});</script>");
                //Response.Redirect("~/InsertInfo.aspx");
                return;
            }
            x = int.Parse(ds.Tables[0].Rows[0]["id"].ToString());
            {
                if (x != 0)
                {
                    Session["StructureName"] = txtStreetAddress.Text.Trim();
                    Session["Unit"] = txtUnit.Text.Trim();
                    Session["zipcode"] = txtZip.Text.Trim();
                    Response.Write("<script src='https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js'></script><script>$(document).ready(function(){$('#achr').click();});</script>");
                }
            }
        }
    }
}
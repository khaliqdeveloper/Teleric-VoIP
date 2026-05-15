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

public partial class MasterPage : System.Web.UI.MasterPage
{
     string cstring = ConfigurationManager.AppSettings["CONN"].ToString();
   // SqlConnection conn = new SqlConnection(cstring);
    public int intLoginStatus = 10;
    DataTable dt = new DataTable();
    DataSet ds = new DataSet();

    int x;
    protected void Page_Load(object sender, EventArgs e)
    {

      //  conn.Open();
    }


    protected void btnavaliable_Click(object sender, EventArgs e)
    {
        using (SqlConnection conn = new SqlConnection(cstring))
        {

            string sqlStr = "SELECT id,StructureName,Unit,Zip FROM AddressDetails WHERE StructureName = @StructureName OR Unit = @Unit OR Zip =@Zip";
            SqlDataAdapter da = new SqlDataAdapter(sqlStr, conn);
            da.SelectCommand.Parameters.AddWithValue("@StructureName", txtAddress.Text.Trim());
            da.SelectCommand.Parameters.AddWithValue("@Unit", txtUnit.Text.Trim());
            da.SelectCommand.Parameters.AddWithValue("@Zip", txtZip.Text.Trim());
            conn.Open();
            da.Fill(ds);

            if (ds.Tables[0].Rows.Count == 0)
            {
                //Response.Redirect(Url.Value);
                Session["StructureName"] = txtAddress.Text.ToString();
                Session["Unit"] = txtUnit.Text.ToString();
                Session["zipcode"] = txtZip.Text.ToString();
                Response.Write("<script src='https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js'></script><script>$(document).ready(function(){$('#returnfalse').click();});</script>");
                return;
            }
            x = int.Parse(ds.Tables[0].Rows[0]["id"].ToString());
            {
                if (x != 0)
                {
                    Session["StructureName"] = txtAddress.Text.ToString();
                    Session["Unit"] = txtUnit.Text.ToString();
                    Session["zipcode"] = txtZip.Text.ToString();
                    Response.Write("<script src='https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js'></script><script>$(document).ready(function(){$('#achr').click();});</script>");
                    return;

                }
            }
        }
    }
}

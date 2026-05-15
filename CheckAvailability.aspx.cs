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

public partial class CheckAvailability : System.Web.UI.Page
{
    DataSet ds = new DataSet();
    // SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    int x;
    bool fromNewTemplate = true;
    protected void Page_Load(object sender, EventArgs e)
    {
       
        if (Request.QueryString["cartid"] != null)
        {
            Session["packageid"] = Request.QueryString["cartid"];
            Session["subscriptionType"] = Request.QueryString["type"];
            Url.Value = Request.QueryString["url"];
            fromNewTemplate = false;
        }
    }

    protected void Button2_Click1(object sender, EventArgs e)
    {
        //if (conn.State != ConnectionState.Open)
        //{
        //    conn.Open();
        //}
        using (SqlConnection conn = new SqlConnection(ctr))
        {
            string sqlStr = "SELECT id,StructureName,Unit,Zip FROM AddressDetails WHERE StructureName = @StructureName OR Unit = @Unit OR Zip =@Zip";

            SqlDataAdapter da = new SqlDataAdapter(sqlStr, conn);
            da.SelectCommand.Parameters.AddWithValue("@StructureName", TextBox1.Text.Trim());
            da.SelectCommand.Parameters.AddWithValue("@Unit", TextBox2.Text.Trim());
            da.SelectCommand.Parameters.AddWithValue("@Zip", TextBox3.Text.Trim());
            conn.Open();
            da.Fill(ds);

            if (ds.Tables[0].Rows.Count == 0)
            {
               
                //Response.Redirect(Url.Value);
                Session["StructureName"] = TextBox1.Text.ToString();
                Session["Unit"] = TextBox2.Text.ToString();
                Session["zipcode"] = TextBox3.Text.ToString();
                Response.Redirect("~/InsertInfo.aspx", true);
                    
            }
            x = int.Parse(ds.Tables[0].Rows[0]["id"].ToString());
            {
                if (x != 0)
                {
                    Session["StructureName"] = TextBox1.Text.ToString();
                    Session["Unit"] = TextBox2.Text.ToString();
                    Session["zipcode"] = TextBox3.Text.ToString();
                    if (fromNewTemplate)
                    {
                        Response.Redirect("~/Available.aspx",true);                        
                    }
                    else
                    {                      
                        Response.Redirect("~/ShoppingCart.aspx",true);                       
                    }
                }
            }
        }
    }
}
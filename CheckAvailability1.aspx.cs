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

    protected void Page_Load(object sender, EventArgs e)
    {
        Label1.Text = Request.QueryString["cartid"];
        if (!IsPostBack)
        {            
            if (Session["packageid"] != null && Session["zipcode"] != null)
            {
                TextBox3.Text = Session["zipcode"].ToString();
            }
        }
    }
    protected void btnAddtoCart_Click(object sender, EventArgs e)
    {
        if (Session["packageid"] != null)
        {
            Session["packageid"] = Session["packageid"].ToString() + "," + Label1.Text.Trim();
        }
        else
        {
            Session["packageid"] = Label1.Text.ToString();
        }
        string txtPackageId = Session["packageid"].ToString();
        int Count = 1;
        if (txtPackageId.Contains(","))
        {
            string[] txtPackage = txtPackageId.Split(',');
            Count = txtPackage.Length;
        }
        cartItem.InnerHtml = "<h4>Total Package added: " + Count + "</h4>";
        dvAvailableArea.Visible = false;
        dvCartArea.Visible = true;
    }
    protected void Button2_Click(object sender, EventArgs e)
    {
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
                Response.Redirect("~/AllDeals.aspx");
            }
            x = int.Parse(ds.Tables[0].Rows[0]["id"].ToString());
            {
                if (x != 0)
                {
                    Session["StructureName"] = TextBox1.Text.ToString();
                    Session["Unit"] = TextBox2.Text.ToString();
                    Session["zipcode"] = TextBox3.Text.ToString();
                    dvAvailableArea.Visible = true;
                    Response.Redirect("~/ShoppingCart.aspx");
                }
            }
        }


        //  string sqlStr = "SELECT id,StructureName,Unit,Zip FROM AddressDetails WHERE StructureName = '" + TextBox1.Text.Trim() + "' OR Unit ='" + TextBox2.Text.Trim() + "' OR Zip ='" + TextBox3.Text.Trim() + "'";
        //     if (conn.State != ConnectionState.Open)
        //  {
        //      conn.Open();
        //  }

        //  SqlDataAdapter da = new SqlDataAdapter(sqlStr, conn);
        //  da.Fill(ds);

        //  if (ds.Tables[0].Rows.Count == 0)
        // {
        //      Response.Redirect("~/AllDeals.aspx");
        //  }
        //x = int.Parse(ds.Tables[0].Rows[0]["id"].ToString());
        //  {
        //  if (x != 0)
        //     {
        //       Session["StructureName"] = TextBox1.Text.ToString();
        //         Session["Unit"] = TextBox2.Text.ToString();
        //          Session["zipcode"] = TextBox3.Text.ToString();
        //           Response.Redirect("~/ShoppingCart1.aspx");
        //          dvAvailableArea.Visible = true;
        //      }
        //  }
    }
    protected void btnCheckOut_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/ShoppingCart1.aspx");
    }


}
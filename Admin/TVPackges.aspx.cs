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

public partial class Admin_TVPackges : System.Web.UI.Page
{
    //SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    protected void Page_Load(object sender, EventArgs e)
    {
     //   conn.Open();
        if (!IsPostBack)
        {
           LoadDataListDetails();
        }
    }

    public void LoadDataListDetails()
    {
        try
        {
            using(SqlConnection conn= new SqlConnection(ctr))
            {
                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter("SELECT * from TVPackages", conn);
                DataSet ds = new DataSet();
                da.Fill(ds, "TVPackages");

                GridView1.DataSource = ds;
                GridView1.DataBind();
            }
           
        }
        catch (Exception ex)
        {
            //lblException.Visible = true;
            //lblException.Text = "ERROR :" + ex.Message;

           
        }
    
    }

    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GridView1.PageIndex = e.NewPageIndex;
        LoadDataListDetails();
    }
    protected void btnAddAdmin_Click(object sender, EventArgs e)
    {
        try
        {
            int retval = 0;

            using (SqlConnection conn= new SqlConnection(ctr))
            {
                conn.Open();
                string sqlStr = "EXEC SP_InsertTVPackages '" + txtPackageName.Text.Trim() + "','" + txtPrice.Text.Trim() + "'";
                //SqlCommand cmd = new SqlCommand(sqlStr, conn);
                //cmd.CommandType = CommandType.StoredProcedure;
                //cmd.Parameters.AddWithValue("", txtPackageName.Text.Trim());
                //cmd.Parameters.AddWithValue("", txtPrice.Text.Trim());

                //SqlDataReader dr = cmd.ExecuteReader();
                //retval = int.Parse(dr.RecordsAffected.ToString());
                //if (retval != -1)
                //{

                //    Response.Write("<script> alert('Saved Successfully')</script>");
                //    txtPackageName.Text = "";
                //    txtPrice.Text = "";

                //}
                //else
                //{

                //    Response.Write("<script> alert('Package Already Exists')</script>");
                //}

            }



        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;


           
        }
        finally
        {
            //
        }
    }
    protected void btnEdit_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/Admin/EditTVPackages.aspx");
    }
    protected void btnDelete_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/Admin/EditTVPackages.aspx");
    }
}
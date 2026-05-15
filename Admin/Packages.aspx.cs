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
public partial class Admin_Packages : System.Web.UI.Page
{
    // SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    string sqlStr, sqlStr1 = "";
    int packageid;
    protected void Page_Load(object sender, EventArgs e)
    {
        //conn.Open();
        if (!IsPostBack)
        {
            LoadDataListDetails();
        }

    }

    public void LoadDataListDetails()
    {
        try
        {
            using (SqlConnection conn = new SqlConnection(ctr))
            {
                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter("SELECT * from PackageMaster a, PackageDetail b where a.ID = b.PackageId", conn);
                DataSet ds = new DataSet();
                da.Fill(ds, "PackageMaster");
                da.Fill(ds, "PackageDetail");
                GridView1.DataSource = ds;
                GridView1.DataBind();
            }

        }
        catch (Exception ex)
        {
            //lblException.Visible = true;
            //lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "Package.aspx", "LoadDataListDetails");
            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','Packages.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Page_Load'", conn);
            //cmd.ExecuteNonQuery();
        }
        finally
        {
            //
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
            {
                int retval = 0;
                string sqlStr = "EXEC SP_InsertPackageMaster '" + txtPackageName.Text.Trim() + "', '" + DropDownList3.Text.Trim() + "','" + txtPrice.Text.Trim() + "','" + txtChannels.Text.Trim() + "','" + txtChannelId.Text.Trim() + "'";
                //using(SqlConnection conn= new SqlConnection(ctr))
                //{
                //    conn.Open();
                //    SqlCommand cmd = new SqlCommand(sqlStr, conn);
                //    SqlDataReader dr = cmd.ExecuteReader();
                //    retval = int.Parse(dr.RecordsAffected.ToString());



                //    if (retval != -1)
                //    {
                //        packageid = 0;
                //        if (dr.Read())
                //        {
                //            packageid = int.Parse(dr[0].ToString());

                //        }
                //        dr.Close();

                //        sqlStr1 += "EXEC SP_InsertPackageMasterDetail '" + packageid + "','" + txtPackageFeature.Text.Trim() + "'";
                //        SqlCommand cmd1 = new SqlCommand(sqlStr1, conn);
                //        cmd1.ExecuteNonQuery();

                //        Response.Write("<script> alert('Saved Successfully')</script>");
                //        // Cancel();
                //        txtPackageName.Text = "";
                //        DropDownList3.SelectedValue = "";
                //        txtPrice.Text = "";
                //        txtChannels.Text = "";
                //        txtChannelId.Text = "";
                //        txtPackageFeature.Text = "";

                //    }

                //    else
                //    {
                //        Response.Write("<script> alert('Packageduct already exists')</script>");

                //    }

                //}


            }

        }


        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;

            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "Package.aspx", "btnAddAdmin_Click");

        }
       
    }
    protected void btnEdit_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/Admin/EditPackages.aspx");
    }
    protected void btnDelete_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/Admin/EditPackages.aspx");
    }
}
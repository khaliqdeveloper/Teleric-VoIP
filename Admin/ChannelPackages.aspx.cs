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

public partial class Admin_ChannelPackages : System.Web.UI.Page
{
    //SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);

    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    protected void Page_Load(object sender, EventArgs e)
    {

        //conn.Open();
        if (!IsPostBack)
        {
            loadPackageName();
            //  LoadDataListDetails();
        }
    }


    protected void loadPackageName()
    {
        try
        {
            using (SqlConnection conn = new SqlConnection(ctr))
            {
                SqlDataAdapter da = new SqlDataAdapter("Select distinct PackageName from TVPackages where PackageName is not null", conn);
                DataSet ds = new DataSet();
                conn.Open();
                da.Fill(ds);

                ddlPackage.DataTextField = "PackageName";
                ddlPackage.DataSource = ds;
                ddlPackage.DataBind();
                ddlPackage.Items.Insert(0, "--Select--");
            }

        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "ChannelPackages.aspx.cs", "loadPackageName");

            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','ChannelPackages.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "'", conn);
            //cmd.ExecuteNonQuery();
        }
        finally
        {
            //
        }
    }

    protected void ddlPackage_SelectedIndexChanged(object sender, EventArgs e)
    {

        try
        {

            //if (conn.State != ConnectionState.Open)
            //{
            //    conn.Open();
            //}

            using (SqlConnection conn = new SqlConnection(ctr))
            {
                SqlCommand cmd = new SqlCommand("select PackageId, PackageName from TVPackages where  PackageName = @PackageName", conn);
                cmd.Parameters.AddWithValue("@PackageName", ddlPackage.SelectedItem.Text.ToString());
                conn.Open();
                SqlDataReader dr;
                dr = cmd.ExecuteReader();
                while (dr.Read())
                {
                    txtPackageId.Text = (dr["PackageId"]).ToString();

                    if (ddlPackage.SelectedItem.Text == "Economy")
                    {

                        LoadDataListDetails();
                    }

                    else if (ddlPackage.SelectedItem.Text == "Popular")
                    {

                        LoadDataListDetails1();
                    }
                    else if (ddlPackage.SelectedItem.Text == "Premier")
                    {

                        LoadDataListDetails2();
                    }
                }
                dr.Close();
            }

        }
         catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "ChannelPackages.aspx.cs", "ddlPackage_SelectedIndexChanged");
            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','ChannelPackages.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','ddlPackage_SelectedIndexChanged'", conn);
            //cmd.ExecuteNonQuery();
        }
        //finally
        //{
        //    conn.Close(); //
        //}
    }



    public void LoadDataListDetails()
    {
        try
        {
            string pname = "Economy";
            using(SqlConnection conn= new SqlConnection(ctr))
            {
                //SqlDataAdapter da = new SqlDataAdapter("SELECT * from ChannelMaster ", conn);
                SqlDataAdapter da = new SqlDataAdapter("select distinct a.CID, a.ChannelName, a.ChannelImage, b.PackageId from ChannelMaster a, TVPackages b where NOT EXISTS (select c.ChannelId, c.PackageId from TVPackageChannel c where a.CID = c.ChannelId and b.PackageId = c.PackageId ) and b.PackageName ='" + pname.ToString() + "' and a.ChannelName is not null", conn);

                DataSet ds = new DataSet();
                conn.Open();
                da.Fill(ds, "ChannelMaster");
                da.Fill(ds, "TVPackages");
                da.Fill(ds, "TVPackageChannel");
                GridView1.DataSource = ds;
                GridView1.DataBind();
                SqlCommand cmd = new SqlCommand("select COUNT(*) from ChannelMaster a, TVPackages b where NOT EXISTS (select c.ChannelId, c.PackageId from TVPackageChannel c where a.CID = c.ChannelId and b.PackageId = c.PackageId ) and b.PackageName ='" + pname.ToString() + "' and a.ChannelName is not null ", conn);
                int intCount = int.Parse(cmd.ExecuteScalar().ToString());
                lblRecCount.Text = intCount.ToString();
            }
            

        }
        catch (Exception ex)
        {
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "ChannelPackages.aspx.cs", "LoadDataListDetails");
            //lblException.Visible = true;
            //lblException.Text = "ERROR :" + ex.Message;

            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','ChannelPackages.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Page_Load'", conn);
            //cmd.ExecuteNonQuery();
        }
        finally
        {
            //
        }
    }

    public void LoadDataListDetails1()
    {
        try
        {
            string pname = "Popular";
            using (SqlConnection conn= new SqlConnection(ctr))
            {
                //SqlDataAdapter da = new SqlDataAdapter("SELECT * from ChannelMaster ", conn);
                SqlDataAdapter da = new SqlDataAdapter("select distinct a.CID, a.ChannelName, a.ChannelImage, b.PackageId from ChannelMaster a, TVPackages b where NOT EXISTS (select c.ChannelId, c.PackageId from TVPackageChannel c where a.CID = c.ChannelId and b.PackageId = c.PackageId ) and b.PackageName ='" + pname.ToString() + "' and a.ChannelName is not null", conn);
                DataSet ds = new DataSet();
                conn.Open();
                da.Fill(ds, "ChannelMaster");
                da.Fill(ds, "TVPackages");
                da.Fill(ds, "TVPackageChannel");
                GridView1.DataSource = ds;
                GridView1.DataBind();
                SqlCommand cmd = new SqlCommand("select COUNT(*) from ChannelMaster a, TVPackages b where NOT EXISTS (select c.ChannelId, c.PackageId from TVPackageChannel c where a.CID = c.ChannelId and b.PackageId = c.PackageId ) and b.PackageName ='" + pname.ToString() + "' and a.ChannelName is not null ", conn);
                int intCount = int.Parse(cmd.ExecuteScalar().ToString());
                lblRecCount.Text = intCount.ToString();
            }            

        }
        catch (Exception ex)
        {
            //lblException.Visible = true;
            //lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "ChannelPackages.aspx.cs", "LoadDataListDetails1");
            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','ChannelPackages.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Page_Load'", conn);
            //cmd.ExecuteNonQuery();
        }
        finally
        {
            //
        }
    }

    public void LoadDataListDetails2()
    {
        try
        {
            string pname = "Premier";
            using(SqlConnection conn= new SqlConnection(ctr))
            {
                //SqlDataAdapter da = new SqlDataAdapter("SELECT * from ChannelMaster ", conn);
                SqlDataAdapter da = new SqlDataAdapter("select distinct a.CID, a.ChannelName, a.ChannelImage, b.PackageId from ChannelMaster a, TVPackages b where NOT EXISTS (select c.ChannelId, c.PackageId from TVPackageChannel c where a.CID = c.ChannelId and b.PackageId = c.PackageId ) and b.PackageName ='" + pname.ToString() + "' and a.ChannelName is not null", conn);
                DataSet ds = new DataSet();
                conn.Open();
                da.Fill(ds, "ChannelMaster");
                da.Fill(ds, "TVPackages");
                da.Fill(ds, "TVPackageChannel");
                GridView1.DataSource = ds;
                GridView1.DataBind();
                SqlCommand cmd = new SqlCommand("select COUNT(*) from ChannelMaster a, TVPackages b where NOT EXISTS (select c.ChannelId, c.PackageId from TVPackageChannel c where a.CID = c.ChannelId and b.PackageId = c.PackageId ) and b.PackageName ='" + pname.ToString() + "' and a.ChannelName is not null ", conn);
                int intCount = int.Parse(cmd.ExecuteScalar().ToString());
                lblRecCount.Text = intCount.ToString();
            }
          

        }
        catch (Exception ex)
        {
            //lblException.Visible = true;
            //lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "ChannelPackages.aspx.cs", "LoadDataListDetails1");
            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','ChannelPackages.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Page_Load'", conn);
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
            if (txtPackageId.Text == "NULL")
            {
                Response.Write("<script> alert('Please Select PackageName')</script>");
            }
            else
            {
                foreach (GridViewRow gvrow in GridView1.Rows)
                {

                    CheckBox chkSelect = (CheckBox)gvrow.FindControl("chkSelect");

                    if (chkSelect.Checked)
                    {
                        string cid = (gvrow.FindControl("lblcid") as Label).Text;
                        using(SqlConnection conn= new SqlConnection(ctr))
                        {
                            SqlCommand cmd1 = new SqlCommand("insert into TVPackageChannel (PackageId, ChannelId ) values (@PackageId,@ChannelId)", conn);
                            cmd1.Parameters.AddWithValue("@PackageId", txtPackageId.Text);
                            cmd1.Parameters.AddWithValue("@ChannelId", cid);

                            conn.Open();
                            cmd1.ExecuteNonQuery();

                        }

                    }

                }
            }
            Response.Write("<script> alert('Saved Successfully')</script>");
            Response.Redirect("~/Admin/ChannelPackages.aspx");
        }

        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "ChannelPackages.aspx.cs", "btnAddAdmin_Click");
            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','ChannelPackages.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Checkout_Click'", conn);
            //cmd.ExecuteNonQuery();
        }
        finally
        {

        }
    }
    protected void btnCancel_Click(object sender, EventArgs e)
    {

    }
}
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


public partial class Admin_ViewChannels : System.Web.UI.Page
{
    //   SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    protected void Page_Load(object sender, EventArgs e)
    {
        //  conn.Open();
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
                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter("Select distinct PackageName from TVPackages where PackageName is not null", conn);
                DataSet ds = new DataSet();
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

            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "ViewChannels", "loadPackageName");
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
            using (SqlConnection conn = new SqlConnection(ctr))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("select PackageId, PackageName from TVPackages where  PackageName =@PackageName", conn);
                cmd.Parameters.AddWithValue("@PackageName", ddlPackage.SelectedItem.Text.ToString());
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
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "ViewChannels", "ddlPackage_SelectedIndexChanged");
            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','ChannelPackages.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','ddlPackage_SelectedIndexChanged'", conn);
            //cmd.ExecuteNonQuery();
        }
        
    }



    public void LoadDataListDetails()
    {
        try
        {
            string pname = "Economy";
            using(SqlConnection conn= new SqlConnection(ctr))
            {
                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter("select distinct a.CID, a.ChannelName, a.ChannelImage, b.PackageId, c.Id, c.Featuring, c.BonusChannel from ChannelMaster a, TVPackages b, TVPackageChannel c  where a.CID = c.ChannelId and b.PackageId = c.PackageId and b.PackageName  ='" + pname.ToString() + "' and a.ChannelName is not null ", conn);
                // SqlDataAdapter da = new SqlDataAdapter("select distinct a.CID, a.ChannelName, a.ChannelImage, b.PackageId, c.Id, c.Featuring, c.BonusChannel from ChannelMaster a, TVPackages b, TVPackageChannel c where  EXISTS (select c.ChannelId, c.PackageId from TVPackageChannel c where a.CID = c.ChannelId and b.PackageId = c.PackageId ) and b.PackageName ='" + pname.ToString() + "' and a.ChannelName is not null", conn);
                DataSet ds = new DataSet();
                da.Fill(ds, "ChannelMaster");
                da.Fill(ds, "TVPackages");
                da.Fill(ds, "TVPackageChannel");
                GridView1.DataSource = ds;
                GridView1.DataBind();
                SqlCommand cmd = new SqlCommand("select COUNT(*) from ChannelMaster a, TVPackages b, TVPackageChannel c where a.CID = c.ChannelId and b.PackageId = c.PackageId and b.PackageName  ='" + pname.ToString() + "' and a.ChannelName is not null  ", conn);
                int intCount = int.Parse(cmd.ExecuteScalar().ToString());
                lblRecCount.Text = intCount.ToString();
            }
            

        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "ViewChannels", "LoadDataListDetails");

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
            using (SqlConnection conn = new SqlConnection(ctr))
            {
                conn.Open();
                //SqlDataAdapter da = new SqlDataAdapter("SELECT * from ChannelMaster ", conn);
                SqlDataAdapter da = new SqlDataAdapter("select distinct a.CID, a.ChannelName, a.ChannelImage, b.PackageId, c.Id, c.Featuring, c.BonusChannel from ChannelMaster a, TVPackages b, TVPackageChannel c  where a.CID = c.ChannelId and b.PackageId = c.PackageId and b.PackageName  ='" + pname.ToString() + "' and a.ChannelName is not null ", conn);
                DataSet ds = new DataSet();
                da.Fill(ds, "ChannelMaster");
                da.Fill(ds, "TVPackages");
                da.Fill(ds, "TVPackageChannel");
                GridView1.DataSource = ds;
                GridView1.DataBind();
                SqlCommand cmd = new SqlCommand("select COUNT(*) from ChannelMaster a, TVPackages b, TVPackageChannel c where a.CID = c.ChannelId and b.PackageId = c.PackageId and b.PackageName  ='" + pname.ToString() + "' and a.ChannelName is not null  ", conn);
                int intCount = int.Parse(cmd.ExecuteScalar().ToString());
                lblRecCount.Text = intCount.ToString();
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

    public void LoadDataListDetails2()
    {
        try
        {
            string pname = "Premier";
            using (SqlConnection conn = new SqlConnection(ctr))
            {
                conn.Open();
                //SqlDataAdapter da = new SqlDataAdapter("SELECT * from ChannelMaster ", conn);
                SqlDataAdapter da = new SqlDataAdapter("select distinct a.CID, a.ChannelName, a.ChannelImage, b.PackageId, c.Id, c.Featuring, c.BonusChannel from ChannelMaster a, TVPackages b, TVPackageChannel c  where a.CID = c.ChannelId and b.PackageId = c.PackageId and b.PackageName  ='" + pname.ToString() + "' and a.ChannelName is not null ", conn);
                DataSet ds = new DataSet();
                da.Fill(ds, "ChannelMaster");
                da.Fill(ds, "TVPackages");
                da.Fill(ds, "TVPackageChannel");
                GridView1.DataSource = ds;
                GridView1.DataBind();
                SqlCommand cmd = new SqlCommand("select COUNT(*) from ChannelMaster a, TVPackages b, TVPackageChannel c where a.CID = c.ChannelId and b.PackageId = c.PackageId and b.PackageName  ='" + pname.ToString() + "' and a.ChannelName is not null  ", conn);
                int intCount = int.Parse(cmd.ExecuteScalar().ToString());
                lblRecCount.Text = intCount.ToString();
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

    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GridView1.PageIndex = e.NewPageIndex;
        LoadDataListDetails();
    }


    protected void chkSelect_CheckedChanged(object sender, EventArgs e)
    {
        foreach (GridViewRow Grow in GridView1.Rows)
        {
            CheckBox chselect = (CheckBox)Grow.FindControl("chkSelect");
            Label lbcid = (Label)Grow.FindControl("lblcid");
            Label lbid = (Label)Grow.FindControl("lblId");
            Image imagechnl = (Image)Grow.FindControl("image1");
            CheckBox chkfeature = (CheckBox)Grow.FindControl("CheckBox5");
            CheckBox chkbonus = (CheckBox)Grow.FindControl("CheckBox6");


            if (chselect.Checked)
            {
                chkfeature.Enabled = true;
                chkbonus.Enabled = true;

            }

        }
    }


    protected void btnAddAdmin_Click(object sender, EventArgs e)
    {
        

        foreach (GridViewRow Grow in GridView1.Rows)
        {
            CheckBox chselect = (CheckBox)Grow.FindControl("chkSelect");
            Label lbcid = (Label)Grow.FindControl("lblcid");
            Label lbid = (Label)Grow.FindControl("lblid");
            Image imagechnl = (Image)Grow.FindControl("image1");
            CheckBox chkfeature = (CheckBox)Grow.FindControl("CheckBox5");
            CheckBox chkbonus = (CheckBox)Grow.FindControl("CheckBox6");



            if (chselect.Checked)
            {
                chkfeature.Enabled = true;
                chkbonus.Enabled = true;
                using (SqlConnection conn = new SqlConnection(ctr))
                {
                    conn.Open();
                    SqlCommand cmd1 = new SqlCommand("Update TVPackageChannel  Set Featuring='" + chkfeature.Checked + "',BonusChannel='" + chkbonus.Checked + "'  where Id='" + lbid.Text + "'", conn);
                    cmd1.ExecuteNonQuery();
                }
            }
        }

        LoadDataListDetails();
        LoadDataListDetails1();
        LoadDataListDetails2();
    }
    protected void btnCancel_Click(object sender, EventArgs e)
    {

    }
}
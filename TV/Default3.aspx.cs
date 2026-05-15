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

public partial class TV_Default3 : System.Web.UI.Page
{
    SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    protected void Page_Load(object sender, EventArgs e)
    {
        conn.Open();
        LoadDataListDetails();
        PopularDataListDetails();
        PremierDataListDetails();
        LoadDataListDetails1();
        SportsDataListDetails();
        EntertainmentDataListDetails();
        KidsfamilyDataListDetails();
        NewsDataListDetails();
        LocalDataListDetails();
        PremiumsDataListDetails();
        MoviesDataListDetails();
        MusicDataListDetails();
    }

    public void LoadDataListDetails()

    {
        try
        {
            string pname = "Select";
            //conn.Open();
            SqlDataAdapter da = new SqlDataAdapter("select distinct a.CID, a.ChannelName, a.ChannelImage, b.PackageId,  b.PackageAmount from [Telericnew].[TelAdmin].[ChannelMaster] a, TVPackages b where EXISTS (select c.ChannelId, c.PackageId from TVPackageChannel c where a.CID = c.ChannelId and b.PackageId = c.PackageId ) and b.PackageName ='" + pname.ToString() + "' and a.ChannelName is not null", conn);
            DataSet ds = new DataSet();
            da.Fill(ds, "ChannelMaster");
            DataList1.DataSource = ds;
            DataList1.DataBind();
           
        }
        catch (Exception ex)
        {
          //  lblException.Visible = true;
          //  lblException.Text = "ERROR :" + ex.Message;

            SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','Default3.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Page_Load'", conn);
            cmd.ExecuteNonQuery();
        }
        finally
        {
            //
        }
    }

    public void PopularDataListDetails()
    {
        try
        {
            string pname = "Popular";
            //conn.Open();
            SqlDataAdapter da = new SqlDataAdapter("select distinct a.CID, a.ChannelName, a.ChannelImage, b.PackageId, b.PackageAmount from [Telericnew].[TelAdmin].[ChannelMaster] a, TVPackages b where EXISTS (select c.ChannelId, c.PackageId from TVPackageChannel c where a.CID = c.ChannelId and b.PackageId = c.PackageId ) and b.PackageName ='" + pname.ToString() + "' and a.ChannelName is not null", conn);
            DataSet ds = new DataSet();
            da.Fill(ds, "ChannelMaster");
            DataList10.DataSource = ds;
            DataList10.DataBind();
        }
        catch (Exception ex)
        {
            //  lblException.Visible = true;
            //  lblException.Text = "ERROR :" + ex.Message;

            SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','Default3.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Page_Load'", conn);
            cmd.ExecuteNonQuery();
        }
        finally
        {
            //
        }
    }

    public void PremierDataListDetails()
    {
        try
        {
            string pname = "Premier";
            //conn.Open();
            SqlDataAdapter da = new SqlDataAdapter("select distinct a.CID, a.ChannelName, a.ChannelImage, b.PackageId, b.PackageAmount from ChannelMaster a, TVPackages b where EXISTS (select c.ChannelId, c.PackageId from TVPackageChannel c where a.CID = c.ChannelId and b.PackageId = c.PackageId ) and b.PackageName ='" + pname.ToString() + "' and a.ChannelName is not null", conn);
            DataSet ds = new DataSet();
            da.Fill(ds, "ChannelMaster");
            DataList11.DataSource = ds;
            DataList11.DataBind();
        }
        catch (Exception ex)
        {
            //  lblException.Visible = true;
            //  lblException.Text = "ERROR :" + ex.Message;

            SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','Default3.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Page_Load'", conn);
            cmd.ExecuteNonQuery();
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

            //conn.Open();
            SqlDataAdapter da = new SqlDataAdapter("SELECT a.Channel_Id, a.ChannelName, a.ChannelCategory, a.HD, a.imageName,b.Channel_Id, b.ChannelName, b.BasicPlus, b.Economy, b.Starter, b.Preffered, b.PrefferedPlus, b.Premier FROM TVChannels a, TVChannel_Packages b where a.Channel_Id = b.Channel_Id ", conn);
            DataSet ds = new DataSet();
            da.Fill(ds, "TVChannels");
            da.Fill(ds, "TVChannel_Packages");
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;

            SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','Channels.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Page_Load'", conn);
            cmd.ExecuteNonQuery();
        }
        finally
        {
            //
        }
    }

    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GridView1.PageIndex = e.NewPageIndex;
        LoadDataListDetails1();
    }

    protected void drpOption_SelectedIndexChanged(object sender, EventArgs e)
    {

        if (drpOption.SelectedItem.Text == "A - Z")
        {

            SqlDataAdapter da = new SqlDataAdapter("SELECT a.Channel_Id, a.ChannelName, a.ChannelCategory, a.HD, a.imageName,b.Channel_Id, b.ChannelName, b.BasicPlus, b.Economy, b.Starter, b.Preffered, b.PrefferedPlus, b.Premier FROM TVChannels a, TVChannel_Packages b where a.Channel_Id = b.Channel_Id  ORDER BY  a.ChannelName ASC", conn);
            DataSet ds = new DataSet();
            da.Fill(ds, "TVChannels");
            da.Fill(ds, "TVChannel_Packages");
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        if (drpOption.SelectedItem.Text == "Category")
        {

            SqlDataAdapter da = new SqlDataAdapter("SELECT a.Channel_Id, a.ChannelName, a.ChannelCategory, a.HD, a.imageName,b.Channel_Id, b.ChannelName, b.BasicPlus, b.Economy, b.Starter, b.Preffered, b.PrefferedPlus, b.Premier FROM TVChannels a, TVChannel_Packages b where a.Channel_Id = b.Channel_Id  ORDER BY  a.ChannelCategory ", conn);
            DataSet ds = new DataSet();
            da.Fill(ds, "TVChannels");
            da.Fill(ds, "TVChannel_Packages");
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

    }

    public void SportsDataListDetails()
    {
        try
        {
            //conn.Open();
            string P1 = "SPORTS";
            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM ChannelMaster where ChannelType ='" + P1.ToString() + "'", conn);
            DataSet ds = new DataSet();
            da.Fill(ds, "ChannelMaster");
            DataList2.DataSource = ds;
            DataList2.DataBind();
        }
        catch (Exception ex)
        {
            //  lblException.Visible = true;
            //  lblException.Text = "ERROR :" + ex.Message;

            SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','Default3.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Page_Load'", conn);
            cmd.ExecuteNonQuery();
        }
        finally
        {
            //
        }
    }

    public void EntertainmentDataListDetails()
    {
        try
        {
            //conn.Open();
            string P1 = "ENTERTAINMENT";
            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM ChannelMaster where ChannelType ='" + P1.ToString() + "'", conn);
            DataSet ds = new DataSet();
            da.Fill(ds, "ChannelMaster");
            DataList3.DataSource = ds;
            DataList3.DataBind();
        }
        catch (Exception ex)
        {
            //  lblException.Visible = true;
            //  lblException.Text = "ERROR :" + ex.Message;

            SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','Default3.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Page_Load'", conn);
            cmd.ExecuteNonQuery();
        }
        finally
        {
            //
        }
    }

    public void KidsfamilyDataListDetails()
    {
        try
        {
            //conn.Open();
            string P1 = "KIDS & FAMILY";
            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM ChannelMaster where ChannelType ='" + P1.ToString() + "'", conn);
            DataSet ds = new DataSet();
            da.Fill(ds, "ChannelMaster");
            DataList4.DataSource = ds;
            DataList4.DataBind();
        }
        catch (Exception ex)
        {
            //  lblException.Visible = true;
            //  lblException.Text = "ERROR :" + ex.Message;

            SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','Default3.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Page_Load'", conn);
            cmd.ExecuteNonQuery();
        }
        finally
        {
            //
        }
    }

    public void NewsDataListDetails()
    {
        try
        {
            //conn.Open();
            string P1 = "NEWS";
            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM ChannelMaster where ChannelType ='" + P1.ToString() + "'", conn);
            DataSet ds = new DataSet();
            da.Fill(ds, "ChannelMaster");
            DataList5.DataSource = ds;
            DataList5.DataBind();
        }
        catch (Exception ex)
        {
            //  lblException.Visible = true;
            //  lblException.Text = "ERROR :" + ex.Message;

            SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','Default3.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Page_Load'", conn);
            cmd.ExecuteNonQuery();
        }
        finally
        {
            //
        }
    }
    public void LocalDataListDetails()
    {
        try
        {
            //conn.Open();
            string P1 = "LOCAL";
            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM ChannelMaster where ChannelType ='" + P1.ToString() + "'", conn);
            DataSet ds = new DataSet();
            da.Fill(ds, "ChannelMaster");
            DataList6.DataSource = ds;
            DataList6.DataBind();
        }
        catch (Exception ex)
        {
            //  lblException.Visible = true;
            //  lblException.Text = "ERROR :" + ex.Message;

            SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','Default3.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Page_Load'", conn);
            cmd.ExecuteNonQuery();
        }
        finally
        {
            //
        }
    }
    public void PremiumsDataListDetails()
    {
        try
        {
            //conn.Open();
            string P1 = "PREMIUMS";
            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM ChannelMaster where ChannelType ='" + P1.ToString() + "'", conn);
            DataSet ds = new DataSet();
            da.Fill(ds, "ChannelMaster");
            DataList7.DataSource = ds;
            DataList7.DataBind();
        }
        catch (Exception ex)
        {
            //  lblException.Visible = true;
            //  lblException.Text = "ERROR :" + ex.Message;

            SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','Default3.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Page_Load'", conn);
            cmd.ExecuteNonQuery();
        }
        finally
        {
            //
        }
    }

    public void MoviesDataListDetails()
    {
        try
        {
            //conn.Open();
            string P1 = "MOVIES";
            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM ChannelMaster where ChannelType ='" + P1.ToString() + "'", conn);
            DataSet ds = new DataSet();
            da.Fill(ds, "ChannelMaster");
            DataList8.DataSource = ds;
            DataList8.DataBind();
        }
        catch (Exception ex)
        {
            //  lblException.Visible = true;
            //  lblException.Text = "ERROR :" + ex.Message;

            SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','Default3.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Page_Load'", conn);
            cmd.ExecuteNonQuery();
        }
        finally
        {
            //
        }
    }
    public void MusicDataListDetails()
    {
        try
        {
            //conn.Open();
            string P1 = "MUSIC";
            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM ChannelMaster where ChannelType ='" + P1.ToString() + "'", conn);
            DataSet ds = new DataSet();
            da.Fill(ds, "ChannelMaster");
            DataList9.DataSource = ds;
            DataList9.DataBind();
        }
        catch (Exception ex)
        {
            //  lblException.Visible = true;
            //  lblException.Text = "ERROR :" + ex.Message;

            SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','Default3.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Page_Load'", conn);
            cmd.ExecuteNonQuery();
        }
        finally
        {
            //
        }
    }
}
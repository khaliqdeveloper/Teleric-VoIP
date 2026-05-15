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
public partial class TV_ThemePack : System.Web.UI.Page
{
    SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    protected void Page_Load(object sender, EventArgs e)
    {
        using (conn)
        {
            conn.Open();
            // LoadDataListDetails();
            SportsDataListDetails();
            EntertainmentDataListDetails();
            KidsfamilyDataListDetails();
            NewsDataListDetails();
            LocalDataListDetails();
            PremiumsDataListDetails();
            MoviesDataListDetails();
            MusicDataListDetails();
            conn.Close();
        }

    }
    public void LoadDataListDetails()

    {
        try
        {
            //string pname = "Economy";
            //          //conn.Open();
            //          SqlCommand cmd = new SqlCommand("Select distinct a.CID, a.ChannelName, a.ChannelImage, b.PackageId,b.PackageName, c.PackageId, c.ChannelId, c.Featuring from  ChannelMaster a, TVPackages b, TVPackageChannel c where a.CID = c.ChannelId and b.PackageId = c.PackageId and b.PackageName ='" + pname.ToString() + "'", conn);
            //          SqlDataReader dr;
            //          dr = cmd.ExecuteReader();
            //          if (dr.HasRows)
            //          {
            //              dr.Read();
            //              SqlDataAdapter da = new SqlDataAdapter("Select distinct a.CID, a.ChannelName, a.ChannelImage, b.PackageId,b.PackageName, c.PackageId, c.ChannelId, c.Featuring from  ChannelMaster a, TVPackages b, TVPackageChannel c where a.CID = c.ChannelId and b.PackageId = c.PackageId  and b.PackageName ='" + pname.ToString() + "'", conn);
            //              DataSet ds = new DataSet();
            //              da.Fill(ds, "ChannelMaster");
            //              DataList19.DataSource = ds;
            //              DataList19.DataBind();

            //              bool showModal = true;
            //              if (showModal)
            //                  ScriptManager.RegisterStartupScript(this, this.GetType(), "EconomySearchModal1", "$('#EconomySearchModal1').modal('show');", true);
            //  }
        }
        catch (Exception ex)
        {
            //  lblException.Visible = true;
            //  lblException.Text = "ERROR :" + ex.Message;

            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
        }
        finally
        {
            //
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

            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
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
            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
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

            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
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

            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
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

            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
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
            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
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

            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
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
            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
        }
        finally
        {
            //
        }
    }
}
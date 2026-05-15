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

public partial class TV_ViewChannelsList : System.Web.UI.Page
{
    SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    protected void Page_Load(object sender, EventArgs e)
    {
        using (conn)
        {
            conn.Open();
            SportsDataListDetails();
            EntertainmentDataListDetails();
            KidsfamilyDataListDetails();
            NewsDataListDetails();
            LocalDataListDetails();
            PremiumsDataListDetails();
            MoviesDataListDetails();
            MusicDataListDetails();
        }
    }
    public void SportsDataListDetails()
    {
        try
        {
            //conn.Open();
            string P1 = "SPORTS";
            string package = "Economy";
            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM ChannelMaster a, TVPackages b where b.PackageName='" + package.ToString() + "' and a.ChannelType ='" + P1.ToString() + "'", conn);
            DataSet ds = new DataSet();
            da.Fill(ds, "ChannelMaster");
           // DataList2.DataSource = ds;
           // DataList2.DataBind();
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
            string package = "Economy";
            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM ChannelMaster a, TVPackages b where b.PackageName='" + package.ToString() + "' and a.ChannelType ='" + P1.ToString() + "'", conn);
            DataSet ds = new DataSet();
            da.Fill(ds, "ChannelMaster");
         //   DataList3.DataSource = ds;
          //  DataList3.DataBind();
        }
        catch (Exception ex)
        {
            //  lblException.Visible = true;
            //  lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "EditVoIPMaster.aspx", "ddlPackage_SelectedIndexChanged");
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
            string package = "Economy";
            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM ChannelMaster a, TVPackages b where b.PackageName='" + package.ToString() + "' and a.ChannelType ='" + P1.ToString() + "'", conn);
            DataSet ds = new DataSet();
            da.Fill(ds, "ChannelMaster");
          //  DataList4.DataSource = ds;
          //  DataList4.DataBind();
        }
        catch (Exception ex)
        {
            //  lblException.Visible = true;
            //  lblException.Text = "ERROR :" + ex.Message;

            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "EditVoIPMaster.aspx", "ddlPackage_SelectedIndexChanged");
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
            string package = "Economy";
            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM ChannelMaster a, TVPackages b where b.PackageName='" + package.ToString() + "' and a.ChannelType ='" + P1.ToString() + "'", conn);
            DataSet ds = new DataSet();
            da.Fill(ds, "ChannelMaster");
    //        DataList5.DataSource = ds;
            //DataList5.DataBind();
        }
        catch (Exception ex)
        {
            //  lblException.Visible = true;
            //  lblException.Text = "ERROR :" + ex.Message;

            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "EditVoIPMaster.aspx", "ddlPackage_SelectedIndexChanged");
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
            string package = "Economy";
            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM ChannelMaster a, TVPackages b where b.PackageName='" + package.ToString() + "' and a.ChannelType ='" + P1.ToString() + "'", conn);
            DataSet ds = new DataSet();
            da.Fill(ds, "ChannelMaster");
        //    DataList6.DataSource = ds;
           // DataList6.DataBind();
        }
        catch (Exception ex)
        {
            //  lblException.Visible = true;
            //  lblException.Text = "ERROR :" + ex.Message;

            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "EditVoIPMaster.aspx", "ddlPackage_SelectedIndexChanged");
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
            string package = "Economy";
            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM ChannelMaster a, TVPackages b where b.PackageName='" + package.ToString() + "' and a.ChannelType ='" + P1.ToString() + "'", conn);
            DataSet ds = new DataSet();
            da.Fill(ds, "ChannelMaster");
         //   DataList7.DataSource = ds;
            //DataList7.DataBind();
        }
        catch (Exception ex)
        {
            //  lblException.Visible = true;
            //  lblException.Text = "ERROR :" + ex.Message;

            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "EditVoIPMaster.aspx", "ddlPackage_SelectedIndexChanged");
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
            string package = "Economy";
            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM ChannelMaster a, TVPackages b where b.PackageName='" + package.ToString() + "' and a.ChannelType ='" + P1.ToString() + "'", conn);
            DataSet ds = new DataSet();
            da.Fill(ds, "ChannelMaster");
         //   DataList8.DataSource = ds;
           /// DataList8.DataBind();
        }
        catch (Exception ex)
        {
            //  lblException.Visible = true;
            //  lblException.Text = "ERROR :" + ex.Message;

            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "EditVoIPMaster.aspx", "ddlPackage_SelectedIndexChanged");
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
            string package = "Economy";
            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM ChannelMaster a, TVPackages b where b.PackageName='" + package.ToString() + "' and a.ChannelType ='" + P1.ToString() + "'", conn);
            DataSet ds = new DataSet();
            da.Fill(ds, "ChannelMaster");
        //    DataList9.DataSource = ds;
          //  DataList9.DataBind();
        }
        catch (Exception ex)
        {
            //  lblException.Visible = true;
            //  lblException.Text = "ERROR :" + ex.Message;

            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "EditVoIPMaster.aspx", "ddlPackage_SelectedIndexChanged");
        }
        finally
        {
            //
        }
    }
}
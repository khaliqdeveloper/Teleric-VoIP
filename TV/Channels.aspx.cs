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


public partial class Channels : System.Web.UI.Page
{

    public int intLoginStatus = 10;

    protected void Page_Load(object sender, EventArgs e)
    {
        {
            //  conn.Open();
            LoadDataListDetails();

        }
    }


    public void LoadDataListDetails()
    {
        try
        {
            using (SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
            {
                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter("SELECT a.Channel_Id, a.ChannelName, a.ChannelCategory, a.HD, a.imageName,b.Channel_Id, b.ChannelName, b.BasicPlus, b.Economy, b.Starter, b.Preffered, b.PrefferedPlus, b.Premier FROM TVChannels a, TVChannel_Packages b where a.Channel_Id = b.Channel_Id ", conn);
                DataSet ds = new DataSet();
                da.Fill(ds, "TVChannels");
                da.Fill(ds, "TVChannel_Packages");
                GridView1.DataSource = ds;
                GridView1.DataBind();
            }

        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;

            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "Channels.aspx", "LoadDataListDetails");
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

    protected void drpOption_SelectedIndexChanged(object sender, EventArgs e)
    {
        using (SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
        {
            conn.Open();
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


    }

}
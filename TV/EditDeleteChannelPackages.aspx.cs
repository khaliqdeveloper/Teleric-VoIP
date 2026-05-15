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


public partial class EditDeleteChannelPackages : System.Web.UI.Page
{
    
    public int intLoginStatus = 10;

    protected void Page_Load(object sender, EventArgs e)
    {
        {
            //conn.Open();
            LoadDataListDetails();

        }
    }


    public void LoadDataListDetails()
    {
        try
        {
            using(SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
            {
                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter("SELECT Channel_Id, ChannelName, ChannelCategory,HD, imageName FROM TVChannels   ", conn);
                DataSet ds = new DataSet();
                da.Fill(ds, "TVChannels");
                da.Fill(ds, "TVChannel_Packages");
               // GridView1.DataSource = ds;
               // GridView1.DataBind();
            }
           
        }
        catch (Exception ex)
        {
           // lblException.Visible = true;
           // lblException.Text = "ERROR :" + ex.Message;

            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
        }
        finally
        {
            //
        }
    }

    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
      //  GridView1.PageIndex = e.NewPageIndex;
        LoadDataListDetails();
    }
}
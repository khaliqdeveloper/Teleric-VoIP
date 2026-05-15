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

public partial class TV_BonusChannels : System.Web.UI.Page
{
    //SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    protected void Page_Load(object sender, EventArgs e)
    {
       // conn.Open();
        DataListDetails();

    }
    public void DataListDetails()
    {
        using (SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
        {
            conn.Open();
            try
            {
                //conn.Open();

                string package = "Popular";
                SqlDataAdapter da = new SqlDataAdapter("Select distinct a.CID, a.ChannelName, a.ChannelImage, b.PackageId,b.PackageName, c.PackageId, c.ChannelId, c.Featuring from  ChannelMaster a, TVPackages b, TVPackageChannel c where a.CID = c.ChannelId and b.PackageId = c.PackageId and c.BonusChannel = 1 and b.PackageName ='" + package.ToString() + "' and a.ChannelName is not null", conn);
                DataSet ds = new DataSet();
                da.Fill(ds, "ChannelMaster");
                DataList2.DataSource = ds;
                DataList2.DataBind();
            }
            catch (Exception ex)
            {
                //  lblException.Visible = true;
                //  lblException.Text = "ERROR :" + ex.Message;

                ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "BonusChannels.aspx", "DataListDetails");
            }
            finally
            {
                //
            }
        }
    }
}
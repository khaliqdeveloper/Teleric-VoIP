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

public partial class TV_ViewDetails : System.Web.UI.Page
{
  //  SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    // DataSet ds;
    protected void Page_Load(object sender, EventArgs e)
    {
        string rr1 = Request.QueryString["Channel_Id"];
        Label1.Text = rr1.ToString();
        ShowChannelDetails();
    }



    void ShowChannelDetails()
    {
        using (SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
        {
            conn.Open();
            try
            {
               

                SqlDataAdapter da = new SqlDataAdapter("Select * from ChannelMaster    where  CID= @CID", conn);
                da.SelectCommand.Parameters.AddWithValue("@CID", Label1.Text);
                DataSet ds = new DataSet();
                da.Fill(ds, "ChannelMaster");
                DataList1.DataSource = ds;
                DataList1.DataBind();

                //
            }
            catch (Exception ex)
            {
                //  lblException.Visible = true;
                // lblException.Text = "ERROR :" + ex.Message;

                ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "ViewDetails.aspx", "LoadDataListDetails");
            }
            finally
            {
                conn.Close();
            }
        }
    }
}
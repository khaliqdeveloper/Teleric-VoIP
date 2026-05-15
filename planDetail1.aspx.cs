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


public partial class planDetail1 : System.Web.UI.Page
{
    //SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    // DataSet ds;
    protected void Page_Load(object sender, EventArgs e)
    {
        string rr1 = Request.QueryString["Package_Id"];
        Label1.Text = rr1.ToString();
        ShowPackages();
    }



    void ShowPackages()
    {
        try
        {
            //if (conn.State != ConnectionState.Open)
            //{
            //    conn.Open();
            //}
            using(SqlConnection conn= new SqlConnection(ctr))
            {
                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter("Select * from PackageDetails a, Packages b  where  a.PackageId=b.PackageId  and b.PackageId= @PackageId", conn);
                da.SelectCommand.Parameters.AddWithValue("@PackageId", Label1.Text.Trim());
                DataSet ds = new DataSet();
                da.Fill(ds, "PackageDetails");
                DataList1.DataSource = ds;
                DataList1.DataBind();
            }
            //SqlDataAdapter da = new SqlDataAdapter("Select a.tId,a.treeName,a.treeType,a.maturityAge,a.price,a.imageName,a.imagePath,a.PartnerID,a.PlantingDate,b.FranchiseId,b.FirstName from treeTable a, FranchiseApplication b where a.PartnerID = b.FranchiseId and tId= " + Label1.Text, conn);
            

            //
        }
        catch (Exception ex)
        {
            //  lblException.Visible = true;
            // lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "planDetail1.aspx.cs", "ShowPackages");
            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','planDetail1.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','ShowPackages()'", conn);
            //cmd.ExecuteNonQuery();
        }
        finally
        {
            //
        }

    }
}
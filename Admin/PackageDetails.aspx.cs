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


public partial class Admin_PackageDetails : System.Web.UI.Page
{
    

    protected void Page_Load(object sender, EventArgs e)
    {
       // conn.Open();
        if (!IsPostBack)
        {
            loadPackageName();
        }
    }


    protected void loadPackageName()
    {
       using(SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
        {
            conn.Open();
            try
            {
                SqlDataAdapter da = new SqlDataAdapter("Select distinct PackageName from PackageMaster where PackageName is not null", conn);
                DataSet ds = new DataSet();
                da.Fill(ds);

                ddlPackage.DataTextField = "PackageName";
                ddlPackage.DataSource = ds;
                ddlPackage.DataBind();
                ddlPackage.Items.Insert(0, "--Select--");

            }
            catch (Exception ex)
            {
                lblException.Visible = true;
                lblException.Text = "ERROR :" + ex.Message;


                SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','PackageDetails.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "'", conn);
                cmd.ExecuteNonQuery();
            }
            finally
            {
                //
            }
        }
      
    }

    protected void ddlPackage_SelectedIndexChanged(object sender, EventArgs e)
    {
        using (SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
        {
            conn.Open();
            try
            {

                if (conn.State != ConnectionState.Open)
                {
                    conn.Open();
                }


                SqlCommand cmd = new SqlCommand("select ID from PackageMaster where  PackageName =@PackageName", conn);
                cmd.Parameters.AddWithValue("@PackageName", ddlPackage.SelectedItem.Text.ToString());
                SqlDataReader dr;
                dr = cmd.ExecuteReader();
                while (dr.Read())
                {
                    txtPackageId.Text = (dr["ID"]).ToString();


                }
                dr.Close();
            }
            catch (Exception ex)
            {
                lblException.Visible = true;
                lblException.Text = "ERROR :" + ex.Message;

                ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "PackageDetails.aspx", "ddlPackage_SelectedIndexChanged");
                //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','PackageDetails.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','ddlPackage_SelectedIndexChanged'", conn);
                //cmd.ExecuteNonQuery();
            }
            finally
            {
                conn.Close(); //
            }
        }
    }

    protected void btnAddAdmin_Click(object sender, EventArgs e)
    {
        using (SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
        {
            conn.Open();
            string sqlStr = "INSERT INTO PackageDetails values(@txtPackageId,@txtPackageFeature)";

            SqlCommand cmd = new SqlCommand(sqlStr, conn);
            cmd.Parameters.AddWithValue("@txtPackageId", txtPackageId.Text.ToString());
            cmd.Parameters.AddWithValue("@txtPackageFeature", txtPackageFeature.Text.ToString());
            cmd.ExecuteNonQuery();

            txtPackageId.Text = "";
            txtPackageFeature.Text = "";

            Response.Write("<script> alert('Saved Successfully')</script>");
        }
              
    }
    protected void btnUpdate_Click(object sender, EventArgs e)
    {

    }
    protected void btnCancel_Click(object sender, EventArgs e)
    {
        txtPackageId.Text = "";
        txtPackageFeature.Text = "";
    }
}
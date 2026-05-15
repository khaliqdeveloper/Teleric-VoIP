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

public partial class AddPackageDetails : System.Web.UI.Page
{
    string strAdminId = "";
    string created = "";
    //SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    protected void Page_Load(object sender, EventArgs e)
    {
        //conn.Open();
        if (!IsPostBack)
        {
            loadPackageName();
        }
    }


    protected void loadPackageName()
    {
        try
        {
            using (SqlConnection conn = new SqlConnection(ctr))
            {
                // SqlDataAdapter da = new SqlDataAdapter("Select distinct PackageName from Packages where PackageName is not null", conn);
                SqlDataAdapter da = new SqlDataAdapter("SELECT PackageId, PackageName FROM   Packages WHERE  PackageId NOT IN (SELECT PackageId FROM PackageDetails ) and PackageName is not null", conn);
                DataSet ds = new DataSet();
                conn.Open();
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
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "AddPackageDetails.aspx.cs", "loadPackageName");

            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','AddPackageDetails.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "'", conn);
            //cmd.ExecuteNonQuery();
        }
        //finally
        //{
        //    //
        //}
    }

    protected void ddlPackage_SelectedIndexChanged(object sender, EventArgs e)
    {

        try
        {

            //if (conn.State != ConnectionState.Open)
            //{
            //    conn.Open();
            //}

            using (SqlConnection conn = new SqlConnection(ctr))
            {
              //  SqlCommand cmd = new SqlCommand("select PackageId from Packages where  PackageName ='" + ddlPackage.SelectedItem.Text.ToString() + "'", conn);
                SqlCommand cmd = new SqlCommand("select PackageId from Packages where  PackageName = @PackageName", conn);
                cmd.Parameters.AddWithValue("@PackageName", ddlPackage.SelectedItem.Text.ToString());
                SqlDataReader dr;
                conn.Open();
                dr = cmd.ExecuteReader();
                while (dr.Read())
                {
                    txtPackageId.Text = (dr["PackageId"]).ToString();
                }
                dr.Close();
            }

        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "AddPackageDetails.aspx.cs", "ddlCourse_SelectedIndexChanged");
            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','AddPackageDetails.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','ddlCourse_SelectedIndexChanged'", conn);
            //cmd.ExecuteNonQuery();
        }
        //finally
        //{
        //    conn.Close(); //
        //}
    }




    protected void btnAddAdmin_Click(object sender, EventArgs e)
    {
        try
        {
            //conn.Open();
            int retval = 0;
            string strAdminId = "";
            string created = "";
            if (Session["AdminId"] == null && Session["loginName"] == null)
            {
                //strAdminId = "null";
                Response.Redirect("~/AdminLogin.aspx");
            }
            else
            {
                strAdminId = Session["AdminId"].ToString();
                created = Session["loginName"].ToString();
            }


            using (SqlConnection conn = new SqlConnection(ctr))
            {
                ///int retval = 0;
                //string sqlStr = "EXEC SP_InsertPackagesDetails '" + txtPackageId.Text + "','" + ddlPackage.Text.Trim() + "', " +
                //    "'" + txtDatausage.Text.Trim() + "','" + txConnections.Text.Trim() + "','" + txtContract.Text.Trim() + "'," +
                //    "'" + txtInstallaion.Text.Trim() + "','" + txtOtherInfo.Text.Trim() + "'," + strAdminId + ",'" + created + "'";
                SqlCommand cmd = new SqlCommand("SP_InsertPackagesDetails", conn);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@PackageId", txtPackageId.Text);
                cmd.Parameters.AddWithValue("@PackageName", ddlPackage.Text.Trim());
                cmd.Parameters.AddWithValue("@Datausage", txtDatausage.Text.Trim());
                cmd.Parameters.AddWithValue("@Connections", txConnections.Text.Trim());
                cmd.Parameters.AddWithValue("@Contract", txtContract.Text.Trim());
                cmd.Parameters.AddWithValue("@Installation", txtInstallaion.Text.Trim());
                cmd.Parameters.AddWithValue("@PackageInfo", txtOtherInfo.Text.Trim());
                cmd.Parameters.AddWithValue("@AdminId", strAdminId);
                cmd.Parameters.AddWithValue("@CreatedBy", created);
                conn.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                retval = int.Parse(dr.RecordsAffected.ToString());
                if (retval != -1)
                {

                    Response.Write("<script> alert('Saved Successfully')</script>");
                    Cancel();
                    //Response.Redirect("~/Login.aspx");
                }

                else
                {
                    lblException.Text = "Package  Detils already exists";
                }


            }

        }


        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "AddPackageDetails.aspx.cs", "Admin_Click");

            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "',AddPackageDetails.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Admin_Click'", conn);
            //cmd.ExecuteNonQuery();
        }
        //finally
        //{
        //    conn.Close(); //
        //}
    }
    protected void btnCancel_Click(object sender, EventArgs e)
    {
        txtDatausage.Text = "";
        txConnections.Text = "";
        txtContract.Text = "";
        txtInstallaion.Text = "";
        txtPackageId.Text = "";




    }

    protected void Cancel()
    {
        txtDatausage.Text = "";
        txConnections.Text = "";
        txtContract.Text = "";
        txtInstallaion.Text = "";
        txtPackageId.Text = "";
    }
}
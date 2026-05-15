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

public partial class EditDeletePackageDetails : System.Web.UI.Page
{
    // SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    protected void Page_Load(object sender, EventArgs e)
    {
        //conn.Open();
        if (!IsPostBack)
        {


            if (Session["AdminId"] == null && Session["loginName"] == null)
            {
                //strAdminId = "null";
                Response.Redirect("~/AdminLogin.aspx");
            }
            else { ShowPackages(); }

        }

    }
    public void ShowPackages()
    {
        try
        {
            //if (conn.State != ConnectionState.Open)
            //{
            //    conn.Open();
            //}
            using (SqlConnection conn = new SqlConnection(ctr))
            {
                SqlDataAdapter da = new SqlDataAdapter("select  id,PackageId,PackageName,Datausage,Connections,Contract,Installation from PackageDetails", conn);
                DataSet ds = new DataSet();
                conn.Open();
                da.Fill(ds, "PackageDetails");
                GridView1.DataSource = ds;
                GridView1.DataBind();
                SqlCommand cmd = new SqlCommand("select COUNT(*) from PackageDetails", conn);
                int intCount = int.Parse(cmd.ExecuteScalar().ToString());
                lblRecCount.Text = intCount.ToString();
            }


        }
        catch (Exception ex)
        {
            lblException1.Visible = true;
            lblException1.Text = "ERROR :" + ex.Message;


        }
        finally
        {
            // conn.Close(); //
        }

    }




    protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        try
        {



            int PID = (int)GridView1.DataKeys[e.RowIndex].Value;
            TextBox packagename = (TextBox)GridView1.Rows[e.RowIndex].Cells[2].FindControl("txtPackagename");
            TextBox datausage = (TextBox)GridView1.Rows[e.RowIndex].Cells[3].FindControl("txtDatausage");
            TextBox connections = (TextBox)GridView1.Rows[e.RowIndex].Cells[4].FindControl("txtConnections");
            TextBox contract = (TextBox)GridView1.Rows[e.RowIndex].Cells[5].FindControl("txtContract");
            TextBox installation = (TextBox)GridView1.Rows[e.RowIndex].Cells[5].FindControl("txtInstallation");

            using (SqlConnection conn = new SqlConnection(ctr))
            {
                SqlCommand cmd = new SqlCommand("UPDATE PackageDetails  SET PackageName = @PackageName, Datausage = @Datausage, Connections = @Connections, Contract = @Contract,  Installation = @Installation  WHERE id =@id", conn);
                cmd.Parameters.AddWithValue("@PackageName", packagename.Text.Trim());
                cmd.Parameters.AddWithValue("@Datausage", datausage.Text.Trim());
                cmd.Parameters.AddWithValue("@Connections", connections.Text.Trim());
                cmd.Parameters.AddWithValue("@Contract", contract.Text.Trim());
                cmd.Parameters.AddWithValue("@Installation", installation.Text.Trim());
                cmd.Parameters.AddWithValue("@id", PID);
                conn.Open();
                cmd.ExecuteNonQuery();
                GridView1.EditIndex = -1;
                ShowPackages();
                lblException1.Visible = true;
                lblException1.Text = "Updated Successfully";
            }

        }
        catch (Exception ex)
        {
            lblException1.Visible = true;
            lblException1.Text = "ERROR :" + ex.Message;


        }
        finally
        {
            //
        }



    }
    protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        try
        {
            //conn.Open();
            int PId = (int)GridView1.DataKeys[e.RowIndex].Value;
            using (SqlConnection conn = new SqlConnection(ctr))
            {
                SqlCommand cmd = new SqlCommand("Delete From  PackageDetails where  id =" + PId + "", conn);
                conn.Open();
                cmd.ExecuteNonQuery();
                GridView1.EditIndex = -1;
                ShowPackages();
            }

        }
        catch (Exception ex)
        {
            lblException1.Visible = true;
            lblException1.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "EditDeletePackageDetails.aspx.cs", "GridView1_RowDeleting");
            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','EditDeletePackageDetails.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','GridView1_RowDeleting'", conn);
            //cmd.ExecuteNonQuery();
        }
        finally
        {
            //
        }


    }

    protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
    {
        GridView1.EditIndex = e.NewEditIndex;
        ShowPackages();
    }
    protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
        GridView1.EditIndex = -1;
        ShowPackages();
    }

    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GridView1.PageIndex = e.NewPageIndex;
        ShowPackages();
    }
}
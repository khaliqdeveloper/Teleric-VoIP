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

public partial class AddPackages : System.Web.UI.Page
{
    string strAdminId = "";
    string created = "";
    string sqlStr, sqlStr1 = "";
    int packageid;
    // SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    protected void Page_Load(object sender, EventArgs e)
    {
        // conn.Open();
        if (!IsPostBack)
        {
            LoadDataListDetails();
        }
    }

    public void LoadDataListDetails()
    {
        try
        {
            using (SqlConnection conn = new SqlConnection(ctr))
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT * from Packages a, PackageDetails b  where a.PackageId = b.PackageId ", conn);
                DataSet ds = new DataSet();
                conn.Open();
                da.Fill(ds, "Packages");
                da.Fill(ds, "PackageDetails");
                GridView1.DataSource = ds;
                GridView1.DataBind();
            }

        }
        catch (Exception ex)
        {
            //lblException.Visible = true;
            //lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "AddPackages.aspx.cs", "Page_Load");
            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','AddPackages.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Page_Load'", conn);
            //cmd.ExecuteNonQuery();
        }
        //finally
        //{
        //    //
        //}
    }

    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GridView1.PageIndex = e.NewPageIndex;
        LoadDataListDetails();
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
                //sqlStr = "EXEC SP_InsertPackageDetails '" + DropDownList1.Text.Trim() + "','" + txtPackageName.Text.Trim() + "', '" + DropDownList2.Text.Trim() + "','" + txtinternetPrice.Text.Trim() + "',0," + strAdminId + ",'" + created + "'";
                //sqlStr = "EXEC SP_InsertPackageDetails '" + DropDownList1.Text.Trim() + "','" + txtPackageName.Text.Trim() + "', " +
                //    "'" + DropDownList2.Text.Trim() + "','" + txtinternetPrice.Text.Trim() + "',0," + strAdminId + ",'" + created + "'";
                SqlCommand cmd = new SqlCommand("SP_InsertPackageDetails", conn);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@PackageType", DropDownList1.SelectedItem.Text.Trim());
                cmd.Parameters.AddWithValue("@PackageName", txtPackageName.Text.Trim());
                cmd.Parameters.AddWithValue("@Periodicity", DropDownList2.Text.Trim());
                cmd.Parameters.AddWithValue("@Price", txtinternetPrice.Text.Trim());
                cmd.Parameters.AddWithValue("@Active", 0);
                cmd.Parameters.AddWithValue("@AdminId", strAdminId);
                cmd.Parameters.AddWithValue("@CreatedBy", created);                
                conn.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                retval = int.Parse(dr.RecordsAffected.ToString());

                if (retval != -1)
                {

                    packageid = 0;
                    if (dr.Read())
                    {
                        packageid = int.Parse(dr[0].ToString());

                    }
                    dr.Close();

                    //sqlStr1 += "EXEC SP_InsertPackagesDetails '" + packageid + "', '" + txtDatausage.Text.Trim() + "','" + txConnections.Text.Trim() + "','" + txtContract.Text.Trim() + "','" + txtInstallaion.Text.Trim() + "','" + txtOtherInfo.Text.Trim() + "'," + strAdminId + ",'" + created + "'";
                    ////SqlCommand cmd1 = new SqlCommand(sqlStr1, conn);
                    SqlCommand cmd1 = new SqlCommand("SP_InsertPackagesDetails", conn);
                    cmd1.CommandType = CommandType.StoredProcedure;
                    cmd1.Parameters.AddWithValue("@PackageId", packageid);
                    cmd1.Parameters.AddWithValue("@PackageName", "");
                    cmd1.Parameters.AddWithValue("@Datausage", txtDatausage.Text.Trim());
                    cmd1.Parameters.AddWithValue("@Connections", txConnections.Text.Trim());
                    cmd1.Parameters.AddWithValue("@Contract", txtContract.Text.Trim());
                    cmd1.Parameters.AddWithValue("@Installation", txtInstallaion.Text.Trim());
                    cmd1.Parameters.AddWithValue("@PackageInfo", txtOtherInfo.Text.Trim());
                    cmd1.Parameters.AddWithValue("@AdminId", strAdminId);
                    cmd1.Parameters.AddWithValue("@CreatedBy", created);
                    cmd1.ExecuteNonQuery();

                    Response.Write("<script> alert('Saved Successfully')</script>");
                    Cancel();

                }

                else
                {
                    Response.Write("<script> alert('Package already exists')</script>");

                }


            }

        }


        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "AddPackages.aspx.cs", "Admin_Click");

            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "',AddPackages.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Admin_Click'", conn);
            //cmd.ExecuteNonQuery();
        }
        //finally
        //{
        //    conn.Close(); //
        //}
    }


    protected void Cancel()
    {
        txtDatausage.Text = "";
        txConnections.Text = "";
        txtContract.Text = "";
        txtInstallaion.Text = "";
        txtOtherInfo.Text = "";
        txtPackageName.Text = "";
        txtinternetPrice.Text = "";
        DropDownList1.SelectedValue = "";
        DropDownList1.SelectedValue = "";
        txtPackageName.Text = "";

    }

    protected void btnEdit_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/EditDeletePackages.aspx");
    }
    protected void btnDelete_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/EditDeletePackages.aspx");
    }
}
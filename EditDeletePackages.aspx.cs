using System;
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

public partial class EditDeletePackages : System.Web.UI.Page
{
    // SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    protected void Page_Load(object sender, EventArgs e)
    {
        // conn.Open();
        if (!IsPostBack)
        {


            if (Session["AdminId"] == null && Session["loginName"] == null)
            {
                //strAdminId = "null";
                Response.Redirect("~/AdminLogin.aspx");
            }
            else { loadPackageName(); }

        }

    }
    protected void loadPackageName()
    {
        try
        {
            using (SqlConnection conn = new SqlConnection(ctr))
            {
                SqlDataAdapter da = new SqlDataAdapter("Select distinct PackageName from Packages where PackageName is not null", conn);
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
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "EditDeletePackges.aspx.cs", "loadPackageName");

            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','EditDeletePackages.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "'", conn);
            //cmd.ExecuteNonQuery();
        }
        finally
        {
            //
        }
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
                SqlCommand cmd = new SqlCommand("select * from Packages a, PackageDetails b  where a.PackageId = b.PackageId and      a.PackageName = @PackageName", conn);
                cmd.Parameters.AddWithValue("@PackageName", ddlPackage.SelectedItem.Text.ToString());
                SqlDataReader dr;
                conn.Open();
                dr = cmd.ExecuteReader();
                while (dr.Read())
                {

                    txtPackageId.Text = (dr["PackageId"]).ToString();
                    DropDownList1.SelectedItem.Text = (dr["PackageType"]).ToString();
                    DropDownList2.SelectedItem.Text = (dr["Periodicity"]).ToString();
                    txtinternetPrice.Text = (dr["Price"]).ToString();
                    txtDatausage.Text = (dr["Datausage"]).ToString();
                    txConnections.Text = (dr["Connections"]).ToString();
                    txtContract.Text = (dr["Contract"]).ToString();
                    txtInstallaion.Text = (dr["Installation"]).ToString();
                    txtOtherInfo.Text = (dr["PackageInfo"]).ToString();
                    ddlPackage.Visible = false;
                    txtPackagelName.Visible = true;
                    txtPackagelName.Text = (dr["PackageName"]).ToString();
                }
                dr.Close();
            }

        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "EditDeletePackges.aspx.cs", "ddlPackage_SelectedIndexChanged");

            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','EditDeletePackages.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','ddlPackage_SelectedIndexChanged'", conn);
            //cmd.ExecuteNonQuery();
        }
        //finally
        //{
        //    conn.Close(); //
        //}
    }
    protected void btnUpdate_Click(object sender, System.EventArgs e)
    {
        try
        {

            //if (conn.State != ConnectionState.Open)
            //{
            //    conn.Open();
            //}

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
                SqlCommand cmd1 = new SqlCommand("UPDATE  Packages SET PackageType = @PackageType,  PackageName =  @PackageName, Periodicity = @Periodicity, Price = @Price, AdminId = @AdminId, CreatedBy = @CreatedBy  where  PackageId = @PackageId", conn);
                cmd1.Parameters.AddWithValue("@PackageType", DropDownList1.SelectedItem.Text.Trim());
                cmd1.Parameters.AddWithValue("@PackageName", txtPackagelName.Text.Trim());
                cmd1.Parameters.AddWithValue("@Periodicity", DropDownList2.SelectedItem.Text.Trim());
                cmd1.Parameters.AddWithValue("@Price", txtinternetPrice.Text.Trim());
                cmd1.Parameters.AddWithValue("@AdminId", strAdminId);
                cmd1.Parameters.AddWithValue("@CreatedBy", created);
                cmd1.Parameters.AddWithValue("@PackageId", txtPackageId.Text);               

                SqlCommand cmd2 = new SqlCommand("UPDATE  PackageDetails SET  Datausage = @Datausage, Connections = @Connections,  Contract = @Contract,  Installation = @Installation,PackageInfo = @PackageInfo,AdminId = @AdminId, CreatedBy =@CreatedBy where PackageId  =@PackageId", conn);
                cmd2.Parameters.AddWithValue("@Datausage", txtDatausage.Text.Trim());
                cmd2.Parameters.AddWithValue("@Connections", txConnections.Text.Trim());
                cmd2.Parameters.AddWithValue("@Contract", txtContract.Text.Trim());
                cmd2.Parameters.AddWithValue("@Installation", txtInstallaion.Text.Trim());
                cmd2.Parameters.AddWithValue("@PackageInfo", txtOtherInfo.Text.Trim());
                cmd2.Parameters.AddWithValue("@AdminId", strAdminId);
                cmd2.Parameters.AddWithValue("@CreatedBy", created);
                cmd2.Parameters.AddWithValue("@PackageId", txtPackageId.Text);

                conn.Open();
                cmd1.ExecuteNonQuery();
                cmd2.ExecuteNonQuery();
            }






            Response.Write("<script> alert('Updated Successfully')</script>");
            Response.Redirect("~/AddPackages.aspx");
        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "EditDeletePackges.aspx.cs", "btnUpdate_Click");

            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','EditDeletePackages.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','ddlPackage_SelectedIndexChanged'", conn);
            //cmd.ExecuteNonQuery();
        }
        //finally
        //{
        //    conn.Close(); //
        //}


    }
    protected void btnDelete_Click(object sender, System.EventArgs e)
    {
        try
        {

            //if (conn.State != ConnectionState.Open)
            //{
            //    conn.Open();
            //}
            using(SqlConnection conn= new SqlConnection(ctr))
            {
                SqlCommand cmd = new SqlCommand("Delete  From  PackageDetails     where  PackageId =@PackageId", conn);
                cmd.Parameters.AddWithValue("@PackageId", txtPackageId.Text);
                SqlCommand cmd1 = new SqlCommand("Delete  From Packages      where   PackageId =@PackageId", conn);
                cmd1.Parameters.AddWithValue("@PackageId", txtPackageId.Text);
                conn.Open();
                cmd.ExecuteNonQuery();
                cmd1.ExecuteNonQuery();
                Response.Write("<script> alert('Deleted Successfully')</script>");
                Response.Redirect("~/AddPackages.aspx");
            }
          
        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "EditDeletePackges.aspx.cs", "btnDelete_Click");
            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','EditDeletePackages.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','ddlPackage_SelectedIndexChanged'", conn);
            //cmd.ExecuteNonQuery();
        }
        //finally
        //{
        //    conn.Close(); //
        //}
    }
}
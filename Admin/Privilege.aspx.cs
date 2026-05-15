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
public partial class Admin_Privilege : System.Web.UI.Page
{
    // SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    protected void Page_Load(object sender, EventArgs e)
    {
        // conn.Open();
        if (!IsPostBack)
        {
            loadRoleName();
        }


    }

    protected void loadRoleName()
    {
        try
        {
            using (SqlConnection conn = new SqlConnection(ctr))
            {
                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter("Select distinct RoleName from Role where RoleName is not null", conn);
                DataSet ds = new DataSet();
                da.Fill(ds);

                ddlRole.DataTextField = "RoleName";
                ddlRole.DataSource = ds;
                ddlRole.DataBind();
                ddlRole.Items.Insert(0, "--Select--");
            }


        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "Privilege", "loadRoleName");

            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','Privilege.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "'", conn);
            //cmd.ExecuteNonQuery();
        }
        finally
        {
            //
        }
    }
    protected void ddlRole_SelectedIndexChanged(object sender, EventArgs e)
    {

        try
        {
            using (SqlConnection conn = new SqlConnection(ctr))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("select ID from Role where  RoleName =@RoleName", conn);
                cmd.Parameters.AddWithValue("@RoleName", ddlRole.SelectedItem.Text.ToString());
                SqlDataReader dr;
                dr = cmd.ExecuteReader();
                while (dr.Read())
                {
                    txtRoleId.Text = (dr["ID"]).ToString();


                }
                dr.Close();
            }

        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "Privilege", "loadRoleName");

            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','Privilege.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','ddlRole_SelectedIndexChanged'", conn);
            //cmd.ExecuteNonQuery();
        }
        
    }



    protected void btnAddAdmin_Click(object sender, EventArgs e)
    {
        string sqlStr = "INSERT INTO Privilege values(@txtRoleId,@txtPrivilege)";
        using(SqlConnection conn= new SqlConnection(ctr))
        {
            conn.Open();
            SqlCommand cmd = new SqlCommand(sqlStr, conn);
            cmd.Parameters.AddWithValue("@txtRoleId", txtRoleId.Text.ToString());
            cmd.Parameters.AddWithValue("@txtPrivilege", txtPrivilege.Text.ToString());

            cmd.ExecuteNonQuery();

            txtRoleId.Text = "";
            txtPrivilege.Text = "";

            Response.Write("<script> alert('Saved Successfully')</script>");
        }
       

    }
    protected void btnUpdatel_Click(object sender, EventArgs e)
    {

    }
    protected void btnCancel_Click(object sender, EventArgs e)
    {
        txtRoleId.Text = "";
        txtPrivilege.Text = "";
    }
}
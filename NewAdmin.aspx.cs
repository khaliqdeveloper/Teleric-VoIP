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


public partial class NewAdmin : System.Web.UI.Page
{
    //  SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);

    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    protected void Page_Load(object sender, EventArgs e)
    {
        //conn.Open();
        if (!IsPostBack)
        { }

    }
    protected void btnAddAdmin_Click(object sender, EventArgs e)
    {
        try
        {
            //if (conn.State != ConnectionState.Open)
            //{
            //    conn.Open();

            //}

            using (SqlConnection conn = new SqlConnection(ctr))
            {

                //string sqlStr = "EXEC SP_InsertAdmin '" + txtUserName.Text.Trim() + "'," +
                //    "'" + txtPassword.Text.Trim() + "', '" + txtFirstName.Text.Trim() + "'," +
                //    "'" + txtLastName.Text.Trim() + "','" + txtEmail.Text.Trim() + "','" + txtphno.Text.Trim() + "'," +
                //    "'" + txtMobile.Text.Trim() + "','" + txtAddress.Text.Trim() + "'";

                SqlCommand cmd = new SqlCommand("SP_InsertAdmin", conn);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@loginid", txtUserName.Text.Trim());
                cmd.Parameters.AddWithValue("@password", txtUserName.Text.Trim());
                cmd.Parameters.AddWithValue("@FName", txtUserName.Text.Trim());
                cmd.Parameters.AddWithValue("@LName", txtUserName.Text.Trim());
                cmd.Parameters.AddWithValue("@Email", txtUserName.Text.Trim());
                cmd.Parameters.AddWithValue("@Lphone", txtUserName.Text.Trim());
                cmd.Parameters.AddWithValue("@Mobile", txtUserName.Text.Trim());
                cmd.Parameters.AddWithValue("@Address", txtUserName.Text.Trim());      
                conn.Open();
                cmd.ExecuteNonQuery();

                txtUserName.Text = "";
                txtPassword.Text = "";
                txtFirstName.Text = "";
                txtLastName.Text = "";
                txtEmail.Text = "";
                txtphno.Text = "";
                txtMobile.Text = "";
                txtAddress.Text = "";

                Response.Write("<script> alert('Saved Successfully')</script>");
                // Response.Redirect("~/Login.aspx");

            }

        }


        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "NewAdmin.aspx.cs", "btnAddAdmin_Click");

            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','Register.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Register_Click'", conn);
            //cmd.ExecuteNonQuery();
        }
        //finally
        //{
        //    conn.Close(); //
        //}
    }
    protected void btnCancel_Click(object sender, EventArgs e)
    {
        txtUserName.Text = "";
        txtPassword.Text = "";
        txtFirstName.Text = "";
        txtLastName.Text = "";
        txtphno.Text = "";
        txtEmail.Text = "";
        txtMobile.Text = "";
        txtAddress.Text = "";
    }
}
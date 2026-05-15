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

public partial class Register : System.Web.UI.Page
{
    // SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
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
                conn.Open();
                //string sqlStr = "EXEC SP_InsertRegister '" + txtUserName.Text.Trim() + "','" + txtPassword.Text.Trim() + "', '" + txtFirstName.Text.Trim() + "','" + txtLastName.Text.Trim() + "','" + txtDOB.Text.Trim() + "','" + txtEmail.Text.Trim() + "','" + txtMobile.Text.Trim() + "','" + txtAddress.Text.Trim() + "'";

                SqlCommand cmd = new SqlCommand("SP_InsertRegister", conn);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@Username", txtUserName.Text.Trim());
                cmd.Parameters.AddWithValue("@Password", txtPassword.Text.Trim());
                cmd.Parameters.AddWithValue("@Fname", txtFirstName.Text.Trim());
                cmd.Parameters.AddWithValue("@Lname", txtLastName.Text.Trim());
                cmd.Parameters.AddWithValue("@DOB", txtDOB.Text.Trim());
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                cmd.Parameters.AddWithValue("@Mobile", txtMobile.Text.Trim());
                cmd.Parameters.AddWithValue("@Address", txtAddress.Text.Trim());

                cmd.ExecuteNonQuery();

                txtUserName.Text = "";
                txtPassword.Text = "";
                txtFirstName.Text = "";
                txtLastName.Text = "";
                txtDOB.Text = "";
                txtEmail.Text = "";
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
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "Regester.aspx.cs", "btnAddAdmin_Click");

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
        txtDOB.Text = "";
        txtEmail.Text = "";
        txtMobile.Text = "";
        txtAddress.Text = "";
    }
}
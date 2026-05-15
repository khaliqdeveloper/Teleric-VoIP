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

public partial class Admin_NewAdmin : System.Web.UI.Page
{
    


    protected void Page_Load(object sender, EventArgs e)
    {
      //  conn.Open();
        if (!IsPostBack)
        { }
        //

    }
    protected void btnAddAdmin_Click(object sender, EventArgs e)
    {
        using(SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
        {
            try
            {
                if (conn.State != ConnectionState.Open)
                {
                    conn.Open();

                }

                {
                    int retval = 0;
                    string sqlStr = "EXEC SP_InsertAdmin '" + txtUserName.Text.Trim() + "','" + txtPassword.Text.Trim() + "', '" + txtFirstName.Text.Trim() + "','" + txtLastName.Text.Trim() + "','" + txtEmail.Text.Trim() + "'," +
                        "'" + txtphno.Text.Trim() + "'";

                    SqlCommand cmd = new SqlCommand(sqlStr, conn);
                    cmd.CommandType = CommandType.StoredProcedure;

                    cmd.Parameters.AddWithValue("@loginid", txtUserName.Text.ToString());
                    cmd.Parameters.AddWithValue("@password", txtPassword.Text);
                    cmd.Parameters.AddWithValue("@FName", txtFirstName.Text);
                    cmd.Parameters.AddWithValue("@LName", txtLastName.Text);
                    cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                    cmd.Parameters.AddWithValue("@Lphone", txtphno.Text);
                    cmd.Parameters.AddWithValue("@Mobile","");
                    cmd.Parameters.AddWithValue("@Address","");


                    SqlDataReader dr = cmd.ExecuteReader();
                    retval = int.Parse(dr.RecordsAffected.ToString());

                    if (retval != -1)
                    {

                        Response.Write("<script> alert('Saved Successfully')</script>");
                        txtUserName.Text = "";
                        txtPassword.Text = "";
                        txtFirstName.Text = "";
                        txtLastName.Text = "";
                        txtEmail.Text = "";
                        txtphno.Text = "";
                        //Response.Redirect("~/Login.aspx");
                    }

                    else
                    {
                        Response.Write("<script> alert('UserName Already Exist')</script>");
                        //  lblException.Text = "Address already exists";
                    }


                }

            }

            catch (Exception ex)
            {
                lblException.Visible = true;
                lblException.Text = "ERROR :" + ex.Message;


                ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "NewAdmin.aspx", "btnAddAdmin_Click");
            }
            finally
            {
                conn.Close(); //
            }
        }
       
    }
    protected void btnUpdatel_Click(object sender, EventArgs e)
    {

    }
    protected void btnCancel_Click(object sender, EventArgs e)
    {
        txtUserName.Text = "";
        txtPassword.Text = "";
        txtFirstName.Text = "";
        txtLastName.Text = "";
        txtEmail.Text = "";
        txtphno.Text = "";
          
    }
}
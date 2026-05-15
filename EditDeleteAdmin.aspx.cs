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

public partial class EditDeleteAdmin : System.Web.UI.Page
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
            else { ViewAdminDetails(); }

        }

    }
    public void ViewAdminDetails()
    {
        try
        {
            //if (conn.State != ConnectionState.Open)
            //{
            //    conn.Open();
            //}
            using(SqlConnection conn= new SqlConnection(ctr))
            {
                SqlDataAdapter da = new SqlDataAdapter("select id,loginid,password,FName,LName,Email,Lphone,Mobile,Address from Admin where id = @id", conn);
                da.SelectCommand.Parameters.AddWithValue("@id", Session["AdminId"].ToString());
                DataSet ds = new DataSet();
                conn.Open();
                da.Fill(ds, "Admin");
                GridView1.DataSource = ds;
                GridView1.DataBind();
                SqlCommand cmd = new SqlCommand("select COUNT(*) from Admin where id = '" + Session["AdminId"].ToString() + "'", conn);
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



            int AID = (int)GridView1.DataKeys[e.RowIndex].Value;
            TextBox login = (TextBox)GridView1.Rows[e.RowIndex].Cells[2].FindControl("txtloginid");
            TextBox password = (TextBox)GridView1.Rows[e.RowIndex].Cells[3].FindControl("txtpassword");
            TextBox fname = (TextBox)GridView1.Rows[e.RowIndex].Cells[4].FindControl("txtfname");
            TextBox lname = (TextBox)GridView1.Rows[e.RowIndex].Cells[5].FindControl("txtlname");
            TextBox email = (TextBox)GridView1.Rows[e.RowIndex].Cells[5].FindControl("txtemail");
            TextBox phone = (TextBox)GridView1.Rows[e.RowIndex].Cells[5].FindControl("txtphone");
            TextBox mobile = (TextBox)GridView1.Rows[e.RowIndex].Cells[5].FindControl("txtmobile");
            TextBox address = (TextBox)GridView1.Rows[e.RowIndex].Cells[5].FindControl("txtaddress");
            using(SqlConnection conn= new SqlConnection(ctr))
            {
                SqlCommand cmd = new SqlCommand("UPDATE Admin  SET loginid = @loginid, password = @password, FName = @FName, LName = @LName,  Email = @Email, Lphone = @Lphone, Mobile = @Mobile, Address = @Address  WHERE id =@Address", conn);
                cmd.Parameters.AddWithValue("@loginid", login.Text.Trim());
                cmd.Parameters.AddWithValue("@password", password.Text.Trim());
                cmd.Parameters.AddWithValue("@FName", fname.Text.Trim());
                cmd.Parameters.AddWithValue("@LName", lname.Text.Trim());
                cmd.Parameters.AddWithValue("@Email", email.Text.Trim());
                cmd.Parameters.AddWithValue("@Lphone", phone.Text.Trim());
                cmd.Parameters.AddWithValue("@Mobile", mobile.Text.Trim());
                cmd.Parameters.AddWithValue("@Address", address.Text.Trim());
                cmd.Parameters.AddWithValue("@id", AID);
                conn.Open();
                cmd.ExecuteNonQuery();
                GridView1.EditIndex = -1;
                ViewAdminDetails();
                lblException1.Visible = true;
                lblException1.Text = "Updated Successfully";
            }
         
        }
        catch (Exception ex)
        {
            lblException1.Visible = true;
            lblException1.Text = "ERROR :" + ex.Message;


        }
        //finally
        //{
        //    //
        //}



    }
    protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        try
        {
            //conn.Open();
            int AId = (int)GridView1.DataKeys[e.RowIndex].Value;
            using(SqlConnection conn= new SqlConnection(ctr))
            {
                SqlCommand cmd = new SqlCommand("Delete From  Admin where  id =" + AId + "", conn);
                conn.Open();
                cmd.ExecuteNonQuery();
                GridView1.EditIndex = -1;
                ViewAdminDetails();
            }
      
        }
        catch (Exception ex)
        {
            lblException1.Visible = true;
            lblException1.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "EditeDelteAdmin.aspx.cs", "GridView1_RowDeleting");
            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','CourseDuration.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','GridView1_RowDeleting'", conn);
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
        ViewAdminDetails();
    }
    protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
        GridView1.EditIndex = -1;
        ViewAdminDetails();
    }

   

    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GridView1.PageIndex = e.NewPageIndex;
        ViewAdminDetails();
    }
}
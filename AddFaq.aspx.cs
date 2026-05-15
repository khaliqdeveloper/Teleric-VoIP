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


public partial class AddFaq : System.Web.UI.Page
{
    //SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    protected void Page_Load(object sender, EventArgs e)
    {
        //conn.Open();
        //if (!IsPostBack)
        //{

        //}
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        try
        {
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
                // string sqlStr = "EXEC SP_AddFAQ '" + TextBox1.Text.Trim() + "','" + TextBox2.Text.Trim() + "','" + TextBox3.Text.Trim() + "'";
                // string sqlStr = "EXEC SP_AddFAQ @value1,@value2,@value3";
                SqlCommand cmd = new SqlCommand("SP_AddFAQ", conn);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@CityName", TextBox1.Text.Trim());
                cmd.Parameters.AddWithValue("@Question", TextBox2.Text.Trim());
                cmd.Parameters.AddWithValue("@Answer", TextBox3.Text.Trim());
                conn.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                retval = int.Parse(dr.RecordsAffected.ToString());
                if (retval != -1)
                {
                    Response.Write("<script> alert('Saved Successfully')</script>");
                    Response.Redirect("AddFaq.aspx");
                }
                else
                {
                    //Response.Write("Email Already Exists");
                    Response.Write("<script> alert('Question Already Exists')</script>");
                }
            }



        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "AddFaq.aspx.cs", "Add_Faq_Click");
            //using (SqlConnection conn = new SqlConnection(ctr))
            //{
            //    SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','AddFaq.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Add_Faq_Click'", conn);
            //    cmd.CommandType = CommandType.StoredProcedure;
            //    cmd.Parameters.AddWithValue("@ErrorMessage", ex.Message);
            //    cmd.Parameters.AddWithValue("@Page", "AddFaq.aspx.cs");
            //    cmd.Parameters.AddWithValue("@Date", DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt"));
            //    cmd.Parameters.AddWithValue("@Event", "Add_Faq_Click");
            //    conn.Open();
            //    cmd.ExecuteNonQuery();
            //}

        }
        finally
        {
            //
        }
    }
    protected void Button2_Click(object sender, EventArgs e)
    {
        TextBox1.Text = "";
        TextBox2.Text = "";
        TextBox3.Text = "";

    }
    protected void cancel()
    {
        TextBox1.Text = "";
        TextBox2.Text = "";
        TextBox3.Text = "";
    }
}
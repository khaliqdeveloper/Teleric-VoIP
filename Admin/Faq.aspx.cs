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


public partial class Admin_Faq : System.Web.UI.Page
{
    //SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    protected void Page_Load(object sender, EventArgs e)
    {
        
        if (!IsPostBack)
        {

        }
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        using(SqlConnection conn= new SqlConnection(ctr))
        {
            try
            {
                int retval = 0;



                // string sqlStr = "EXEC SP_AddFAQ '" + TextBox2.Text.Trim() + "','" + TextBox3.Text.Trim() + "'";
                SqlCommand cmd = new SqlCommand("SP_AddFAQ", conn);
                cmd.Parameters.AddWithValue("@CityName", TextBox2.Text.Trim());
                cmd.Parameters.AddWithValue("@Question", TextBox3.Text.Trim());
                conn.Open();
                cmd.CommandType = CommandType.StoredProcedure;
                SqlDataReader dr = cmd.ExecuteReader();
                retval = int.Parse(dr.RecordsAffected.ToString());
                if (retval != -1)
                {

                    Response.Write("<script> alert('Saved Successfully')</script>");
                    cancel();

                }
                else
                {
                    //Response.Write("Email Already Exists");
                    Response.Write("<script> alert('Question Already Exists')</script>");
                }


            }
            catch (Exception ex)
            {
                lblException.Visible = true;
                lblException.Text = "ERROR :" + ex.Message;


                //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','AddFaq.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Add_Faq_Click'", conn);
                //cmd.ExecuteNonQuery();
            }
            finally
            {
                //
            }
        }
      
    }
    protected void Button2_Click(object sender, EventArgs e)
    {

    }

    protected void cancel()
    {
       
        TextBox2.Text = "";
        TextBox3.Text = "";



    }
}
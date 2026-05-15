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

public partial class InsertInfo : System.Web.UI.Page
{
    //SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    protected void Page_Load(object sender, EventArgs e)
    {
        //conn.Open();
        Label1.Text = Session["StructureName"].ToString();
        Label2.Text = Session["Unit"].ToString();
        Label3.Text = Session["zipcode"].ToString();
        dvMsg.InnerHtml = "<b>Structure:</b> " + Session["StructureName"].ToString() + " <b>Unit:</b> " + Session["Unit"].ToString() + " <b>Pincode:</b> " +
                          Session["zipcode"].ToString() + "<br> Service Not Availabe at this Location";
        dvMsg.Visible = true;
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        try
        {
            //if (conn.State != ConnectionState.Open)
            //{
            //    conn.Open();
            //}
            using(SqlConnection conn = new SqlConnection(ctr))
            {
                //string sqlStr = "EXEC SP_InsertAddressVerify '" + Label1.Text.Trim() + "','" + Label2.Text.Trim() + "', '" + Label3.Text.Trim() + "','" + txtEmail.Text.Trim() + "'";

                SqlCommand cmd = new SqlCommand("SP_InsertAddressVerify", conn);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@StructutreNumber", Label1.Text.Trim());
                cmd.Parameters.AddWithValue("@Unit", Label2.Text.Trim());
                cmd.Parameters.AddWithValue("@Zip", Label3.Text.Trim());
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                conn.Open();
                cmd.ExecuteNonQuery();
                Session["emailId"] = txtEmail.Text.ToString();
                dvSuccess.InnerHtml = "<b>Thanks for showing your Interest.<br>We shall inform you once our service will start in your area</b>";
                dvSuccess.Visible = true;
                txtEmail.Text = "";
            }
           
            //Response.Write("<script> alert('')</script>");
            //Response.Redirect("~/Sucess.aspx");
        }
        catch (Exception ex)
        {
            //lblException.Visible = true;
            // lblException.Text = "ERROR :" + ex.Message;
            dvSuccess.InnerHtml = "<b>There are some error. Please try after sometime.</b>";
            dvSuccess.Attributes.Remove("class");
            dvSuccess.Attributes.Add("class","alert alert-danger");
            dvSuccess.Visible = true;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "InsertInfo.aspx.cs", "Button1_Click");
            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','InsertInfo.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Button1_Click'", conn);
            //cmd.ExecuteNonQuery();
        }
        //finally
        //{
        //    //conn.Close(); //
        //}
    }
}
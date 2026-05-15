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

public partial class Admin_Channels : System.Web.UI.Page
{
    //SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);

    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    bool value;
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void CheckBox1_CheckedChanged(object sender, EventArgs e)
    {
        if (CheckBox1.Checked == true)
        {
            value = true;
        }
        else { value = false; }

    }
    protected void btnAddAdmin_Click(object sender, EventArgs e)
    {
        try
        {
            //if (conn.State != ConnectionState.Open)
            //{
            //    conn.Open();

            //}

            if ((FileUpload1.PostedFile.FileName != null) && (FileUpload1.PostedFile.ContentLength > 0))
            {
                string imagePath = System.IO.Path.GetFileName(FileUpload1.PostedFile.FileName);
                string image = "~\\ImageUpload\\" + imagePath;
                string SaveLocation = Server.MapPath("ImageUpload") + "\\" + imagePath;
                using(SqlConnection conn=new SqlConnection(ctr))
                {
                    ///SP not found so commented the code

                    //string sqlStr = "EXEC SP_Channels '" + txtChannelname.Text.Trim() + "','" + DropDownList2.SelectedValue.ToString() + "','" + value.ToString() + "','" + image + "','" + imagePath + "','" + txtPrice.Text.ToString() + "'";

                    //SqlCommand cmd = new SqlCommand(sqlStr, conn);
                    //cmd.ExecuteNonQuery();

                    //try
                    //{
                    //    FileUpload1.PostedFile.SaveAs(SaveLocation);

                    //}
                    //catch (Exception ex)
                    //{
                    //    lblException.Text = "Error: " + ex.Message;

                    //}
                    //Response.Write("<script> alert('Saved Successfully')</script>");
                    //txtChannelname.Text = "";
                    //DropDownList2.SelectedValue = "";
                    //CheckBox1.Checked = false;
                    // Response.Redirect("~/Login.aspx");
                }


            }
            else
            {
                lblException.Text = "Please select the image to upload";
            }

        }


        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "channels.aspx.cs", "btnAddAdmin_Click");

            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','Register.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Register_Click'", conn);
            //cmd.ExecuteNonQuery();
        }
        //finally
        //{
        //    conn.Close(); //
        //}
    }
    protected void btnUpdate_Click(object sender, EventArgs e)
    {

    }
    protected void btnCancel_Click(object sender, EventArgs e)
    {

    }
}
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

public partial class UploadResume : System.Web.UI.Page
{
    // SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btnAddAdmin_Click(object sender, EventArgs e)
    {
        try
        {
            int retval = 0;
            if ((FileUpload1.PostedFile.FileName != null) && (FileUpload1.PostedFile.ContentLength > 0))
            {
                string filePath = System.IO.Path.GetFileName(FileUpload1.PostedFile.FileName);
                string file = "~\\Resumes\\" + filePath;
                string SaveLocation = Server.MapPath("Resumes") + "\\" + filePath;
                //if (conn.State != ConnectionState.Open)
                //{
                //    conn.Open();
                //}
                using(SqlConnection conn= new SqlConnection(ctr))
                {
                    ///SP not Found in Database so commented 

                    //string sqlStr = "EXEC SP_InsertResumes'" + txtJobtitle.Text + "', '" + txtUserName.Text.Trim() + "','" + txtPassword.Text.Trim() + "','" + file + "','" + SaveLocation + "'";
                    
                    //SqlCommand cmd = new SqlCommand("SP_InsertResumes", conn);
                    ////cmd.ExecuteNonQuery();
                    ////Response.Write("<script>alert('Exam Added Sucessfully')</script>");
                    //conn.Open();
                    //SqlDataReader dr = cmd.ExecuteReader();
                    //retval = int.Parse(dr.RecordsAffected.ToString());
                }
                

                if (retval != -1)
                {

                    //dr.Close();
                    // showJob();
                    Response.Write("<script>alert('Applied Sucessfully')</script>");
                    // Response.Redirect("~/Search1.aspx");
                }

                else
                {
                    Response.Write("<script>alert('already exists')</script>");

                }
                try
                {
                    FileUpload1.PostedFile.SaveAs(SaveLocation);

                }
                catch (Exception ex)
                {
                    lblException.Text = "Error: " + ex.Message;

                }

            }
            else
            {
                lblException.Text = "Please select the file to upload";
            }
        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;


        }
        finally
        {
            //
        }
    }
    protected void btnCancel_Click(object sender, EventArgs e)
    {

    }
}
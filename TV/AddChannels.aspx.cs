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

public partial class AddChannels : System.Web.UI.Page
{
    //SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    public int intLoginStatus = 10;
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
        using (SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
        {
            conn.Open();
            try
            {
                

                if ((FileUpload1.PostedFile.FileName != null) && (FileUpload1.PostedFile.ContentLength > 0))
                {
                    string imagePath = System.IO.Path.GetFileName(FileUpload1.PostedFile.FileName);
                    string image = "~\\ImageUpload\\" + imagePath;
                    string SaveLocation = Server.MapPath("ImageUpload") + "\\" + imagePath;


                   // string sqlStr = "EXEC SP_TVChannels '" + txtChannelname.Text.Trim() + "','" + DropDownList2.SelectedValue.ToString() + "','" + value.ToString() + "','" + image + "','" + imagePath + "'";

                    SqlCommand cmd = new SqlCommand("SP_TVChannels", conn);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@ChannelName", txtChannelname.Text.Trim());
                    cmd.Parameters.AddWithValue("@ChannelCategory", DropDownList2.SelectedValue.ToString());
                    cmd.Parameters.AddWithValue("@HD", value);
                    cmd.Parameters.AddWithValue("@imageName", image);
                    cmd.Parameters.AddWithValue("@imagePath", imagePath);

                    cmd.ExecuteNonQuery();

                    try
                    {
                        FileUpload1.PostedFile.SaveAs(SaveLocation);

                    }
                    catch (Exception ex)
                    {
                        lblException.Text = "Error: " + ex.Message;

                    }
                    Response.Write("<script> alert('Saved Successfully')</script>");
                    txtChannelname.Text = "";
                    DropDownList2.SelectedValue = "";
                    CheckBox1.Checked = false;
                    // Response.Redirect("~/Login.aspx");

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


                ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
            }
            finally
            {
                conn.Close(); //
            }
        }
    }



    








    protected void btnCancel_Click(object sender, EventArgs e)
    {




    }


}

/*
  try
       
 {
  
            //conn.Open();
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
 
            if ((FileUpload1.PostedFile.FileName != null) && (FileUpload1.PostedFile.ContentLength > 0))
            {
                string imagePath = System.IO.Path.GetFileName(FileUpload1.PostedFile.FileName);
                string image = "~\\ChannelLogos\\" + imagePath;
                string SaveLocation = Server.MapPath("ChannelLogos") + "\\" + imagePath;

                conn.Open();

               string sqlStr  = "EXEC SP_InsertTreeDetails";
                strSql += "'" + txtChannelname.Text.Trim() + "',";
                strSql += "'" + image + "','" + SaveLocation + "',";
                   strSql += "'" + DropDownList2.SelectedValue.Text + "','" + value.Text + "'";
              
                SqlCommand cmd = new SqlCommand(sqlStr, conn);
                SqlDataReader dr = cmd.ExecuteReader();
                retval = int.Parse(dr.RecordsAffected.ToString());

                if (retval != -1)
                {

                    Response.Write("<script> alert('Saved Successfully')</script>");
                    Cancel();
                    //Response.Redirect("~/Login.aspx");
                }

                else
                {
                    lblException.Text = "Package already exists";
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
                lblException.Text = "Please select the image to upload";
            }
        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;

            SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "',AddChannels.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','btnSubmit_Click'", conn);
            cmd.ExecuteNonQuery();
        }
        finally
        {
            //
        }



    }
 
 
 
 
 */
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

public partial class test : System.Web.UI.Page
{
    SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    public int intLoginStatus = 10;
   bool value;
    protected void Page_Load(object sender, EventArgs e)
    {
        string rr1 = Request.QueryString["ID"];
        Label2.Text = rr1.ToString();
        conn.Open();
        if (!IsPostBack)
        {

            LoadDataListDetails();
        }
      

    }

    protected void CheckBox1_CheckedChanged(object sender, EventArgs e)
    {
        if(CheckBox1.Checked == true)
        {
            value = true;
        }
        else { value = false; }

    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        try
        {
            if (conn.State != ConnectionState.Open)
            {
                conn.Open();

            }

            if ((FileUpload1.PostedFile.FileName != null) && (FileUpload1.PostedFile.ContentLength > 0))
            {
                string imagePath = System.IO.Path.GetFileName(FileUpload1.PostedFile.FileName);
                string image = "~\\ImageUpload\\" + imagePath;
                string SaveLocation = Server.MapPath("ImageUpload") + "\\" + imagePath;


                string sqlStr = "EXEC SP_test '" + TextBox1.Text.Trim() + "','" + DropDownList2.SelectedValue.ToString() + "','" + value.ToString() + "','" + image + "','" + imagePath + "'";

                SqlCommand cmd = new SqlCommand(sqlStr, conn);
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


            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "test.aspx", "ddlPackage_SelectedIndexChanged");
        }
        finally
        {
            conn.Close(); //
        }
    }

    public void LoadDataListDetails()
    {
        try
        {

            SqlCommand cmd = new SqlCommand("SELECT Channel_Id, ChannelName, ChannelCategory,HD, imageName FROM TVChannels where Channel_Id  ='" + Label2.Text.ToString() + "'", conn);


         //   dr;
            SqlDataReader dr = cmd.ExecuteReader();
            while (dr.Read())
            {
                TextBox1.Text = (dr["ChannelName"]).ToString();
                DropDownList2.SelectedItem.Text = (dr["ChannelCategory"]).ToString();
             //  Image1= dr["imageName"]).ToString();
                CookieimageName.ImageUrl = dr["imageName"].ToString();
                string chk = (dr["HD"]).ToString();
                bool result = Convert.ToBoolean(chk.ToString());
               //int result = Convert.ToInt32(chk.ToString());
                if (result ==true)
                {
                    CheckBox1.Checked = true;
                }
                else
                { CheckBox1.Checked = false; }


            }
            dr.Close();


          
        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "test.aspx", "ddlPackage_SelectedIndexChanged");
        }
        finally
        {
            //
        }
    }
}
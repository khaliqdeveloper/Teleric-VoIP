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

public partial class Admin_EditChannel : System.Web.UI.Page
{
    //SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    string sqlStr, sqlStr1 = "";
    bool value1, value2, value3, value4;

    protected void Page_Load(object sender, EventArgs e)
    {
        //conn.Open();
        if (!IsPostBack)
        {
            loadChannelName();
        }
    }


    protected void loadChannelName()
    {
        try
        {
            using (SqlConnection conn = new SqlConnection(ctr))
            {
                SqlDataAdapter da = new SqlDataAdapter("Select distinct ChannelName from ChannelMaster where ChannelName is not null", conn);
                DataSet ds = new DataSet();
                conn.Open();
                da.Fill(ds);

                ddlChannel.DataTextField = "ChannelName";
                ddlChannel.DataSource = ds;
                ddlChannel.DataBind();
                ddlChannel.Items.Insert(0, "--Select--");
            }


        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "EditChannel.aspx.cs", "loadChannelName");

            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','EditChannel.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "'", conn);
            //cmd.ExecuteNonQuery();
        }
        finally
        {
            //
        }
    }

    protected void ddlChannel_SelectedIndexChanged(object sender, EventArgs e)
    {

        try
        {

            //if (conn.State != ConnectionState.Open)
            //{
            //    conn.Open();
            //}

            using (SqlConnection conn = new SqlConnection(ctr))
            {
                SqlCommand cmd = new SqlCommand("select a.CID, a.ChannelName, a.ChannelType, a.ChannelImage, a.ChannelLogo, a.ChannelPrice, a.ChannelEthnicity, a.ChannelLanguage,a.ChannelDescription, a.ChannelHttpsLink,  b.CID, b.City, b.ZipCodes, c.CID, c.HD, c.FullHD, c.ThreeD, c.FourK, c.ChannelRating      from ChannelMaster a, ChannelLocation b, ChannelDefinitionDetail c  where a.CID=b.CID and  a.CID= c.CID  and    a.ChannelName =@ChannelName", conn);
                cmd.Parameters.AddWithValue("@ChannelName", ddlChannel.SelectedItem.Text.ToString());
                SqlDataReader dr;
                conn.Open();
                dr = cmd.ExecuteReader();
                while (dr.Read())
                {

                    txtChannelId.Text = (dr["CID"]).ToString();
                    DropDownList2.SelectedItem.Text = (dr["ChannelType"]).ToString();
                    txtPrice.Text = (dr["ChannelPrice"]).ToString();
                    txtLocation.Text = (dr["City"]).ToString();
                    txtZip.Text = (dr["ZipCodes"]).ToString();
                    image.ImageUrl = (dr["ChannelImage"]).ToString();
                    CheckBox1.Checked = bool.Parse((dr["HD"]).ToString());
                    CheckBox2.Checked = bool.Parse((dr["FullHD"]).ToString());
                    CheckBox3.Checked = bool.Parse((dr["ThreeD"]).ToString());
                    CheckBox4.Checked = bool.Parse((dr["FourK"]).ToString());
                    txtRating.Text = (dr["ChannelRating"]).ToString();
                    txtEthnicity.Text = (dr["ChannelEthnicity"]).ToString();
                    txtLanguage.Text = (dr["ChannelLanguage"]).ToString();
                    txtDescription.Text = (dr["ChannelDescription"]).ToString();
                    txtWebsite.Text = (dr["ChannelHttpsLink"]).ToString();
                    ddlChannel.Visible = false;
                    txtChannelName.Visible = true;
                    txtChannelName.Text = (dr["ChannelName"]).ToString();
                }
                dr.Close();
            }

        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "EditChannel.aspx.cs", "ddlChannel_SelectedIndexChanged");
            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','EditChannel.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','ddlPackage_SelectedIndexChanged'", conn);
            //cmd.ExecuteNonQuery();
        }
        //finally
        //{
        //    conn.Close(); //
        //}
    }

    protected void CheckBox1_CheckedChanged(object sender, EventArgs e)
    {
        if (CheckBox1.Checked == true)
        {


            CheckBox2.Checked = false;
            CheckBox3.Checked = false;
            CheckBox4.Checked = false;

        }

    }

    protected void CheckBox2_CheckedChanged(object sender, EventArgs e)
    {
        if (CheckBox2.Checked == true)
        {
            CheckBox1.Checked = false;
            CheckBox3.Checked = false;
            CheckBox4.Checked = false;

        }

    }
    protected void CheckBox3_CheckedChanged(object sender, EventArgs e)
    {
        if (CheckBox3.Checked == true)
        {
            CheckBox2.Checked = false;
            CheckBox1.Checked = false;
            CheckBox4.Checked = false;
        }


    }
    protected void CheckBox4_CheckedChanged(object sender, EventArgs e)
    {
        if (CheckBox4.Checked == true)
        {
            CheckBox2.Checked = false;
            CheckBox1.Checked = false;
            CheckBox3.Checked = false;
        }


    }
    protected void btnUpdate_Click(object sender, EventArgs e)
    {
        if (CheckBox1.Checked == true && CheckBox2.Checked == false && CheckBox3.Checked == false && CheckBox4.Checked == false)
        {
            value1 = true;
        }
        else
        {
            value1 = false;
        }
        if (CheckBox1.Checked == false && CheckBox2.Checked == true && CheckBox3.Checked == false && CheckBox4.Checked == false)
        {
            value2 = true;
        }
        else
        {
            value2 = false;
        }
        if (CheckBox1.Checked == false && CheckBox2.Checked == false && CheckBox3.Checked == true && CheckBox4.Checked == false)
        {
            value3 = true;
        }
        else
        {
            value3 = false;
        }

        if (CheckBox1.Checked == false && CheckBox2.Checked == false && CheckBox3.Checked == false && CheckBox4.Checked == true)
        {
            value4 = true;
        }
        else
        {
            value4 = false;
        }

        try
        {



            //if (conn.State != ConnectionState.Open)
            //{
            //    conn.Open();
            //}


            //if ((FileUpload1.PostedFile.FileName != null) && (FileUpload1.PostedFile.ContentLength > 0))
            //{
            //    string imagePath = System.IO.Path.GetFileName(FileUpload1.PostedFile.FileName);
            //    string image = "~\\ImageUpload\\" + imagePath;
            //    string SaveLocation = Server.MapPath("ImageUpload") + "\\" + imagePath;
            using (SqlConnection conn = new SqlConnection(ctr))
            {
                conn.Open();
                SqlCommand cmd1 = new SqlCommand("UPDATE  ChannelMaster SET  ChannelName = @ChannelName, ChannelType = @ChannelType,   ChannelType = @ChannelType ,  ChannelEthnicity = @,  ChannelLanguage = @ ,  ChannelDescription =@ChannelDescription,  ChannelHttpsLink = @ChannelHttpsLink     where  CID =@CID", conn);
                cmd1.Parameters.AddWithValue("@ChannelName", txtChannelName.Text);
                cmd1.Parameters.AddWithValue("@ChannelType", DropDownList2.SelectedValue.ToString());
                cmd1.Parameters.AddWithValue("@ChannelPrice", txtPrice.Text);
                cmd1.Parameters.AddWithValue("@ChannelEthnicity", txtEthnicity.Text);
                cmd1.Parameters.AddWithValue("@ChannelLanguage", txtLanguage.Text );
                cmd1.Parameters.AddWithValue("@ChannelDescription", txtDescription.Text);
                cmd1.Parameters.AddWithValue("@ChannelHttpsLink", txtWebsite.Text);
                cmd1.Parameters.AddWithValue("@CID", txtChannelId.Text);

                //    SqlCommand cmd1 = new SqlCommand("UPDATE  ChannelMaster SET  ChannelName = '" + txtChannelName.Text + "', ChannelType = '" + DropDownList2.SelectedValue.ToString() + "', ChannelImage = '" + imagePath + "',ChannelLogo  = '" + image + ",  ChannelPrice = '" + txtPrice.Text + "' ,  ChannelEthnicity = '" + txtEthnicity.Text + "',  ChannelLanguage = '" + txtLanguage.Text + "' ,  ChannelDescription = '" + txtDescription.Text + "',  ChannelHttpsLink = '" + txtWebsite.Text + "'      where  CID ='" + txtChannelId.Text + "'", conn);
                SqlCommand cmd2 = new SqlCommand("UPDATE  ChannelLocation SET  City = '" + txtLocation.Text + "', ZipCodes = '" + txtZip.Text + "'   where CID  ='" + txtChannelId.Text + "'", conn);
                SqlCommand cmd3 = new SqlCommand("UPDATE  ChannelDefinitionDetail SET  HD = '" + value1.ToString() + "', FullHD = '" + value2.ToString() + "',  ThreeD = '" + value3.ToString() + "',  FourK = '" + value4.ToString() + "', ChannelRating = '" + txtRating.Text + "'   where CID  ='" + txtChannelId.Text + "'", conn);
                cmd1.ExecuteNonQuery();
                cmd2.ExecuteNonQuery();
                cmd3.ExecuteNonQuery();

            }



            //try
            //           {
            //               FileUpload1.PostedFile.SaveAs(SaveLocation);

            //           }
            //           catch (Exception ex)
            //           {
            //               lblException.Text = "Error: " + ex.Message;

            //           }



            Response.Write("<script> alert('Updated Successfully')</script>");
            Response.Redirect("~/Admin/ChannelMaster.aspx");
        }

        //else
        //{
        //    lblException.Text = "Please select the image to upload";

        //}
        // }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','EditChannel.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','ddlPackage_SelectedIndexChanged'", conn);
            //cmd.ExecuteNonQuery();
        }
        //finally
        //{
        //    conn.Close(); //
        //}


    }


    protected void btnDelete_Click(object sender, EventArgs e)
    {
        try
        {

            using (SqlConnection conn = new SqlConnection(ctr))
            {
                SqlCommand cmd = new SqlCommand("Delete  From ChannelLocation      where  CID =@Cid", conn);
                cmd.Parameters.AddWithValue("@Cid", txtChannelId.Text);
                SqlCommand cmd1 = new SqlCommand("Delete  From ChannelDefinitionDetail        where  CID =@Cid", conn);
                cmd1.Parameters.AddWithValue("@Cid", txtChannelId.Text);
                SqlCommand cmd2 = new SqlCommand("Delete  From  ChannelMaster      where  CID =@Cid", conn);
                conn.Open();
                cmd2.Parameters.AddWithValue("@Cid", txtChannelId.Text);
                cmd.ExecuteNonQuery();
                cmd1.ExecuteNonQuery();
                cmd2.ExecuteNonQuery();               
            }
            Response.Write("<script> alert('Deleted Successfully')</script>");
            Response.Redirect("~/Admin/ChannelMaster.aspx");

        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','EditInternet.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','ddlPackage_SelectedIndexChanged'", conn);
            //cmd.ExecuteNonQuery();
        }
        //finally
        //{
        //    conn.Close(); //
        //}
    }
}



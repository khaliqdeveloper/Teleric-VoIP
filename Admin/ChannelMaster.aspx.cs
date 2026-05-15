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


public partial class Admin_ChannelMaster : System.Web.UI.Page
{
    //SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    string sqlStr, sqlStr1, sqlStr2 = "";
    int ChannelId;
    bool value1, value2, value3, value4;
    protected void Page_Load(object sender, EventArgs e)
    {
        //conn.Open();
        if (!IsPostBack)
        {
            LoadDataListDetails();
        }
    }

    public void LoadDataListDetails()
    {
        try
        {
            using (SqlConnection conn = new SqlConnection(ctr))
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT * from ChannelMaster a, ChannelLocation b, ChannelDefinitionDetail c where a.CID = b.CID and a.CID = c.CID order by ChannelName ASC", conn);
                DataSet ds = new DataSet();
                conn.Open();
                da.Fill(ds, "ChannelMaster");
                da.Fill(ds, "ChannelLocation");
                da.Fill(ds, "ChannelDefinitionDetail");
                GridView1.DataSource = ds;
                GridView1.DataBind();
            }

        }
        catch (Exception ex)
        {
            //lblException.Visible = true;
            //lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "ChannelMaster.aspx.cs", "LoadDataListDetails");
            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','ChannelMaster.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Page_Load'", conn);
            //cmd.ExecuteNonQuery();
        }
        finally
        {
            //
        }
    }

    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GridView1.PageIndex = e.NewPageIndex;
        LoadDataListDetails();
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
            CheckBox1.Checked = false;
            CheckBox2.Checked = false;
            CheckBox3.Checked = false;
        }


    }
    protected void btnAddAdmin_Click(object sender, EventArgs e)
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

                    int retval = 0;
                    using (SqlConnection conn = new SqlConnection(ctr))
                    {
                        SqlCommand cmd = new SqlCommand("SP_InsertChannelMaster", conn);
                        cmd.CommandType = CommandType.StoredProcedure;
                        cmd.Parameters.AddWithValue("@ChannelName", txtChannelname.Text.Trim());
                        cmd.Parameters.AddWithValue("@ChannelType", DropDownList2.SelectedValue.ToString());
                        cmd.Parameters.AddWithValue("@ChannelImage", image);
                        cmd.Parameters.AddWithValue("@ChannelLogo", imagePath);
                        cmd.Parameters.AddWithValue("@ChannelPrice", txtPrice.Text.ToString());
                        conn.Open();
                        SqlDataReader dr = cmd.ExecuteReader();
                        retval = int.Parse(dr.RecordsAffected.ToString());


                        if (retval != -1)
                        {
                            ChannelId = 0;
                            if (dr.Read())
                            {
                                ChannelId = int.Parse(dr[0].ToString());

                            }
                            dr.Close();

                           // sqlStr1 += "EXEC SP_InsertChannelLocation '" + ChannelId + "','" + txtLocation.Text.Trim() + "','" + txtZip.Text.Trim() + "'";
                            
                            SqlCommand cmd1 = new SqlCommand("SP_InsertChannelLocation", conn);
                            cmd1.CommandType = CommandType.StoredProcedure;
                            cmd1.Parameters.AddWithValue("@CID", ChannelId);
                            cmd1.Parameters.AddWithValue("@City", txtLocation.Text.Trim());
                            cmd1.Parameters.AddWithValue("@ZipCodes", txtZip.Text.Trim()); 
                            cmd1.ExecuteNonQuery();

                            //sqlStr2 += "EXEC SP_InsertChannelDefinitionDetail '" + ChannelId + "', '" + value1.ToString() + "', '" + value2.ToString() + "', '" + value3.ToString() + "', '" + value4.ToString() + "','" + txtRating.Text.Trim() + "'";

                            SqlCommand cmd2 = new SqlCommand("SP_InsertChannelDefinitionDetail", conn);
                            cmd1.CommandType = CommandType.StoredProcedure;
                            cmd1.Parameters.AddWithValue("@CID", ChannelId);
                            cmd1.Parameters.AddWithValue("@HD", value1.ToString());
                            cmd1.Parameters.AddWithValue("@FullHD", value2.ToString());
                            cmd1.Parameters.AddWithValue("@ThreeD", value3.ToString());
                            cmd1.Parameters.AddWithValue("@FourK", value4.ToString());
                            cmd1.Parameters.AddWithValue("@ChannelRating", txtRating.Text.Trim());
                            cmd1.Parameters.AddWithValue("@ChannelEthnicity","");
                            cmd1.Parameters.AddWithValue("@ChannelLanguage","");
                            
                            cmd2.ExecuteNonQuery();

                            try
                            {
                                FileUpload1.PostedFile.SaveAs(SaveLocation);

                            }
                            catch (Exception ex)
                            {
                                lblException.Text = "Error: " + ex.Message;

                            }
                        }



                        Response.Write("<script> alert('Saved Successfully')</script>");
                        // Cancel();
                        txtChannelname.Text = "";
                        txtEthnicity.Text = "";
                        txtLanguage.Text = "";
                        txtLocation.Text = "";
                        txtPrice.Text = "";
                        txtRating.Text = "";
                        txtZip.Text = "";
                        CheckBox1.Checked = false;
                        CheckBox2.Checked = false;
                        CheckBox3.Checked = false;
                        CheckBox4.Checked = false;
                        DropDownList2.SelectedValue = "";
                        txtWebsite.Text = "";
                        txtDescription.Text = "";
                        LoadDataListDetails();

                    }
                }

                else
                {
                    Response.Write("<script> alert('Product already exists')</script>");

                }


            }
        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "ChannelMaster.aspx.cs", "btnAddAdmin_Click");

            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "',ChannelMaster.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Admin_Click'", conn);
            //cmd.ExecuteNonQuery();
        }
        //finally
        //{
        //    conn.Close(); //
        //}
    }
    protected void btnEdit_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/Admin/EditChannel.aspx");
    }
    protected void btnDelete_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/Admin/EditChannel.aspx");
    }
}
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

public partial class EditDeleteChannels : System.Web.UI.Page
{
   // SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    public int intLoginStatus = 10;

    protected void Page_Load(object sender, EventArgs e)
    {
        {
            //conn.Open();
            LoadDataListDetails();

        }
    }


    public void LoadDataListDetails()
    {
        try
        {
            using(SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"].ToString()))
            {
                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter("SELECT Channel_Id, ChannelName, ChannelCategory,HD, imageName FROM TVChannels   ", conn);
                DataSet ds = new DataSet();
                da.Fill(ds, "TVChannels");
                da.Fill(ds, "TVChannel_Packages");
                GridView1.DataSource = ds;
                GridView1.DataBind();
            }
           
        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;

            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "EditDeleteChannels.aspx", "LoadDataListDetails");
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

    protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        try
        {

            //Boolean chk;
           
            int CID = (int)GridView1.DataKeys[e.RowIndex].Value;
            TextBox channelname = (TextBox)GridView1.Rows[e.RowIndex].Cells[2].FindControl("txtChannelname");
            TextBox category = (TextBox)GridView1.Rows[e.RowIndex].Cells[3].FindControl("txtChannelCategory");
         //   CheckBox cb = (CheckBox)GridView1.Rows[e.RowIndex].Cells[4].Controls[0];  
        // Boolean isChecked = ((CheckBox)GridView1.Rows[e.RowIndex].Cells[4].Controls[0]).Checked;

            // bool chk = ((CheckBox)GridView1.Rows[e.RowIndex].Cells[4].Controls[0]).Checked;
                FileUpload Fname = (FileUpload)GridView1.Rows[e.RowIndex].Cells[5].FindControl("FileUpload1");
                //if (cb.Checked == true)
                //{
                //    chk = true;
                //}
                //else
                //{
                //    chk = false;
                //}  
         
            if ((Fname.PostedFile.FileName != null) && (Fname.PostedFile.ContentLength > 0))
            {
                string imagePath = System.IO.Path.GetFileName(Fname.PostedFile.FileName);
                string image = "~\\ImageUpload\\" + imagePath;
                string SaveLocation = Server.MapPath("ImageUpload") + "\\" + imagePath;

                //strSql = "EXEC SP_UpdateTree ";
                //strSql += "'" + Tname.Text.Trim() + "','" + Ttype.Text.Trim() + "',";
                //strSql += "'" + Tage.Text.Trim() + "','" + Tprice.Text.Trim() + "',";
                //strSql += "'" + image + "','" + SaveLocation + "'";

                using(SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"].ToString()))
                {
                    conn.Open();
                    SqlCommand cmd = new SqlCommand("UPDATE TVChannels  SET ChannelName = @ChannelName, ChannelCategory = @ChannelCategory, imageName = @imageName, imagePath = @imagePath WHERE Channel_Id = @CID", conn);
                    cmd.Parameters.AddWithValue("@ChannelName", channelname.Text);
                    cmd.Parameters.AddWithValue("@ChannelCategory", category.Text);
                    cmd.Parameters.AddWithValue("@imageName", image);
                    cmd.Parameters.AddWithValue("@imagePath", SaveLocation);
                    cmd.Parameters.AddWithValue("@CID", CID); 
                    //SqlCommand cmd = new SqlCommand(strSql, conn);
                    cmd.ExecuteNonQuery();

                    try
                    {
                        Fname.PostedFile.SaveAs(SaveLocation);
                        LoadDataListDetails();
                    }
                    catch (Exception ex)
                    {
                        Response.Write("Error: " + ex.Message);
                    }
                }


                lblException.Visible = true;
                lblException.Text = "Channel Details Updated Succesfully";
                Response.Redirect("~/EditDeleteChannels.aspx");
                LoadDataListDetails();
            }



        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;


        }
        finally
        {

        }



    }
    protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        try
        {
            using(SqlConnection conn= new SqlConnection(ConfigurationManager.AppSettings["CONN"].ToString()))
            {
                conn.Open();
                int CId = (int)GridView1.DataKeys[e.RowIndex].Value;
                SqlCommand cmd = new SqlCommand("Delete From  TVChannels where  Channel_Id =" + CId + "", conn);
                cmd.ExecuteNonQuery();
                GridView1.EditIndex = -1;
                LoadDataListDetails();
            }
           
        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;

            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "EditDeleteChannels.aspx", "LoadDataListDetails");
        }
        finally
        {
            //
        }


    }

    protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
    {
        GridView1.EditIndex = e.NewEditIndex;
        LoadDataListDetails();
    }
    protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
        GridView1.EditIndex = -1;
        LoadDataListDetails();
    }



    protected void GridView1_SelectedIndexChanging(object sender, GridViewSelectEventArgs e)
    {

        Label cid = (Label)GridView1.Rows[e.NewSelectedIndex].FindControl("lblcid");
        Label cname = (Label)GridView1.Rows[e.NewSelectedIndex].FindControl("lblcname");
        Label ccategory = (Label)GridView1.Rows[e.NewSelectedIndex].FindControl("lblcategory");
      //  Label imageurl = (Label)GridView1.Rows[e.NewSelectedIndex].FindControl("image");
        Label hd = (Label)GridView1.Rows[e.NewSelectedIndex].FindControl("lblhd");

        Panel1.Visible = true;
        Label7.Text = cid.Text;
        txtChannelname.Text = cname.Text;
        DropDownList2.SelectedItem.Text = ccategory.Text;
       // Image1.ImageUrl = imageurl.Text;
        string chk = hd.Text;
        int result = Convert.ToInt32(chk.ToString());
        if (result == 1)
        {
            CheckBox1.Checked = true;
        }
        else
        { CheckBox1.Checked =  false; }
       
        //txtCrhrs.Text = crhrs.Text;
        //txtTestNos.Text = tests.Text;
        //txtInstructor.Text = instructor.Text;
        //txtCRoom.Text = classroom.Text;
        //txtCRoomLoc.Text = loc.Text;
        //txtCourseDescp.Text = desc.Text;
        //DropDownList1.SelectedItem.Text = certname.Text;
        //txtCertFee.Text = certamount.Text;
        //txtTution.Text = tution.Text;
        //txtBook1.Text = books1.Text;
        //txtBook2.Text = books2.Text;
        //txtBook3.Text = books3.Text;
        //txtBook4.Text = books4.Text;
        //txtBook5.Text = books5.Text;
        //txtTotal.Text = (Convert.ToInt32(tution.Text) + Convert.ToInt32(certamount.Text) + Convert.ToInt32(books1.Text) + Convert.ToInt32(books2.Text) + Convert.ToInt32(books3.Text) + Convert.ToInt32(books4.Text) + Convert.ToInt32(books5.Text)).ToString();

    }







}
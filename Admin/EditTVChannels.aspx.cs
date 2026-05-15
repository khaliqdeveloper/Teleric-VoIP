using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;
using System.IO;

public partial class Admin_EditTVChannelNew : System.Web.UI.Page
{
    string sqlStr, sqlStr1 = "";
    int productId;
    string connection = ConfigurationManager.AppSettings["CONN"];
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadDataListDetails();
        }
    }


    public void LoadDataListDetails()
    {
        using (SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
        {
            conn.Open();
            try
            {
                SqlCommand cmd = new SqlCommand("GetTvChannels", conn);
                cmd.CommandType = CommandType.StoredProcedure;
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataSet ds = new DataSet();
                da.Fill(ds);
                GridView1.DataSource = ds;
                GridView1.DataBind();
            }
            catch (Exception ex)
            {
                SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','TreeList.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Page_Load'", conn);
                cmd.ExecuteNonQuery();
            }
            finally
            {
                //
            }
        }
    }

    protected void lkAddNew_Click(object sender, EventArgs e)
    {
        lblTVChannelnew.Visible = true;
        lblTVChannelEdit.Visible = false;
        lblTVChannel.Visible = false;
        lkAddNew.Visible = false;
        pnaddnew.Visible = true;
        lkCancel.Visible = true;
        pnlist.Visible = false;
        btnUpdateChannel.Visible = false;
        imgChannelImage.ImageUrl = "";
        btnAddChannel.Visible = true;

       // TVChannel.Visible = false;
       //  TVChannelnew.Visible = true;
        ClearDetails();
        BindCategories();
    }

    protected void lkCancel_Click(object sender, EventArgs e)
    {
        lblTVChannelnew.Visible = false;
        lblTVChannelEdit.Visible = false;
        lblTVChannel.Visible = true;
        lkAddNew.Visible = true;
        pnlist.Visible = true;
        lkCancel.Visible = false;
        pnaddnew.Visible = false;
       // TVChannel.Visible = true;
       // TVChannelnew.Visible = false;
        ClearDetails();       
    }

    protected void btnAddChannel_Click(object sender, EventArgs e)
    {
        using (SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
        {
            conn.Open();
            try
            {
                //creating variables to store form values
                string channelName = txtChannelName.Text.ToString();
                int? categoryId = null;                
                categoryId = ddcategory.SelectedIndex > 0 ? int.Parse(ddcategory.SelectedValue.ToString()) : categoryId;
                bool hd =  int.Parse(rbl_HD.SelectedValue)!=0;
                bool featuring = int.Parse(rbl_Featuring.SelectedValue) != 0; 
                bool bonusChannel = int.Parse(rbl_bonus.SelectedValue) != 0;  
                bool standAlone = int.Parse(rbl_Standalone.SelectedValue) != 0;  
                string imageName = "";
                string imagePath = "";
                string fileuploadstatus = "";
                string price = txtPrice.Text.ToString();

                //saving image
                SaveChannelImage(out fileuploadstatus, out imageName, out imagePath);

                SqlCommand cmd = new SqlCommand("CreateTVChannel", conn);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@Name", channelName);
                cmd.Parameters.AddWithValue("@TvChannelCategoryId", categoryId);
                cmd.Parameters.AddWithValue("@HD", hd);
                cmd.Parameters.AddWithValue("@Featuring", featuring);
                cmd.Parameters.AddWithValue("@BonusChannel", bonusChannel);
                cmd.Parameters.AddWithValue("@StandAlone", standAlone);
                cmd.Parameters.AddWithValue("@ImageName", imageName);
                cmd.Parameters.AddWithValue("@ImagePath", imagePath);
                cmd.Parameters.AddWithValue("@Price", price);
                cmd.ExecuteNonQuery();
                Response.Write("<script> alert('TV Channel Created Successfully')</script>");
                LoadDataListDetails();
                lkAddNew.Visible = true;
                pnlist.Visible = true;
                lkCancel.Visible = false;
                pnaddnew.Visible = false;
                lblTVChannelnew.Visible = false;
                lblTVChannelEdit.Visible = false;
                lblTVChannel.Visible = true;
            }
            catch (Exception ex)
            {
                lblException.Visible = true;
                lblException.Text = "ERROR :" + ex.Message;
                ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "EditTVChannels.aspx", "btnAddChannel_Click"); ;
            }
            finally
            {
                conn.Close(); //
            }
        }
    }
  
    private void SaveChannelImage(out string _message, out string _filename, out string _filepath)
    {
        _message = "";
        _filename = "";
        _filepath = "";
        try
        {
            if (fupImage.HasFile)
            {
                _filename = fupImage.FileName;
                string path = Server.MapPath(@"~\ImageUpload\") + fupImage.FileName;
                _filepath = @"~\ImageUpload\"+ fupImage.FileName;
                if (File.Exists(_filepath))
                {
                    _message = "File Already Exist.!";
                    return;
                }
                fupImage.SaveAs(path);
                _message = "File Uploaded: " + fupImage.FileName;
            }
            else
            {
                _message = "No File Uploaded.";
            }
        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "EditTVChannels.aspx", "SaveChannelImage"); ;
        }

    }
    private void ClearDetails()
    {
        txtChannelName.Text = string.Empty;
        ddcategory.ClearSelection();
        rbl_HD.ClearSelection();
        rbl_Featuring.ClearSelection();
        rbl_bonus.ClearSelection();
        rbl_Standalone.ClearSelection();
        txtPrice.Text = string.Empty;       
    }

    protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        Label id = GridView1.Rows[e.RowIndex].FindControl("lbl_ChannelId") as Label;
        int channelid = Convert.ToInt32(id.Text);
        using (SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
        {
            conn.Open();
            try
            {
                SqlCommand cmd = new SqlCommand("DELETE FROM TVChannelsNew WHERE ID=@ChannelId", conn);
                cmd.Parameters.AddWithValue("@ChannelId", channelid);
                cmd.ExecuteNonQuery();
                //Setting the EditIndex property to -1 to cancel the Edit mode in Gridview  
                GridView1.EditIndex = -1;
                Response.Write("<script> alert('Channel Deleted Successfully')</script>");
                //Call ShowData method for displaying updated data  
                LoadDataListDetails();
            }
            catch (Exception ex)
            {
                SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','TreeList.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Page_Load'", conn);
                cmd.ExecuteNonQuery();
            }
            finally
            {
                //
            }
        }
    }



    private void BindCategories()
    {
        using (SqlConnection con = new SqlConnection(connection))
        {
            con.Open();
            SqlCommand cmd = new SqlCommand("select ID,Name from TVChannelCategory order by Name", con);
            SqlDataAdapter adp = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            adp.Fill(ds);
            ddcategory.DataSource = ds;
            ddcategory.DataValueField = "ID";
            ddcategory.DataTextField = "Name";
            ddcategory.DataBind();
            ddcategory.Items.Insert(0, new ListItem("Select", "0"));
        }
        //select ID,Name from TVChannelCategory order by Name 
    }



    protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
    {
       switch( e.CommandName)
        {
            case "EditChannel":
                int channelId = int.Parse(e.CommandArgument.ToString());
                ViewState["channelId"] = channelId;
                ClearDetails();
                PrepareEditForm(channelId);
                break;

        }
    }
    private void PrepareEditForm(int channelId)
    {        
        using (SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
        {
            conn.Open();
            try
            {
                lkAddNew.Visible = false;
                pnaddnew.Visible = true;
                lkCancel.Visible = true;
                pnlist.Visible = false;
                btnUpdateChannel.Visible = true;
                btnAddChannel.Visible = false;
                lblTVChannelnew.Visible = false;
                lblTVChannelEdit.Visible = true;
                lblTVChannel.Visible = false;
                BindCategories();

                SqlCommand cmd = new SqlCommand("GetTvChannels", conn);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@ChannelId", channelId);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataSet ds = new DataSet();
                da.Fill(ds);
                string channelname = ds.Tables[0].Rows[0]["ChannelName"].ToString(); 
                string CategoryId = ds.Tables[0].Rows[0]["CategoryId"].ToString(); 
                
                bool? HD = null;
                HD = ds.Tables[0].Rows[0]["HD"] !=null?Convert.ToBoolean(ds.Tables[0].Rows[0]["HD"]): HD;

                bool? Featuring = null;
                Featuring = ds.Tables[0].Rows[0]["Featuring"] != null ? Convert.ToBoolean(ds.Tables[0].Rows[0]["Featuring"]) : false;

                bool? BonusChannel = null;
                BonusChannel = ds.Tables[0].Rows[0]["BonusChannel"] != null ? Convert.ToBoolean(ds.Tables[0].Rows[0]["BonusChannel"]) : false;

                bool? Standalone = null;
                Standalone = ds.Tables[0].Rows[0]["Standalone"] != null ? Convert.ToBoolean(ds.Tables[0].Rows[0]["Standalone"]) : false;

                string ImagePath = ds.Tables[0].Rows[0]["ImagePath"].ToString();
                string ImageName = ds.Tables[0].Rows[0]["ImageName"].ToString();
                ViewState["ImageName"] = ImageName;
                string Price = ds.Tables[0].Rows[0]["Price"].ToString();

                txtChannelName.Text = channelname;
                ddcategory.SelectedValue = CategoryId;
                rbl_HD.SelectedValue = (HD.HasValue && HD.Value )? "1" : "0";
                rbl_Featuring.SelectedValue =  (Featuring.HasValue && Featuring.Value) ? "1" : "0";
                rbl_bonus.SelectedValue = (BonusChannel.HasValue && BonusChannel.Value) ? "1" : "0";
                rbl_Standalone.SelectedValue = (Standalone.HasValue && Standalone.Value) ? "1" : "0";
                txtPrice.Text = Price;
                imgChannelImage.ImageUrl = ImagePath;
                

            }
            catch (Exception ex)
            {
                SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','TreeList.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Page_Load'", conn);
                cmd.ExecuteNonQuery();
            }
            finally
            {
                //
            }
        }
    }

    protected void btnUpdateChannel_Click(object sender, EventArgs e)
    {
        using (SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
        {
            conn.Open();
            try
            {
                //creating variables to store form values
                int channelId = int.Parse(ViewState["channelId"].ToString());
                string channelName = txtChannelName.Text.ToString();
                int? categoryId = null;
                categoryId = ddcategory.SelectedIndex > 0 ? int.Parse(ddcategory.SelectedValue.ToString()) : categoryId;
                bool hd = int.Parse(rbl_HD.SelectedValue) != 0;
                bool featuring = int.Parse(rbl_Featuring.SelectedValue) != 0;
                bool bonusChannel = int.Parse(rbl_bonus.SelectedValue) != 0;
                bool standAlone = int.Parse(rbl_Standalone.SelectedValue) != 0;
                string imageName = "";
                string imagePath = "";

                string oldimage = "";
                oldimage = ViewState["ImageName"] != null ? ViewState["ImageName"].ToString() : oldimage;
                string fileuploadstatus = "";
                string price = txtPrice.Text.ToString();

                string newimage = "";
                if(fupImage.HasFile)
                    newimage = fupImage.FileName;

                if (fupImage.HasFile && oldimage != newimage)
                SaveChannelImage(out fileuploadstatus, out imageName, out imagePath);

                SqlCommand cmd = new SqlCommand("UpdateTVChannel", conn);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@TVChannelId", channelId);
                cmd.Parameters.AddWithValue("@Name", channelName);
                cmd.Parameters.AddWithValue("@TvChannelCategoryId", categoryId);
                cmd.Parameters.AddWithValue("@HD", hd);
                cmd.Parameters.AddWithValue("@Featuring", featuring);
                cmd.Parameters.AddWithValue("@BonusChannel", bonusChannel);
                cmd.Parameters.AddWithValue("@StandAlone", standAlone);
                cmd.Parameters.AddWithValue("@ImageName", string.IsNullOrEmpty(imageName)?null:imageName);
                cmd.Parameters.AddWithValue("@ImagePath", string.IsNullOrEmpty(imagePath) ? null : imagePath);
                cmd.Parameters.AddWithValue("@Price", price);
                cmd.ExecuteNonQuery();
                Response.Write("<script> alert('TV Channel Updated Successfully')</script>");
                LoadDataListDetails();
                lkAddNew.Visible = true;
                pnlist.Visible = true;
                lkCancel.Visible = false;
                pnaddnew.Visible = false;
                lblTVChannelnew.Visible = false;
                lblTVChannelEdit.Visible = false;
                lblTVChannel.Visible = true;

                ViewState["channelId"] = null;
                ViewState["ImageName"] = null;
                // TVChannel.Visible = true;
                //TVChannelnew.Visible = false;
            }
            catch (Exception ex)
            {
                lblException.Visible = true;
                lblException.Text = "ERROR :" + ex.Message;
                ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "EditTVChannels.aspx", "btnAddChannel_Click"); ;
            }
            finally
            {
                conn.Close(); //
            }
        }
    }
}
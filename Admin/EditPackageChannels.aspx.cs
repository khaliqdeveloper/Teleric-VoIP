using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;
using System.IO;

public partial class Admin_EditPackageChannels : System.Web.UI.Page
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
                SqlCommand cmd = new SqlCommand("GetPackageChannelsMapping", conn);
                cmd.CommandType = CommandType.StoredProcedure;
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataSet ds = new DataSet();
                da.Fill(ds);
                //GridView1.AutoGenerateColumns = true;
                //GridView1.AutoGenerateEditButton = true;
                
                GridView1.DataSource = ds;
                GridView1.DataBind();
            }
            catch (Exception ex)
            {
                SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','EditPackageChannels.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Page_Load'", conn);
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
      
        lblPackageChannels.Visible = false;
 
 
        pnlist.Visible = false;
     

    }

    protected void lkCancel_Click(object sender, EventArgs e)
    {
        lblPackageChannels.Visible = true;
    
        pnlist.Visible = true;
  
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

    protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {

        //Finding the controls from Gridview for the row which is going to update  
        Label id = GridView1.Rows[e.RowIndex].FindControl("lbl_Id") as Label;
        CheckBox echeck_Economy = GridView1.Rows[e.RowIndex].FindControl("echeck_Economy") as CheckBox;
        CheckBox echeck_Popular = GridView1.Rows[e.RowIndex].FindControl("echeck_Popular") as CheckBox;
        CheckBox echeck_Premier = GridView1.Rows[e.RowIndex].FindControl("echeck_Premier") as CheckBox;
        int channelId = int.Parse(id.Text);
        bool isEconomy = echeck_Economy.Checked;
        bool isPopular = echeck_Popular.Checked;
        bool isPremier = echeck_Premier.Checked;

        using (SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
        {
            conn.Open();
            try
            {
                SqlCommand cmd = new SqlCommand("InsertUpdatePackageChannelsMapping", conn);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@channelId", channelId);
                cmd.Parameters.AddWithValue("@isEconomy", isEconomy);
                cmd.Parameters.AddWithValue("@isPopular", isPopular);
                cmd.Parameters.AddWithValue("@isPremier", isPremier);
                cmd.ExecuteNonQuery();
                //Setting the EditIndex property to -1 to cancel the Edit mode in Gridview  
                GridView1.EditIndex = -1;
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
}
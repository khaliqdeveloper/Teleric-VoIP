using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;

public partial class Admin_EditTVPackages : System.Web.UI.Page
{
    string sqlStr, sqlStr1 = "";
    int productId;
    protected void Page_Load(object sender, EventArgs e)
    {
        // conn.Open();
        if (!IsPostBack)
        {
            LoadDataListDetails();
        }

    }
    protected void btnAddAdmin_Click(object sender, EventArgs e)
    {


    }
    protected void btnEdit_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/Admin/EditTVPackagesNew.aspx");
    }
    protected void btnDelete_Click(object sender, EventArgs e)
    {

    }

    public void LoadDataListDetails()
    {
        using (SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
        {
            conn.Open();
            try
            {
               SqlDataAdapter da = new SqlDataAdapter("select Id, Name, Price, CreatedOn from TVPackages", conn);
                DataSet ds = new DataSet();
                da.Fill(ds);
                GridView1.DataSource = ds;
                GridView1.DataBind();
            }
            catch (Exception ex)
            {
                lblException.Visible = true;
                lblException.Text = "ERROR :" + ex.Message;

                SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','EditTVPackagesNew.aspx','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','LoadDataListDetails'", conn);
               cmd.ExecuteNonQuery();
            }
            finally
            {
                //
            }
        }
    }

    protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
    {
        //NewEditIndex property used to determine the index of the row being edited.  
        GridView1.EditIndex = e.NewEditIndex;
        LoadDataListDetails();
    }

    protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        //Finding the controls from Gridview for the row which is going to update  
        Label id = GridView1.Rows[e.RowIndex].FindControl("lbl_PackageId") as Label;
       // TextBox txt_PackageName = GridView1.Rows[e.RowIndex].FindControl("txt_PackageName") as TextBox;      
        TextBox txt_Price = GridView1.Rows[e.RowIndex].FindControl("txt_Price") as TextBox;
        decimal price = new decimal();
        price = string.IsNullOrEmpty(txt_Price.Text) ? price : Convert.ToDecimal(txt_Price.Text);
        using (SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
        {
            conn.Open();
            try
            {                
                SqlCommand cmd = new SqlCommand(@"UPDATE TVPackages
                                                SET 
                                                Price=@Price,
                                                CreatedOn=@CreatedOn
                                                where Id=@Id", conn);
             //   cmd.Parameters.AddWithValue("@Name", txt_PackageName.Text.ToString());
                cmd.Parameters.AddWithValue("@Price", price);
                cmd.Parameters.AddWithValue("@CreatedOn", DateTime.Now);
                cmd.Parameters.AddWithValue("@Id", Convert.ToInt32(id.Text));
                
                cmd.ExecuteNonQuery();
                //Setting the EditIndex property to -1 to cancel the Edit mode in Gridview  
                GridView1.EditIndex = -1;
                //Call ShowData method for displaying updated data  
                LoadDataListDetails();
            }
            catch (Exception ex)
            {
                SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','EditTVPackagesNew.aspx','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','GridView1_RowUpdating'", conn);
                cmd.ExecuteNonQuery();
            }
            finally
            {
                //
            }
        }
    }



    protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
        //Setting the EditIndex property to -1 to cancel the Edit mode in Gridview  
        GridView1.EditIndex = -1;
        LoadDataListDetails();
    }

    protected void lkAddNew_Click(object sender, EventArgs e)
    {
        lkAddNew.Visible = false;
        //pnaddnew.Visible = true;
        lkCancel.Visible = true;
        pnlist.Visible = false;
        lblTVPackages.Visible = false;
        lblTVPackagesnew.Visible = true;
        ClearDetails();
    }

    protected void lkCancel_Click(object sender, EventArgs e)
    {
        lkAddNew.Visible = true;
        pnlist.Visible = true;
        lkCancel.Visible = false;
       // pnaddnew.Visible = false;
        lblTVPackages.Visible = true;
        lblTVPackagesnew.Visible = false;
        ClearDetails();       
    }

    protected void btnAddPackage_Click(object sender, EventArgs e)
    {
        using (SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
        {
            conn.Open();
            try
            {  
                SqlCommand cmd = new SqlCommand("CreateTVPackage", conn);//stored procedure to be created
                cmd.CommandType = CommandType.StoredProcedure;                
                cmd.Parameters.AddWithValue("@Name", txtPackageName.Text.ToString());              
                cmd.Parameters.AddWithValue("@Price", txtPrice.Text.ToString());                
                cmd.Parameters.AddWithValue("@CreatedOn", DateTime.Now.Date);
                cmd.ExecuteNonQuery();
                Response.Write("<script> alert('TV Package Created Successfully')</script>");
                LoadDataListDetails();
                lkAddNew.Visible = true;
                pnlist.Visible = true;
                lkCancel.Visible = false;
               // pnaddnew.Visible = false;
                lblTVPackages.Visible = true;
                lblTVPackagesnew.Visible = false;

            }
            catch (Exception ex)
            {
                lblException.Visible = true;
                lblException.Text = "ERROR :" + ex.Message;
                ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "EditTVPackagesNew.aspx", "ddlPackage_SelectedIndexChanged"); ;
            }
            finally
            {
                conn.Close(); //
            }
        }
    }
    private void ClearDetails()
    {
        txtPackageName.Text = string.Empty;
        
        txtPrice.Text = string.Empty;
       
        lblException.Text = string.Empty;
    }
    //disabled package deletion for now
    //protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
    //{
    //    Label id = GridView1.Rows[e.RowIndex].FindControl("lbl_PackageId") as Label;
    //    int packageid = Convert.ToInt32(id.Text);
    //    using (SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
    //    {
    //        conn.Open();
    //        try
    //        {
    //            SqlCommand cmd = new SqlCommand("delete from packages where PackageId=@PackageId", conn);
    //            cmd.Parameters.AddWithValue("@PackageId", packageid);
    //            cmd.ExecuteNonQuery();
    //            //Setting the EditIndex property to -1 to cancel the Edit mode in Gridview  
    //            GridView1.EditIndex = -1;
    //            Response.Write("<script> alert('TV Package Deleted Successfully')</script>");
    //            //Call ShowData method for displaying updated data  
    //            LoadDataListDetails();
    //        }
    //        catch (Exception ex)
    //        {
    //            //lblException.Visible = true;
    //            //lblException.Text = "ERROR :" + ex.Message;

    //            SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','EditTVPackagesNew.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','GridView1_RowDeleting'", conn);
    //            cmd.ExecuteNonQuery();
    //        }
    //        finally
    //        {
    //            //
    //        }
    //    }
    //}
}
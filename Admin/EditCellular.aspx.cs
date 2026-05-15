using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;

public partial class Admin_EditCellular : System.Web.UI.Page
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
        Response.Redirect("~/Admin/EditCellular.aspx");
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
                SqlDataAdapter da = new SqlDataAdapter("SELECT PackageId,PackageType,PackageDetail,PackageName,Periodicity,Price FROM Packages where PackageType ='Cellular'", conn);
                DataSet ds = new DataSet();
                da.Fill(ds);
                GridView1.DataSource = ds;
                GridView1.DataBind();
            }
            catch (Exception ex)
            {
                //lblException.Visible = true;
                //lblException.Text = "ERROR :" + ex.Message;

                SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','EditCellular.aspx','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','LoadDataListDetails'", conn);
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
        TextBox txt_PackageName = GridView1.Rows[e.RowIndex].FindControl("txt_PackageName") as TextBox;
        TextBox txt_Periodicity = GridView1.Rows[e.RowIndex].FindControl("txt_Periodicity") as TextBox;
        TextBox txt_Price = GridView1.Rows[e.RowIndex].FindControl("txt_Price") as TextBox;
        TextBox txt_PackageDetail = GridView1.Rows[e.RowIndex].FindControl("txt_PackageDetail") as TextBox;
        using (SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
        {
            conn.Open();
            try
            {
                //SqlCommand cmd = new SqlCommand("Update Packages set PackageName='" + txt_PackageName.Text + "', PackageDetail='" + txt_PackageDetail.Text + "',Periodicity='" + txt_Periodicity.Text + "',Price='" + txt_Price.Text + "' where PackageId=" + Convert.ToInt32(id.Text), conn);
                SqlCommand cmd = new SqlCommand(@"Update Packages 
                set PackageName=@packagename, 
                PackageDetail=@packagedetail,
                Periodicity=@periodicity,
                Price=@price 
                where PackageId=@packageid", conn);
                cmd.Parameters.AddWithValue("@packagename", txt_PackageName.Text.ToString());
                cmd.Parameters.AddWithValue("@packagedetail", txt_PackageDetail.Text);                
                cmd.Parameters.AddWithValue("@periodicity", txt_Periodicity.Text);
                cmd.Parameters.AddWithValue("@price", txt_Price.Text);
                cmd.Parameters.AddWithValue("@packageid", Convert.ToInt32(id.Text));
                cmd.ExecuteNonQuery();
                //Setting the EditIndex property to -1 to cancel the Edit mode in Gridview  
                GridView1.EditIndex = -1;
                //Call ShowData method for displaying updated data  
                LoadDataListDetails();
            }
            catch (Exception ex)
            {
                SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','EditCellular.aspx','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','GridView1_RowUpdating'", conn);
                cmd.ExecuteNonQuery();
            }
            finally
            {
                //
            }
        }

        //con = new SqlConnection(cs);
        //con.Open();
        ////updating the record  
        //SqlCommand cmd = new SqlCommand("Update Packages set PackageName='" + txt_PackageName.Text + "',Periodicity='" + txt_Periodicity.Text + "',Price='" + txt_Price.Text "' where ID=" + Convert.ToInt32(id.Text), con);
        //cmd.ExecuteNonQuery();
        //con.Close();

       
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
        pnaddnew.Visible = true;
        lkCancel.Visible = true;
        pnlist.Visible = false;
        lblCellular.Visible = false;
        lblCellularnew.Visible = true;
        ClearDetails();
    }

    protected void lkCancel_Click(object sender, EventArgs e)
    {
        lkAddNew.Visible = true;
        pnlist.Visible = true;
        lkCancel.Visible = false;
        pnaddnew.Visible = false;
        lblCellular.Visible = true;
        lblCellularnew.Visible = false;
        ClearDetails();       
    }

    protected void btnAddPackage_Click(object sender, EventArgs e)
    {
        using (SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
        {
            conn.Open();
            try
            {  
                SqlCommand cmd = new SqlCommand("SP_InsertPackageDetails", conn);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@PackageType", "Cellular");
                cmd.Parameters.AddWithValue("@PackageName", txtPackageName.Text.ToString());
                cmd.Parameters.AddWithValue("@Periodicity", txtPeriodicity.Text.ToString());
                cmd.Parameters.AddWithValue("@Price", txtPrice.Text.ToString());
                cmd.Parameters.AddWithValue("@Active", false);
                cmd.Parameters.AddWithValue("@AdminId", null);
                cmd.Parameters.AddWithValue("@CreatedBy", txtCreatedBy.Text.ToString());
                cmd.Parameters.AddWithValue("@PackageDetail", txtPackageDetail.Text.ToString());
                cmd.Parameters.AddWithValue("@ComboPrice", txtComboPrice.Text.ToString());
                cmd.Parameters.AddWithValue("@CreatedDate", DateTime.Now.Date);
                cmd.ExecuteNonQuery();
                Response.Write("<script> alert('Cellular Package Created Successfully')</script>");
                LoadDataListDetails();
                lkAddNew.Visible = true;
                pnlist.Visible = true;
                lkCancel.Visible = false;
                pnaddnew.Visible = false;
                lblCellular.Visible = true;
                lblCellularnew.Visible = false;

            }
            catch (Exception ex)
            {
                lblException.Visible = true;
                lblException.Text = "ERROR :" + ex.Message;
                ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "EditCellular.aspx", "ddlPackage_SelectedIndexChanged"); ;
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
        txtPackageDetail.Text = string.Empty;
        txtPrice.Text = string.Empty;
        txtComboPrice.Text = string.Empty;
        txtCreatedBy.Text = string.Empty;
        txtPeriodicity.Text = string.Empty;
        lblException.Text = string.Empty;
    }

    protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        Label id = GridView1.Rows[e.RowIndex].FindControl("lbl_PackageId") as Label;
        int packageid = Convert.ToInt32(id.Text);
        using (SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
        {
            conn.Open();
            try
            {
                SqlCommand cmd = new SqlCommand("delete from packages where PackageId=@PackageId", conn);
                cmd.Parameters.AddWithValue("@PackageId", packageid);
                cmd.ExecuteNonQuery();
                //Setting the EditIndex property to -1 to cancel the Edit mode in Gridview  
                GridView1.EditIndex = -1;
                Response.Write("<script> alert('Cellular Package Deleted Successfully')</script>");
                //Call ShowData method for displaying updated data  
                LoadDataListDetails();
            }
            catch (Exception ex)
            {
                //lblException.Visible = true;
                //lblException.Text = "ERROR :" + ex.Message;

                SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','EditCellular.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','GridView1_RowDeleting'", conn);
                cmd.ExecuteNonQuery();
            }
            finally
            {
                //
            }
        }
    }
}
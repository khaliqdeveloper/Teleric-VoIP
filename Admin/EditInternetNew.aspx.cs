using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;

public partial class Admin_EditInternetNew : System.Web.UI.Page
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
        //using (SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
        //{
        //    conn.Open();
        //    try
        //    {
        //        {
        //            int retval = 0;
        //            sqlStr = "EXEC SP_InsertProductInternet'" + txtProductName.Text.Trim() + "', '" + txtSpeed.Text.Trim() + "','" + txtPrice.Text.Trim() + "'";

        //            SqlCommand cmd = new SqlCommand("SP_InsertProductInternet", conn);
        //            cmd.CommandType = CommandType.StoredProcedure;
        //            cmd.Parameters.AddWithValue("@Internet", txtProductName.Text.Trim());
        //            cmd.Parameters.AddWithValue("@Speed", txtSpeed.Text.ToString());
        //            cmd.Parameters.AddWithValue("@Price", txtPrice.Text);

        //            SqlDataReader dr = cmd.ExecuteReader();
        //            retval = int.Parse(dr.RecordsAffected.ToString());


        //            if (retval != -1)
        //            {
        //                productId = 0;
        //                if (dr.Read())
        //                {
        //                    productId = int.Parse(dr[0].ToString());

        //                }
        //                dr.Close();

        //                sqlStr1 += "EXEC SP_InsertInternetDesc '" + productId + "','" + txtDesc1.Text.Trim() + "','" + txtDesc2.Text.Trim() + "','" + txtDesc3.Text.Trim() + "','" + txtDesc4.Text.Trim() + "'";
        //                SqlCommand cmd1 = new SqlCommand("SP_InsertInternetDesc", conn);
        //                cmd1.CommandType = CommandType.StoredProcedure;
        //                cmd1.Parameters.AddWithValue("@IntPID", productId);
        //                cmd1.Parameters.AddWithValue("@Description1", txtDesc1.Text.ToString());
        //                cmd1.Parameters.AddWithValue("@Description2", txtDesc2.Text);
        //                cmd1.Parameters.AddWithValue("@Description3", txtDesc3.Text);
        //                cmd1.Parameters.AddWithValue("@Description4", txtDesc4.Text);


        //                cmd1.ExecuteNonQuery();

        //                Response.Write("<script> alert('Saved Successfully')</script>");
        //                // Cancel();
        //                txtProductName.Text = "";
        //                txtSpeed.Text = "";
        //                txtPrice.Text = "";
        //                txtDesc1.Text = "";
        //                txtDesc2.Text = "";
        //                txtDesc3.Text = "";
        //                txtDesc4.Text = "";

        //            }

        //            else
        //            {
        //                Response.Write("<script> alert('Product already exists')</script>");

        //            }


        //        }

        //    }


        //    catch (Exception ex)
        //    {
        //        lblException.Visible = true;
        //        lblException.Text = "ERROR :" + ex.Message;


        //        ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "Internet.aspx", "ddlPackage_SelectedIndexChanged"); ;
        //    }
        //    finally
        //    {
        //        conn.Close(); //
        //    }
        //}

    }
    protected void btnEdit_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/Admin/EditInternet.aspx");
    }
    protected void btnDelete_Click(object sender, EventArgs e)
    {
        //txtProductName.Text = "";
        //txtSpeed.Text = "";
        //txtPrice.Text = "";
        //txtDesc1.Text = "";
        //txtDesc2.Text = "";
        //txtDesc3.Text = "";
        //txtDesc4.Text = "";
        //Response.Redirect("~/Admin/EditInternet.aspx");
    }

    public void LoadDataListDetails()
    {
        using (SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
        {
            conn.Open();
            try
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT PackageId,PackageType,PackageDetail,PackageName,Periodicity,Price FROM Packages where PackageType ='Internet'", conn);
                DataSet ds = new DataSet();
                da.Fill(ds);
                GridView1.DataSource = ds;
                GridView1.DataBind();
            }
            catch (Exception ex)
            {
                //lblException.Visible = true;
                //lblException.Text = "ERROR :" + ex.Message;

                SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','TreeList.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Page_Load'", conn);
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
                //SqlDataAdapter da = new SqlDataAdapter("SELECT PackageId,PackageType,PackageName,Periodicity,Price FROM Packages where PackageType ='Internet'", conn);
                //DataSet ds = new DataSet();
                //da.Fill(ds);
                //GridView1.DataSource = ds;
                //GridView1.DataBind();
                //updating the record  
                SqlCommand cmd = new SqlCommand("Update Packages set PackageName='" + txt_PackageName.Text + "', PackageDetail='" + txt_PackageDetail.Text + "',Periodicity='" + txt_Periodicity.Text + "',Price='" + txt_Price.Text + "' where PackageId=" + Convert.ToInt32(id.Text), conn);
                cmd.ExecuteNonQuery();
                //Setting the EditIndex property to -1 to cancel the Edit mode in Gridview  
                GridView1.EditIndex = -1;
                //Call ShowData method for displaying updated data  
                LoadDataListDetails();
            }
            catch (Exception ex)
            {
                //lblException.Visible = true;
                //lblException.Text = "ERROR :" + ex.Message;

                SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','TreeList.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Page_Load'", conn);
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
        lblinternet.Visible = false;
        lblinternetnew.Visible = true;
        ClearDetails();
    }

    protected void lkCancel_Click(object sender, EventArgs e)
    {
        lkAddNew.Visible = true;
        pnlist.Visible = true;
        lkCancel.Visible = false;
        pnaddnew.Visible = false;
        lblinternet.Visible = true;
        lblinternetnew.Visible = false;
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
                cmd.Parameters.AddWithValue("@PackageType", "Internet");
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
                Response.Write("<script> alert('Internet Package Created Successfully')</script>");
                LoadDataListDetails();
                lkAddNew.Visible = true;
                pnlist.Visible = true;
                lkCancel.Visible = false;
                pnaddnew.Visible = false;
                lblinternet.Visible = true;
                lblinternetnew.Visible = false;

            }
            catch (Exception ex)
            {
                lblException.Visible = true;
                lblException.Text = "ERROR :" + ex.Message;
                ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "Internet.aspx", "ddlPackage_SelectedIndexChanged"); ;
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
                Response.Write("<script> alert('Internet Package Deleted Successfully')</script>");
                //Call ShowData method for displaying updated data  
                LoadDataListDetails();
            }
            catch (Exception ex)
            {
                //lblException.Visible = true;
                //lblException.Text = "ERROR :" + ex.Message;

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
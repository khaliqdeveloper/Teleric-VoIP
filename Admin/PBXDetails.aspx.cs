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


public partial class Admin_PBXDetails : System.Web.UI.Page
{
    // SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    protected void Page_Load(object sender, EventArgs e)
    {
        //conn.Open();
        if (!IsPostBack)
        {
            ShowPBXDetails();
    
        }

    }
    protected void btnAddAdmin_Click(object sender, EventArgs e)
    {
        try
        {
            using(SqlConnection conn= new SqlConnection(ctr))
            {

                conn.Open();
                string sqlStr = "INSERT INTO PBXDetails values(@txtpbxSName,@txtManufacturer)";

                SqlCommand cmd = new SqlCommand(sqlStr, conn);
                cmd.Parameters.AddWithValue("@txtpbxSName", txtpbxSName.Text.ToString());
                cmd.Parameters.AddWithValue("@txtManufacturer", txtManufacturer.Text.ToString());

                cmd.ExecuteNonQuery();

                txtpbxSName.Text = "";
                txtManufacturer.Text = "";
                ShowPBXDetails();
                Response.Write("<script> alert('Saved Successfully')</script>");


            }

        }


        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "PBXDetails", "btnAddAdmin_Click");

            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','PBXDetails.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Register_Click'", conn);
            //cmd.ExecuteNonQuery();
        }
        
    }

    protected void btnCancel_Click(object sender, EventArgs e)
    {
        txtpbxSName.Text = "";
        txtManufacturer.Text = "";

    }

    public void ShowPBXDetails()
    {
        try
        {
          using(SqlConnection conn= new SqlConnection(ctr))
            {
                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter("select * from PBXDetails  ", conn);
                DataSet ds = new DataSet();
                da.Fill(ds, "PBXDetails");
                GridView1.DataSource = ds;
                GridView1.DataBind();
                SqlCommand cmd = new SqlCommand("select COUNT(*) from PBXDetails", conn);
                int intCount = int.Parse(cmd.ExecuteScalar().ToString());
                lblRecCount.Text = intCount.ToString();
            }
            

        }
        catch (Exception ex)
        {
            lblException1.Visible = true;
            lblException1.Text = "ERROR :" + ex.Message;


        }
        finally
        {
            // conn.Close(); //
        }

    }
    protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        try
        {
           
            int pid = (int)GridView1.DataKeys[e.RowIndex].Value;
            TextBox sName = (TextBox)GridView1.Rows[e.RowIndex].Cells[1].FindControl("txtSName");
            TextBox manufacturer = (TextBox)GridView1.Rows[e.RowIndex].Cells[2].FindControl("txtmfacturer");



            using(SqlConnection conn= new SqlConnection(ctr))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("UPDATE PBXDetails  SET SoftwareName = @SoftwareName ,Manufacturer = @Manufacturer   WHERE PID = @PID", conn);
                cmd.Parameters.AddWithValue("@SoftwareName", sName.Text);
                cmd.Parameters.AddWithValue("@Manufacturer", manufacturer.Text);
                cmd.Parameters.AddWithValue("@PID", pid);


                //SqlCommand cmd = new SqlCommand(strSql, conn);
                cmd.ExecuteNonQuery();


                lblException.Visible = true;
                lblException.Text = " PBX Details Updated Succesfully";
                Response.Redirect("~/Admin/PBXDetails.aspx");
                ShowPBXDetails();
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
            using(SqlConnection conn= new SqlConnection(ctr))
            {
                conn.Open();
                int pid = (int)GridView1.DataKeys[e.RowIndex].Value;
                SqlCommand cmd = new SqlCommand("Delete From  PBXDetails where  PID =" + pid + "", conn);
                cmd.ExecuteNonQuery();
                GridView1.EditIndex = -1;
                ShowPBXDetails();
            }
            //
        }
        catch (Exception ex)
        {
            lblException1.Visible = true;
            lblException1.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "PBXDetails", "GridView1_RowDeleting");
            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','PBXDetails.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','GridView1_RowDeleting'", conn);
            //cmd.ExecuteNonQuery();
        }
        finally
        {
            //
        }


    }

    protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
    {
        GridView1.EditIndex = e.NewEditIndex;
        ShowPBXDetails();
    }
    protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
        GridView1.EditIndex = -1;
        ShowPBXDetails();
    }
    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GridView1.PageIndex = e.NewPageIndex;
        ShowPBXDetails();
    }

}
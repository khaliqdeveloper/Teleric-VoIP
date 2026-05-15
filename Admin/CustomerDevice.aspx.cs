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

public partial class Admin_CustomerDevice : System.Web.UI.Page
{
    // SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);

    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    protected void Page_Load(object sender, EventArgs e)
    {
        //conn.Open();
        if (!IsPostBack)
        {
            ShowCustomerDevice();
        }

    }
    protected void btnAddAdmin_Click(object sender, EventArgs e)
    {
        try
        {
            //if (conn.State != ConnectionState.Open)
            //{
            //    conn.Open();

            //}

            using (SqlConnection conn = new SqlConnection(ctr))
            {


                string sqlStr = "INSERT INTO CustomerDevice values(@value1,@value2,@value3)";

                SqlCommand cmd = new SqlCommand(sqlStr, conn);
                cmd.Parameters.AddWithValue("@value1", txtHName.Text.Trim());
                cmd.Parameters.AddWithValue("@value2", txtSerialNo.Text.Trim());
                cmd.Parameters.AddWithValue("@value3", txtDate.Text.Trim());
                conn.Open();
                cmd.ExecuteNonQuery();

                txtHName.Text = "";
                txtSerialNo.Text = "";
                txtDate.Text = "";

                Response.Write("<script> alert('Saved Successfully')</script>");


            }

        }


        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "CusotomerDevice.aspx.cs", "btnAddAdmin_Click");

            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','CustomerDevice.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Register_Click'", conn);
            //cmd.ExecuteNonQuery();
        }
        //finally
        //{
        //    conn.Close(); //
        //}
    }

    protected void btnCancel_Click(object sender, EventArgs e)
    {
        txtHName.Text = "";
        txtSerialNo.Text = "";
        txtDate.Text = "";
    }

    public void ShowCustomerDevice()
    {
        try
        {
            //if (conn.State != ConnectionState.Open)
            //{
            //    conn.Open();
            //}
            using(SqlConnection conn= new SqlConnection(ctr))
            {
                SqlDataAdapter da = new SqlDataAdapter("select * from CustomerDevice  ", conn);
                DataSet ds = new DataSet();
                conn.Open();
                da.Fill(ds, "CustomerDevice");
                GridView1.DataSource = ds;
                GridView1.DataBind();
                SqlCommand cmd = new SqlCommand("select COUNT(*) from CustomerDevice", conn);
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
            //if (conn.State != ConnectionState.Open)
            //{
            //    conn.Open();
            //}

            int cdid = (int)GridView1.DataKeys[e.RowIndex].Value;
            TextBox dname = (TextBox)GridView1.Rows[e.RowIndex].Cells[1].FindControl("txtDName");
            TextBox sno = (TextBox)GridView1.Rows[e.RowIndex].Cells[2].FindControl("txtSNo");
            TextBox date = (TextBox)GridView1.Rows[e.RowIndex].Cells[3].FindControl("txtMdate");


            using(SqlConnection conn= new SqlConnection(ctr))
            {
                SqlCommand cmd = new SqlCommand("UPDATE CustomerDevice  SET DeviceName = @DeviceName  ,DeviceSerialNo = @DeviceSerialNo , ManufactureDate= @ManufactureDate  WHERE CDID = @CDID", conn);
                cmd.Parameters.AddWithValue("@DeviceName", dname.Text);
                cmd.Parameters.AddWithValue("@DeviceSerialNo", sno.Text);
                cmd.Parameters.AddWithValue("@ManufactureDate", date.Text);
                cmd.Parameters.AddWithValue("@CDID", cdid);

                //SqlCommand cmd = new SqlCommand(strSql, conn);
                conn.Open();
                cmd.ExecuteNonQuery();


                lblException.Visible = true;
                lblException.Text = " Device Details Updated Succesfully";
                Response.Redirect("~/Admin/CustomerDevice.aspx");
                ShowCustomerDevice();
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
                int cdid = (int)GridView1.DataKeys[e.RowIndex].Value;
                SqlCommand cmd = new SqlCommand("Delete From  CustomerDevice where  CDID =" + cdid + "", conn);
                cmd.ExecuteNonQuery();
                GridView1.EditIndex = -1;
                ShowCustomerDevice();
            }
            
        }
        catch (Exception ex)
        {
            lblException1.Visible = true;
            lblException1.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "CustomerDevice.aspx.cs", "GridView1_RowDeleting");
            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','CustomerDevice.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','GridView1_RowDeleting'", conn);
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
        ShowCustomerDevice();
    }
    protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
        GridView1.EditIndex = -1;
        ShowCustomerDevice();
    }
    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GridView1.PageIndex = e.NewPageIndex;
        ShowCustomerDevice();
    }

}
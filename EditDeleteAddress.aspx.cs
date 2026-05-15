using System;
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
public partial class EditDeleteAddress : System.Web.UI.Page
{
    //SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    protected void Page_Load(object sender, EventArgs e)
    {
        //conn.Open();
        if (!IsPostBack)
        {

            if (Session["AdminId"] == null && Session["loginName"] == null)
            {
                //strAdminId = "null";
                Response.Redirect("~/AdminLogin.aspx");
            }
            else { ViewAddressDetails(); }

        }

    }
    public void ViewAddressDetails()
    {
        try
        {
            //if (conn.State != ConnectionState.Open)
            //{
            //    conn.Open();
            //}
            using (SqlConnection conn = new SqlConnection(ctr))
            {
                SqlDataAdapter da = new SqlDataAdapter("select  id,StructureName,Unit,Street,City,State,Zip from AddressDetails", conn);
                DataSet ds = new DataSet();
                conn.Open();
                da.Fill(ds, "AddressDetails");
                GridView1.DataSource = ds;
                GridView1.DataBind();
                SqlCommand cmd = new SqlCommand("select COUNT(*) from AddressDetails", conn);
                int intCount = int.Parse(cmd.ExecuteScalar().ToString());
                lblRecCount.Text = intCount.ToString();
            }


        }
        catch (Exception ex)
        {
            lblException1.Visible = true;
            lblException1.Text = "ERROR :" + ex.Message;


        }
        //finally
        //{
        //    //conn.Close(); //
        //}

    }

    protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        try
        {



            int AID = (int)GridView1.DataKeys[e.RowIndex].Value;
            TextBox structure = (TextBox)GridView1.Rows[e.RowIndex].Cells[2].FindControl("txtstructname");
            TextBox unit = (TextBox)GridView1.Rows[e.RowIndex].Cells[3].FindControl("txtunit");
            TextBox street = (TextBox)GridView1.Rows[e.RowIndex].Cells[4].FindControl("txtstreet");
            TextBox city = (TextBox)GridView1.Rows[e.RowIndex].Cells[5].FindControl("txtcity");
            TextBox state = (TextBox)GridView1.Rows[e.RowIndex].Cells[6].FindControl("txtstate");
            TextBox zip = (TextBox)GridView1.Rows[e.RowIndex].Cells[7].FindControl("txtzip");
            using (SqlConnection conn = new SqlConnection())
            {
                SqlCommand cmd = new SqlCommand("UPDATE AddressDetails  SET StructureName = @StructureName,Unit = @Unit ,Street = @Street, City = @City,  State = @State, Zip = @Zip  WHERE id =@id", conn);
                cmd.Parameters.AddWithValue("@StructureName", structure.Text.Trim());
                cmd.Parameters.AddWithValue("@Unit", unit.Text.Trim());
                cmd.Parameters.AddWithValue("@Street", street.Text.Trim());
                cmd.Parameters.AddWithValue("@City", city.Text.Trim());
                cmd.Parameters.AddWithValue("@State", state.Text.Trim());
                cmd.Parameters.AddWithValue("@Zip", zip.Text.Trim());
                cmd.Parameters.AddWithValue("@id", AID);
                conn.Open();
                cmd.ExecuteNonQuery();
                GridView1.EditIndex = -1;
                ViewAddressDetails();
                lblException1.Visible = true;
                lblException1.Text = "Updated Successfully";
            }
                
        }
        catch (Exception ex)
        {
            lblException1.Visible = true;
            lblException1.Text = "ERROR :" + ex.Message;


        }
        finally
        {
            //
        }



    }
    protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        try
        {
            //conn.Open();
            int AId = (int)GridView1.DataKeys[e.RowIndex].Value;
            using(SqlConnection conn= new SqlConnection(ctr))
            {
                SqlCommand cmd = new SqlCommand("Delete From  AddressDetails where  id =@id", conn);
                cmd.Parameters.AddWithValue("@id", AId);
                conn.Open();
                cmd.ExecuteNonQuery();
                GridView1.EditIndex = -1;
                ViewAddressDetails();
            }
           
        }
        catch (Exception ex)
        {
            lblException1.Visible = true;
            lblException1.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "EditDeleteAddress.cs.aspx", "GridView1_RowDeleting");
            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','CourseDuration.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','GridView1_RowDeleting'", conn);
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
        ViewAddressDetails();
    }
    protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
        GridView1.EditIndex = -1;
        ViewAddressDetails();
    }

    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GridView1.PageIndex = e.NewPageIndex;
        ViewAddressDetails();
    }
}
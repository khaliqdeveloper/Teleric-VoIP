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
public partial class Admin_EditInternet : System.Web.UI.Page
{
    // SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    string sqlStr, sqlStr1 = "";

    protected void Page_Load(object sender, EventArgs e)
    {
        //conn.Open();
        if (!IsPostBack)
        {
            loadPackageName();
        }
    }


    protected void loadPackageName()
    {
        try
        {
            using (SqlConnection conn = new SqlConnection(ctr))
            {
                SqlDataAdapter da = new SqlDataAdapter("Select distinct Internet from ProductInternet where Internet is not null", conn);
                DataSet ds = new DataSet();
                conn.Open();
                da.Fill(ds);

                ddlPackage.DataTextField = "Internet";
                ddlPackage.DataSource = ds;
                ddlPackage.DataBind();
                ddlPackage.Items.Insert(0, "--Select--");
            }


        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "EditInternet", "");

            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','EditInternet.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "'", conn);
            //cmd.ExecuteNonQuery();
        }
        finally
        {
            //
        }
    }

    protected void ddlPackage_SelectedIndexChanged(object sender, EventArgs e)
    {

        try
        {

            //if (conn.State != ConnectionState.Open)
            //{
            //    conn.Open();
            //}

            using (SqlConnection conn = new SqlConnection(ctr))
            {
                SqlCommand cmd = new SqlCommand("select a.IntPID, a.Speed, a.Price, b.IntPID, b.Description1, b.Description2, b.Description3, b.Description4 from ProductInternet a, InternetDesc b  where a.IntPID=b.IntPID  and    a.Internet =@Internet", conn);
                cmd.Parameters.AddWithValue("@Internet", ddlPackage.SelectedItem.Text.ToString());
                SqlDataReader dr;
                conn.Open();
                dr = cmd.ExecuteReader();
                while (dr.Read())
                {
                    txtPackageId.Text = (dr["IntPID"]).ToString();
                    txtSpeed.Text = (dr["Speed"]).ToString();
                    txtPrice.Text = (dr["Price"]).ToString();
                    txtDesc1.Text = (dr["Description1"]).ToString();
                    txtDesc2.Text = (dr["Description2"]).ToString();
                    txtDesc3.Text = (dr["Description3"]).ToString();
                    txtDesc4.Text = (dr["Description4"]).ToString();

                }
                dr.Close();
            }


        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;

        }

    }
    protected void btnUpdate_Click(object sender, EventArgs e)
    {

        try
        {


            using (SqlConnection conn = new SqlConnection(ctr))
            {
                SqlCommand cmd = new SqlCommand("UPDATE  ProductInternet SET  Speed = @Speed, Price = @Price where  IntPID =@IntPID", conn);
                cmd.Parameters.AddWithValue("@Speed", txtSpeed.Text);
                cmd.Parameters.AddWithValue("@Price", txtPrice.Text);
                cmd.Parameters.AddWithValue("@IntPID", txtPackageId.Text);

                SqlCommand cmd1 = new SqlCommand("UPDATE  InternetDesc SET  Description1 = @Description1, Description2 = @Description2,  Description3 = @Description3,  Description4 = @Description4   where IntPID  =@IntPID", conn);
                cmd1.Parameters.AddWithValue("@Description1", txtDesc1.Text);
                cmd1.Parameters.AddWithValue("@Description2", txtDesc2.Text);
                cmd1.Parameters.AddWithValue("@Description3", txtDesc3.Text);
                cmd1.Parameters.AddWithValue("@Description4", txtDesc4.Text);
                cmd1.Parameters.AddWithValue("@IntPID", txtPackageId.Text);

                cmd.ExecuteNonQuery();
                cmd1.ExecuteNonQuery();
                Response.Write("<script> alert('Updated Successfully')</script>");
                Response.Redirect("~/Admin/Internet.aspx");
            }

        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
          
        }
     

    }
    protected void btnDelete_Click(object sender, EventArgs e)
    {
        try
        {

       using(SqlConnection conn= new SqlConnection(ctr))
            {
                conn.Open();
                SqlCommand cmd1 = new SqlCommand("Delete  From  InternetDesc     where IntPID  ='" + txtPackageId.Text + "'", conn);
                cmd1.Parameters.AddWithValue("@IntPID", txtPackageId.Text);
                SqlCommand cmd = new SqlCommand("Delete  From ProductInternet      where  IntPID ='" + txtPackageId.Text + "'", conn);
                cmd.Parameters.AddWithValue("@IntPID", txtPackageId.Text);
                cmd1.ExecuteNonQuery();
                cmd.ExecuteNonQuery();

                Response.Write("<script> alert('Deleted Successfully')</script>");
                Response.Redirect("~/Admin/Internet.aspx");
            }
            
        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
           
        }
     

    }
}
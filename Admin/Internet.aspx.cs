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

public partial class Admin_Internet : System.Web.UI.Page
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
        using(SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
        {
            conn.Open();
            try
            {
                {
                    int retval = 0;
                    sqlStr = "EXEC SP_InsertProductInternet'" + txtProductName.Text.Trim() + "', '" + txtSpeed.Text.Trim() + "','" + txtPrice.Text.Trim() + "'";

                    SqlCommand cmd = new SqlCommand("SP_InsertProductInternet", conn);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Internet", txtProductName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Speed", txtSpeed.Text.ToString());
                    cmd.Parameters.AddWithValue("@Price", txtPrice.Text);
              
                    SqlDataReader dr = cmd.ExecuteReader();
                    retval = int.Parse(dr.RecordsAffected.ToString());


                    if (retval != -1)
                    {
                        productId = 0;
                        if (dr.Read())
                        {
                            productId = int.Parse(dr[0].ToString());

                        }
                        dr.Close();

                        sqlStr1 += "EXEC SP_InsertInternetDesc '" + productId + "','" + txtDesc1.Text.Trim() + "','" + txtDesc2.Text.Trim() + "','" + txtDesc3.Text.Trim() + "','" + txtDesc4.Text.Trim() + "'";
                        SqlCommand cmd1 = new SqlCommand("SP_InsertInternetDesc", conn);
                        cmd1.CommandType = CommandType.StoredProcedure;
                        cmd1.Parameters.AddWithValue("@IntPID", productId);
                        cmd1.Parameters.AddWithValue("@Description1", txtDesc1.Text.ToString());
                        cmd1.Parameters.AddWithValue("@Description2", txtDesc2.Text);
                        cmd1.Parameters.AddWithValue("@Description3", txtDesc3.Text);
                        cmd1.Parameters.AddWithValue("@Description4", txtDesc4.Text);
                       

                        cmd1.ExecuteNonQuery();

                        Response.Write("<script> alert('Saved Successfully')</script>");
                        // Cancel();
                        txtProductName.Text = "";
                        txtSpeed.Text = "";
                        txtPrice.Text = "";
                        txtDesc1.Text = "";
                        txtDesc2.Text = "";
                        txtDesc3.Text = "";
                        txtDesc4.Text = "";

                    }

                    else
                    {
                        Response.Write("<script> alert('Product already exists')</script>");

                    }


                }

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
    protected void btnEdit_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/Admin/EditInternet.aspx");
    }
    protected void btnDelete_Click(object sender, EventArgs e)
    {
        txtProductName.Text = "";
        txtSpeed.Text = "";
        txtPrice.Text = "";
        txtDesc1.Text = "";
        txtDesc2.Text = "";
        txtDesc3.Text = "";
        txtDesc4.Text = "";
        Response.Redirect("~/Admin/EditInternet.aspx");
    }

   public void LoadDataListDetails()
    {
        using (SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
        {
            conn.Open();
            try
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT * from ProductInternet a, InternetDesc b where a.IntPID = b.IntPID", conn);
                DataSet ds = new DataSet();
                da.Fill(ds, "ProductInternet");
                da.Fill(ds, "InternetDesc");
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
}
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


public partial class Admin_HomeAutomationMaster : System.Web.UI.Page
{
    
    string sqlStr, sqlStr1, sqlStr2 = "";
    int HomeID;
    protected void Page_Load(object sender, EventArgs e)
    {
      //  conn.Open();
        if (!IsPostBack)
        {
          
        }
    }
    protected void btnAddAdmin_Click(object sender, EventArgs e)
    {
        using(SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
        {
            try
            {
                if (conn.State != ConnectionState.Open)
                {
                    conn.Open();

                }
                {
                    int retval = 0;
                    sqlStr = "EXEC SP_InsertHomeAutomationMaster '" + txtProductName.Text.Trim() + "', '" + txtDevice1.Text.Trim() + "','" + txtPrice1.Text.Trim() + "'," +
                        "'" + txtDevice2.Text.Trim() + "','" + txtPrice2.Text.Trim() + "','" + txtDevice3.Text.Trim() + "','" + txtPrice3.Text.Trim() + "','" + txtDevice4.Text.Trim() + "','" + txtPrice4.Text.Trim() + "','" + txtDevice5.Text.Trim() + "', '" + txtPrice5.Text.Trim() + "'";

                    SqlCommand cmd = new SqlCommand("SP_InsertHomeAutomationMaster", conn);
                    cmd.Parameters.AddWithValue("@ProductName", txtProductName.Text);
                    cmd.Parameters.AddWithValue("@Device1", txtDevice1.Text.ToString());
                    cmd.Parameters.AddWithValue("@Device1Price", txtPrice1.Text);
                    cmd.Parameters.AddWithValue("@Device2", txtDevice2.Text.ToString());
                    cmd.Parameters.AddWithValue("@Device2Price", txtPrice2.Text);
                    cmd.Parameters.AddWithValue("@Device3", txtDevice3.Text);
                    cmd.Parameters.AddWithValue("@Device3Price", txtPrice3.Text);
                    cmd.Parameters.AddWithValue("@Device4", txtDevice4.Text);
                    cmd.Parameters.AddWithValue("@Device4Price", txtPrice4.Text);
                    cmd.Parameters.AddWithValue("@Device5", txtDevice5.Text);
                    cmd.Parameters.AddWithValue("@Device5Price", txtPrice5.Text);
                    cmd.CommandType = CommandType.StoredProcedure;
                    SqlDataReader dr = cmd.ExecuteReader();
                    retval = int.Parse(dr.RecordsAffected.ToString());


                    if (retval != -1)
                    {
                        HomeID = 0;
                        if (dr.Read())
                        {
                            HomeID = int.Parse(dr[0].ToString());

                        }
                        dr.Close();


                        sqlStr1 += "SP_InsertHomeAutomationDesc '" + HomeID + "','" + txtdesc1.Text.Trim() + "','" + txtdesc2.Text.Trim() + "','" + txtdesc3.Text.Trim() + "','" + txtdesc4.Text.Trim() + "','" + txtdesc5.Text.Trim() + "'";
                        SqlCommand cmd1 = new SqlCommand("SP_InsertHomeAutomationDesc", conn);
                        cmd1.CommandType = CommandType.StoredProcedure;
                        cmd1.Parameters.AddWithValue("@HID", HomeID);
                        cmd1.Parameters.AddWithValue("@Description1", txtdesc1.Text.ToString());
                        cmd1.Parameters.AddWithValue("@Description2", txtdesc2.Text);
                        cmd1.Parameters.AddWithValue("@Description3", txtdesc3.Text.ToString());
                        cmd1.Parameters.AddWithValue("@Description4", txtdesc4.Text);
                        cmd1.Parameters.AddWithValue("@Description5", txtdesc5.Text);
                        cmd1.ExecuteNonQuery();



                        Response.Write("<script> alert('Saved Successfully')</script>");
                        // Cancel();

                        txtProductName.Text = "";
                        txtDevice1.Text = "";
                        txtPrice1.Text = "";
                        txtDevice2.Text = "";
                        txtPrice2.Text = "";
                        txtDevice3.Text = "";
                        txtPrice3.Text = "";
                        txtDevice4.Text = "";
                        txtPrice4.Text = "";
                        txtDevice5.Text = "";
                        txtPrice5.Text = "";

                        txtdesc1.Text = "";
                        txtdesc2.Text = "";
                        txtdesc3.Text = "";
                        txtdesc4.Text = "";
                        txtdesc5.Text = "";


                    }

                    else
                    {
                        Response.Write("<script> alert('Product Name already exists')</script>");

                    }


                }

            }


            catch (Exception ex)
            {
                lblException.Visible = true;
                lblException.Text = "ERROR :" + ex.Message;

                ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "HomeAutomationMaster.aspx", "ddlPackage_SelectedIndexChanged");
            }
            finally
            {
                conn.Close(); //
            }
        }
     
    }
    protected void btnEdit_Click(object sender, EventArgs e)
    {

    }
    protected void btnDelete_Click(object sender, EventArgs e)
    {

    }
}
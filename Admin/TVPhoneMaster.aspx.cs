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


public partial class Admin_TVPhoneMaster : System.Web.UI.Page
{
    //  SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    string sqlStr, sqlStr1, sqlStr2 = "";
    int TVPhoneId;
    bool value1, value2;
    protected void Page_Load(object sender, EventArgs e)
    {
        //conn.Open();
        if (!IsPostBack)
        {
            LoadDataListDetails();
        }
    }
    public void LoadDataListDetails()
    {
        try
        {
            using (SqlConnection conn = new SqlConnection(ctr))
            {
                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter("SELECT * from TVPhoneMaster a, TVPhoneRateDetail b where a.TVPID = b.TVPID", conn);
                DataSet ds = new DataSet();
                da.Fill(ds, "TVPhoneMaster");
                da.Fill(ds, "TVPhoneRateDetail");

                GridView1.DataSource = ds;
                GridView1.DataBind();
                SqlCommand cmd = new SqlCommand("select COUNT(*) from TVPhoneMaster a, TVPhoneRateDetail b where a.TVPID = b.TVPID", conn);
                int intCount = int.Parse(cmd.ExecuteScalar().ToString());
                lblRecCount.Text = intCount.ToString();
            }


        }
        catch (Exception ex)
        {
            //lblException.Visible = true;
            //lblException.Text = "ERROR :" + ex.Message;

        }
        finally
        {
            //
        }
    }
    protected void CheckBox1_CheckedChanged(object sender, EventArgs e)
    {
        if (CheckBox1.Checked == true)
        {


            CheckBox2.Checked = false;
            Label1.Visible = true;
            Label4.Visible = true;
            txtRateCorporate.Visible = true;
            txtCrpLicense.Visible = true;

            Label8.Visible = false;
            Label9.Visible = false;
            txtRateUser.Visible = false;
            txtUserLicense.Visible = false;

        }

    }

    protected void CheckBox2_CheckedChanged(object sender, EventArgs e)
    {
        if (CheckBox2.Checked == true)
        {
            CheckBox1.Checked = false;
            Label8.Visible = true;
            Label9.Visible = true;
            txtRateUser.Visible = true;
            txtUserLicense.Visible = true;

            Label1.Visible = false;
            Label4.Visible = false;
            txtRateCorporate.Visible = false;
            txtCrpLicense.Visible = false;
        }


    }
    protected void btnAddAdmin_Click(object sender, EventArgs e)
    {
        if (CheckBox1.Checked == true && CheckBox2.Checked == false)
        {
            value1 = true;
        }
        else
        {
            value1 = false;
        }
        if (CheckBox1.Checked == false && CheckBox2.Checked == true)
        {
            value2 = true;
        }
        else
        {
            value2 = false;
        }


        try
        {
            using (SqlConnection conn = new SqlConnection(ctr))
            {
                conn.Open();
                int retval = 0;
                //sqlStr = "EXEC SP_InsertTVPhoneMaster '" +  + "', '" +  + "', '" +  + "'";

                SqlCommand cmd = new SqlCommand("SP_InsertTVPhoneMaster", conn);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.AddWithValue("@ProductName", txtProductName.Text.Trim());
                cmd.Parameters.AddWithValue("@ProductName1", txtProductName1.Text.Trim()); 
                cmd.Parameters.AddWithValue("@OfferDetails", txtOfferDetails.Text.Trim());

                SqlDataReader dr = cmd.ExecuteReader();
                retval = int.Parse(dr.RecordsAffected.ToString());


                if (retval != -1)
                {
                    TVPhoneId = 0;
                    if (dr.Read())
                    {
                        TVPhoneId = int.Parse(dr[0].ToString());

                    }
                    dr.Close();


                    sqlStr1 += "EXEC SP_InsertTVPhoneDesc '" + TVPhoneId + "','" + txtdesc1.Text.Trim() + "','" + txtdesc2.Text.Trim() + "','" + txtdesc3.Text.Trim() + "','" + txtdesc4.Text.Trim() + "','" + txtdesc5.Text.Trim() + "'";
                    SqlCommand cmd1 = new SqlCommand(sqlStr1, conn);
                    cmd1.ExecuteNonQuery();

                    sqlStr2 += "EXEC SP_InsertTVPhoneRateDetail '" + TVPhoneId + "','" + txtRateCorporate.Text.Trim() + "','" + txtCrpLicense.Text.Trim() + "','" + txtRateUser.Text.Trim() + "','" + txtUserLicense.Text.Trim() + "','" + value1.ToString() + "', '" + value2.ToString() + "'";
                    SqlCommand cmd2 = new SqlCommand(sqlStr2, conn);
                    cmd2.ExecuteNonQuery();

                    Response.Write("<script> alert('Saved Successfully')</script>");
                    // Cancel();

                    txtProductName.Text = "";
                    txtProductName1.Text = "";
                    txtOfferDetails.Text = "";
                    txtdesc1.Text = "";
                    txtdesc2.Text = "";
                    txtdesc3.Text = "";
                    txtdesc4.Text = "";
                    txtdesc5.Text = "";
                    txtRateCorporate.Text = "";
                    txtCrpLicense.Text = "";
                    txtRateUser.Text = "";
                    txtUserLicense.Text = "";
                    CheckBox1.Checked = false;
                    CheckBox2.Checked = false;
                    LoadDataListDetails();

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
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "TVPhoneMaster", "btnAddAdmin_Click");
        }
      
    }






    protected void btnEdit_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/Admin/EditTVPhone.aspx");

    }
    protected void btnDelete_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/Admin/EditTVPhone.aspx");
    }
}
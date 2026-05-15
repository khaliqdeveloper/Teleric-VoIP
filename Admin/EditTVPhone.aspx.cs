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


public partial class Admin_EditTVPhone : System.Web.UI.Page
{
    //  SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    string sqlStr, sqlStr1 = "";
    bool value1, value2, value3, value4;

    protected void Page_Load(object sender, EventArgs e)
    {
        //  conn.Open();
        if (!IsPostBack)
        {
            loadProductlName();
        }
    }


    protected void loadProductlName()
    {
        try
        {
            using (SqlConnection conn = new SqlConnection(ctr))
            {
                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter("Select distinct a.ProductName, a.TVPID, b.TVPID, c.TVPID from TVPhoneMaster a, TVPhoneRateDetail b, TVPhoeDescriptionDetails c where a.TVPID = b.TVPID and a.TVPID = c.TVPID and a.ProductName is not null", conn);
                DataSet ds = new DataSet();
                da.Fill(ds);

                ddlProduct.DataTextField = "ProductName";
                ddlProduct.DataSource = ds;
                ddlProduct.DataBind();
                ddlProduct.Items.Insert(0, "--Select--");
            }


        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "Edittvphone", "loadProductlName");

            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','EditTVPhnone.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "'", conn);
            //cmd.ExecuteNonQuery();
        }
        finally
        {
            //
        }
    }

    protected void ddlProduct_SelectedIndexChanged(object sender, EventArgs e)
    {

        try
        {

            using (SqlConnection conn = new SqlConnection(ctr))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("Select  a.TVPID, a.ProductName, a.ProductName1,a.OfferDetails, b.TVPID, b.RateCorporate, b.LicenseFee, b.RateUser,b.LicenseFeeUser, b.Corporate, b.Home, c.TVPID, c.Description1,c.Description2,c.Description3,c.Description4,c.Description5 from TVPhoneMaster a, TVPhoneRateDetail b, TVPhoeDescriptionDetails c where a.TVPID = b.TVPID and a.TVPID = c.TVPID   and    a.ProductName =@ProductName", conn);
                cmd.Parameters.AddWithValue("@ProductName", ddlProduct.SelectedItem.Text.ToString());
                SqlDataReader dr;
                dr = cmd.ExecuteReader();
                while (dr.Read())
                {

                    txtTVPhoneID.Text = (dr["TVPID"]).ToString();

                    txtProductName1.Text = (dr["ProductName1"]).ToString();
                    txtOfferDetails.Text = (dr["OfferDetails"]).ToString();
                    txtRateCorporate.Text = (dr["RateCorporate"]).ToString();
                    txtCrpLicense.Text = (dr["LicenseFee"]).ToString();
                    txtRateUser.Text = (dr["RateUser"]).ToString();
                    txtUserLicense.Text = (dr["LicenseFeeUser"]).ToString();
                    CheckBox1.Checked = bool.Parse((dr["Corporate"]).ToString());
                    CheckBox2.Checked = bool.Parse((dr["Home"]).ToString());
                    txtdesc1.Text = (dr["Description1"]).ToString();
                    txtdesc2.Text = (dr["Description2"]).ToString();
                    txtdesc3.Text = (dr["Description3"]).ToString();
                    txtdesc4.Text = (dr["Description4"]).ToString();
                    txtdesc5.Text = (dr["Description5"]).ToString();
                    ddlProduct.Visible = false;
                    txtProductlName.Visible = true;
                    txtProductlName.Text = (dr["ProductName"]).ToString();
                }
                dr.Close();
            }
        }

        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "Edittvphone", "ddlProduct_SelectedIndexChanged");
            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','EditTVPhone.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','ddlPackage_SelectedIndexChanged'", conn);
            //cmd.ExecuteNonQuery();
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

    protected void btnDelete_Click(object sender, EventArgs e)
    {
        try
        {

            using (SqlConnection conn = new SqlConnection(ctr))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("Delete  From  TVPhoneMaster     where  TVPID =@TVPID", conn);
                cmd.Parameters.AddWithValue("@TVPID", txtTVPhoneID.Text);
                SqlCommand cmd1 = new SqlCommand("Delete  From TVPhoneRateDetail      where  TVPID =@TVPID", conn);
                cmd1.Parameters.AddWithValue("@TVPID", txtTVPhoneID.Text);
                SqlCommand cmd2 = new SqlCommand("Delete  From  TVPhoeDescriptionDetails     where TVPID  =@TVPID'", conn);
                cmd2.Parameters.AddWithValue("@TVPID", txtTVPhoneID.Text);
                cmd.ExecuteNonQuery();
                cmd1.ExecuteNonQuery();
                cmd2.ExecuteNonQuery();

                Response.Write("<script> alert('Deleted Successfully')</script>");
                Response.Redirect("~/Admin/TVPhoneMaster.aspx");
            }

        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "Edittvphone", "btnDelete_Click");
            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','EditTVPhone.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','ddlPackage_SelectedIndexChanged'", conn);
            //cmd.ExecuteNonQuery();
        }
        //finally
        //{
        //    conn.Close(); //
        //}
    }
    protected void btnUpdate_Click(object sender, EventArgs e)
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
                SqlCommand cmd1 = new SqlCommand("UPDATE  TVPhoneMaster SET ProductName =  @ProductName, ProductName1 = @ProductName1, OfferDetails = @OfferDetails where  TVPID =@TVPID", conn);
                cmd1.Parameters.AddWithValue("@ProductName", txtProductlName.Text);
                cmd1.Parameters.AddWithValue("@ProductName1", txtProductName1.Text.ToString());
                cmd1.Parameters.AddWithValue("@OfferDetails", txtOfferDetails.Text);
                cmd1.Parameters.AddWithValue("@TVPID", txtTVPhoneID.Text);

                SqlCommand cmd2 = new SqlCommand("UPDATE  TVPhoneRateDetail SET  RateCorporate = @RateCorporate, LicenseFee = @LicenseFee' , RateUser = @RateUser, LicenseFeeUser=@LicenseFeeUser, Corporate=@Corporate, Home=@Home where TVPID =@TVPID", conn);
                cmd2.Parameters.AddWithValue("@RateCorporate", txtRateCorporate.Text);
                cmd2.Parameters.AddWithValue("@LicenseFee", txtCrpLicense.Text.ToString());
                cmd2.Parameters.AddWithValue("@RateUser", txtRateUser.Text);
                cmd2.Parameters.AddWithValue("@LicenseFeeUser", txtUserLicense.Text);
                cmd2.Parameters.AddWithValue("@Corporate", value1);
                cmd2.Parameters.AddWithValue("@Home", value2);
                cmd2.Parameters.AddWithValue("@TVPID", txtTVPhoneID.Text);

                SqlCommand cmd3 = new SqlCommand("UPDATE  TVPhoeDescriptionDetails SET  Description1 = @Description1, Description2 = @Description2,  Description3 = @Description3,  Description4 = @Description4, Description5 =@Description5    where TVPID =@TVPID", conn);
                cmd3.Parameters.AddWithValue("@Description1", txtdesc1.Text);
                cmd3.Parameters.AddWithValue("@Description2", txtdesc2.Text);
                cmd3.Parameters.AddWithValue("@Description3", txtdesc3.Text);
                cmd3.Parameters.AddWithValue("@Description4", txtdesc4.Text);
                cmd3.Parameters.AddWithValue("@Description5", txtdesc5.Text);
                cmd3.Parameters.AddWithValue("@TVPID", txtTVPhoneID.Text);

                cmd1.ExecuteNonQuery();
                cmd2.ExecuteNonQuery();
                cmd3.ExecuteNonQuery();




                Response.Write("<script> alert('Updated Successfully')</script>");
                Response.Redirect("~/Admin/TVPhoneMaster.aspx");
            }


        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "Edittvphone", "btnUpdate_Click");
        }
       

    }



}
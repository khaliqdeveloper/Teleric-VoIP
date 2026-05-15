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


public partial class Calendar : System.Web.UI.Page
{
    // SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    protected void Page_Load(object sender, EventArgs e)
    {
        // conn.Open();
        if (!IsPostBack)
        { }
        if (Session["packageid"] == null)
        {
            //strAdminId = "null";
            Response.Redirect("~/Internet.aspx");
        }
        else
        {
            Label28.Text = Session["packageid"].ToString();
            string structname = Session["StructureName"].ToString();
            string unit = Session["Unit"].ToString();
            string zipcode = Session["zipcode"].ToString();

            txtServiceAddress.Text = structname + ", " + unit + ", " + zipcode;
            Label12.Text = Session["total"].ToString();
            Label14.Text = Session["total"].ToString();
        }
    }


    protected void Button1_Click(object sender, EventArgs e)
    {


        try
        {
            //conn.Open();
            int retval = 0;



            {
                ///int retval = 0;
                using (SqlConnection conn = new SqlConnection(ctr))
                {
                //    string sqlStr = "EXEC SP_InsertCustomers '" + txtFirstName.Text.Trim() + "','" + txtLastName.Text.Trim() + "', " +
                //        "'" + txtEmail.Text.Trim() + "','" + txtPassword.Text.Trim() + "','" + txtContact.Text.Trim() + "'," +
                //        "'" + txtAppointment.Text.ToString() + "','" + txtMobile.Text.Trim() + "'," +
                //        "'" + txtServiceAddress.Text.Trim() + "', '" + txtBillingAddress.Text.Trim() + "'," +
                //        "'" + txtCity.Text.Trim() + "','" + txtState.Text.Trim() + "','" + txtZip.Text.Trim() + "'," +
                //        "'" + Session["packageid"].ToString() + "'," +
                //        "'" + txtCfName.Text.Trim() + "'," +
                //        " '" + txtCMname.Text.Trim() + "','" + txtCLname.Text.Trim() + "','" + txtCCNumber.Text.Trim() + "'," +
                //        "'" + txtExpDate.Text.Trim() + "','" + txtCardtype.Text.Trim() + "', 0 ";

                    SqlCommand cmd = new SqlCommand("SP_InsertCustomers", conn);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@FIRSTNAME", txtFirstName.Text.Trim());
                    cmd.Parameters.AddWithValue("@LASTNAME", txtLastName.Text.Trim());
                    cmd.Parameters.AddWithValue("@EMAIL", txtEmail.Text.Trim());
                    cmd.Parameters.AddWithValue("@PASSWORD", txtPassword.Text.Trim());
                    cmd.Parameters.AddWithValue("@CONTACTNO", txtContact.Text.Trim());
                    cmd.Parameters.AddWithValue("@APPOINTMENTDATE", txtAppointment.Text.ToString());
                    cmd.Parameters.AddWithValue("@MOBILENUMBER", txtMobile.Text.Trim());
                    cmd.Parameters.AddWithValue("@SERVICEADDDRESS", txtServiceAddress.Text.Trim());
                    cmd.Parameters.AddWithValue("@BILLINGADDRESS", txtBillingAddress.Text.Trim());
                    cmd.Parameters.AddWithValue("@CITY", txtCity.Text.Trim());
                    cmd.Parameters.AddWithValue("@STATE", txtState.Text.Trim());
                    cmd.Parameters.AddWithValue("@ZIP", txtZip.Text.Trim());
                    cmd.Parameters.AddWithValue("@CCNAME", txtCfName.Text.Trim() + txtCMname.Text.Trim()+ txtCLname.Text.Trim());
                    cmd.Parameters.AddWithValue("@CCNUMBER", txtCCNumber.Text.Trim());
                    cmd.Parameters.AddWithValue("@CCTYPE", txtCardtype.Text.Trim());
                    cmd.Parameters.AddWithValue("@CCEXPDATE", txtExpDate.Text.Trim());
                    cmd.Parameters.AddWithValue("@ID", Session["packageid"].ToString());
                    conn.Open();
                    SqlDataReader dr = cmd.ExecuteReader();
                    retval = int.Parse(dr.RecordsAffected.ToString());

                    if (retval != -1)
                    {

                        Response.Write("<script> alert('Saved Successfully')</script>");
                        //  Cancel();
                        //Response.Redirect("~/Login.aspx");
                    }

                    else
                    {
                        lblException.Text = "Customer already exists";
                    }

                }


            }

        }


        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "Calendar.aspx.cs", "Button1_Click");

            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "',AddPackages.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Admin_Click'", conn);
            //cmd.ExecuteNonQuery();
        }
        //finally
        //{
        //    conn.Close(); //
        //}



        // Response.Redirect("~/CreditCard.aspx");
    }
}
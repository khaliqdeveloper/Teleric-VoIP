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

public partial class Admin_ServiceAvailability : System.Web.UI.Page
{
    string strAdminId = "";
    string created = "";
    // SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();


    protected void Page_Load(object sender, EventArgs e)
    {
        //  conn.Open();
        if (!IsPostBack)
        { }


    }
    protected void btnAddAdmin_Click(object sender, EventArgs e)
    {

        try
        {
            int retval = 0;
            string strAdminId = "";
            string created = "";
            if (Session["AdminId"] == null && Session["loginName"] == null)
            {
                //  strAdminId = "null";
                Response.Redirect("~/AdminLogin.aspx");
            }
            else
            {
                strAdminId = Session["AdminId"].ToString();
                created = Session["loginName"].ToString();
            }


            {
                using (SqlConnection conn = new SqlConnection(ctr))
                {
                    conn.Open();
                    string sqlStr = "EXEC SP_InsertAddressDetails '" + txtStructName.Text.Trim() + "'," +
                        "'" + txtUnit.Text.Trim() + "', '" + txtStreet.Text.Trim() + "'," +
                        "'" + txtCity.Text.Trim() + "','" + txtState.Text.Trim() + "','" + txtZip.Text.Trim() + "'," +
                        "'" + txtCoordinate1.Text.Trim() + "','" + txtCoordinate2.Text.Trim() + "','" + txtCoordinate3.Text.Trim() + "'," +
                        "'" + txtCoordinate4.Text.Trim() + "','" + txtFId.Text.Trim() + "','" + txtFNo.Text.Trim() + "','" + txtSwitchID.Text.Trim() + "'," +
                        "'" + txtSerialNo.Text.Trim() + "','" + txtPortId.Text.Trim() + "','" + txtPortTerm.Text.Trim() + "'," +
                        "'" + txtPortOrg.Text.Trim() + "'," + strAdminId + ",'" + created + "'";


                    SqlCommand cmd = new SqlCommand("SP_InsertAddressDetails", conn);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@StructureName", txtStructName.Text);
                    cmd.Parameters.AddWithValue("@Unit", txtUnit.Text);
                    cmd.Parameters.AddWithValue("@Street", txtStreet.Text);
                    cmd.Parameters.AddWithValue("@City", txtCity.Text);
                    cmd.Parameters.AddWithValue("@State", txtState.Text);
                    cmd.Parameters.AddWithValue("@Zip", txtZip.Text);
                    //cmd.Parameters.AddWithValue("@Manufacturer", txtCoordinate1.Text);
                    //cmd.Parameters.AddWithValue("@Manufacturer", txtCoordinate2.Text);
                    //cmd.Parameters.AddWithValue("@Manufacturer", txtCoordinate3.Text);
                    //cmd.Parameters.AddWithValue("@Manufacturer", txtCoordinate4.Text);
                    //cmd.Parameters.AddWithValue("@Manufacturer", txtFId.Text);
                    //cmd.Parameters.AddWithValue("@Manufacturer", txtFNo.Text);
                    //cmd.Parameters.AddWithValue("@Manufacturer", txtSwitchID.Text);
                    //cmd.Parameters.AddWithValue("@Manufacturer", txtPortOrg.Text);
                    cmd.Parameters.AddWithValue("@AdminId", strAdminId);
                    cmd.Parameters.AddWithValue("@CreatedBy", created);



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
                        Response.Write("<script> alert('Service Available')</script>");
                        //  lblException.Text = "Address already exists";
                    }
                }
                    //  int retval = 0;
                 


            }

        }


        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "serviceAvailability", "btnAddAdmin_Click");

            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','ServiceAvailability.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','btnAddAdmin_Click'", conn);
            //cmd.ExecuteNonQuery();
        }
        
    }
    protected void btnUpdate_Click(object sender, EventArgs e)
    {

    }
    protected void btnCancel_Click(object sender, EventArgs e)
    {
        txtStructName.Text = "";
        txtStreet.Text = "";
        txtUnit.Text = "";
        txtZip.Text = "";

    }
}
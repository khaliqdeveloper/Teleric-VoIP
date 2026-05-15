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

public partial class Address : System.Web.UI.Page
{
    string strAdminId = "";
    string created = "";
    //SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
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
            //conn.Open();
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


            using (SqlConnection conn = new SqlConnection(ctr))
            {
                ///int retval = 0;
                //string sqlStr = "EXEC SP_InsertAddressDetails '" + txtStructName.Text.Trim() + "','" + txtUnit.Text.Trim() + "', " +
                //    "'" + txtStreet.Text.Trim() + "','" + txtCity.Text.Trim() + "','" + txtState.Text.Trim() + "'," +
                //    "'" + txtZip.Text.Trim() + "','" + txtCoordinate1.Text.Trim() + "','" + txtCoordinate2.Text.Trim() + "'," +
                //    "'" + txtCoordinate3.Text.Trim() + "','" + txtCoordinate4.Text.Trim() + "','" + txtFId.Text.Trim() + "'," +
                //    "'" + txtFNo.Text.Trim() + "','" + txtSwitchID.Text.Trim() + "','" + txtSerialNo.Text.Trim() + "'" +
                //    ",'" + txtPortId.Text.Trim() + "','" + txtPortTerm.Text.Trim() + "','" + txtPortOrg.Text.Trim() + "'" +
                //    "," + strAdminId + ",'" + created + "'";

                SqlCommand cmd = new SqlCommand("SP_InsertAddressDetails", conn);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@StructureName", txtStructName.Text.Trim());
                cmd.Parameters.AddWithValue("@Unit", txtUnit.Text.Trim());
                cmd.Parameters.AddWithValue("@Street", txtStreet.Text.Trim());
                cmd.Parameters.AddWithValue("@City", txtCity.Text.Trim());
                cmd.Parameters.AddWithValue("@State", txtState.Text.Trim());
                cmd.Parameters.AddWithValue("@Zip", txtZip.Text.Trim());
                cmd.Parameters.AddWithValue("@AdminId", strAdminId);
                cmd.Parameters.AddWithValue("@CreatedBy", created);
                conn.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                retval = int.Parse(dr.RecordsAffected.ToString());

                if (retval != -1)
                {

                    Response.Write("<script> alert('Saved Successfully')</script>");
                    Cancel();
                    //Response.Redirect("~/Login.aspx");
                }

                else
                {
                    lblException.Text = "Address already exists";
                }


            }

        }


        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "Address.aspx.cs", "btnAddAdmin_Click");

            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','Register.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Register_Click'", conn);
            //cmd.ExecuteNonQuery();
        }
        //finally
        //{
        //    conn.Close(); //
        //}
    }
    protected void btnCancel_Click(object sender, EventArgs e)
    {
        txtStructName.Text = "";
        txtUnit.Text = "";
        txtStreet.Text = "";
        txtCity.Text = "";
        txtState.Text = "";
        txtZip.Text = "";

    }

    protected void Cancel()
    {
        txtStructName.Text = "";
        txtUnit.Text = "";
        txtStreet.Text = "";
        txtCity.Text = "";
        txtState.Text = "";
        txtZip.Text = "";
    }
}
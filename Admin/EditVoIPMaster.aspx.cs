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

public partial class Admin_EditVoIPMaster : System.Web.UI.Page
{
    SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    string sqlStr, sqlStr1 = "";
    protected void Page_Load(object sender, EventArgs e)
    {
        conn.Open();
        if (!IsPostBack)
        {
            loadPackageName();
            loadDeviceName();
            loadPBX();
        }
    }
    protected void loadPackageName()
    {
        try
        {
            SqlDataAdapter da = new SqlDataAdapter("Select distinct PackageName from VoIPMaster where PackageName is not null", conn);
            DataSet ds = new DataSet();
            da.Fill(ds);

            ddlPackage.DataTextField = "PackageName";
            ddlPackage.DataSource = ds;
            ddlPackage.DataBind();
            ddlPackage.Items.Insert(0, "--Select--");

        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;


            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "EditVoIPMaster.aspx", "ddlPackage_SelectedIndexChanged");
        }
        finally
        {

        }
    }

    protected void ddlPackage_SelectedIndexChanged(object sender, EventArgs e)
    {

        try
        {

            if (conn.State != ConnectionState.Open)
            {
                conn.Open();
            }


            SqlCommand cmd = new SqlCommand(" Select a.VID,a.CDID,a.PID,a.PackageName, a.CallPlan, a.International, b.PID, b.SoftwareName, c.CDID, c.DeviceName,  d.VID, d.VoIP, d.Fax, e.VID, e.Description1, e.Description2, e.Description3,e.Description4,e.Description5  from VoIPMaster a, PBXDetails b, CustomerDevice c, VoIPRateDetail d, DescriptionDetails e   where a.VID = d.VID and a.CDID = c.CDID and a.PID = b.PID and a.VID = E.VID and  PackageName = @PackageName", conn);
            cmd.Parameters.AddWithValue("@PackageName", ddlPackage.SelectedItem.Text.ToString());


            SqlDataReader dr;
            dr = cmd.ExecuteReader();
            while (dr.Read())
            {

                txtVoIPId.Text = (dr["VID"]).ToString();
                DropDownList2.SelectedValue = (dr["CallPlan"]).ToString();
                ddlHDevice.SelectedValue = (dr["DeviceName"]).ToString();
                ddlPBX.SelectedValue = (dr["SoftwareName"]).ToString();
                txtInternational.Text = (dr["International"]).ToString();
                txtVoip.Text = (dr["VoIP"]).ToString();
                txtFax.Text = (dr["Fax"]).ToString();
                txtdesc1.Text = (dr["Description1"]).ToString();
                txtdesc2.Text = (dr["Description2"]).ToString();
                txtdesc3.Text = (dr["Description3"]).ToString();
                txtdesc4.Text = (dr["Description4"]).ToString();
                txtdesc5.Text = (dr["Description5"]).ToString();
                txtDeviceId.Text = (dr["CDID"]).ToString();
                txtpbx.Text = (dr["PID"]).ToString();
                ddlPackage.Visible = false;
                txtPackageName.Visible = true;
                txtPackageName.Text = (dr["PackageName"]).ToString();
            }
            dr.Close();
        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "EditVoIPMaster.aspx", "ddlPackage_SelectedIndexChanged");
        }
        finally
        {
            conn.Close(); //
        }
    }

    protected void loadDeviceName()
    {
        try
        {
            SqlDataAdapter da = new SqlDataAdapter("Select distinct DeviceName from CustomerDevice where DeviceName is not null", conn);
            DataSet ds = new DataSet();
            da.Fill(ds);

            ddlHDevice.DataTextField = "DeviceName";
            ddlHDevice.DataSource = ds;
            ddlHDevice.DataBind();
            ddlHDevice.Items.Insert(0, "--Select--");

        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;


            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "EditVoIPMaster.aspx", "ddlPackage_SelectedIndexChanged");
        }
        finally
        {

        }
    }

    protected void ddlHDevice_SelectedIndexChanged(object sender, EventArgs e)
    {

        try
        {

            if (conn.State != ConnectionState.Open)
            {
                conn.Open();
            }


            SqlCommand cmd = new SqlCommand("select CDID, DeviceName from CustomerDevice  where DeviceName = @ProductName", conn);
            cmd.Parameters.AddWithValue("@ProductName", ddlHDevice.SelectedItem.Text.ToString());
            SqlDataReader dr;
            dr = cmd.ExecuteReader();
            while (dr.Read())
            {

                txtDeviceId.Text = (dr["CDID"]).ToString();

            }
            dr.Close();
        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "EditVoIPMaster.aspx", "ddlPackage_SelectedIndexChanged");
        }
        finally
        {
            conn.Close(); //
        }
    }

    protected void loadPBX()
    {
        try
        {
            SqlDataAdapter da = new SqlDataAdapter("Select distinct SoftwareName from PBXDetails where SoftwareName is not null", conn);
            DataSet ds = new DataSet();
            da.Fill(ds);

            ddlPBX.DataTextField = "SoftwareName";
            ddlPBX.DataSource = ds;
            ddlPBX.DataBind();
            ddlPBX.Items.Insert(0, "--Select--");

        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "EditVoIPMaster.aspx", "ddlPackage_SelectedIndexChanged");
        }
        finally
        {
            //
        }
    }

    protected void ddlPBX_SelectedIndexChanged(object sender, EventArgs e)
    {

        try
        {

            if (conn.State != ConnectionState.Open)
            {
                conn.Open();
            }


            SqlCommand cmd = new SqlCommand("select PID,SoftwareName from PBXDetails  where SoftwareName =@ProductName", conn);
            cmd.Parameters.AddWithValue("@ProductName", ddlPBX.SelectedItem.Text.ToString());
            SqlDataReader dr;
            dr = cmd.ExecuteReader();
            while (dr.Read())
            {


                txtpbx.Text = (dr["PID"]).ToString();
            }
            dr.Close();
        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "EditVoIPMaster.aspx", "ddlPackage_SelectedIndexChanged");
        }
        finally
        {
            conn.Close(); //
        }
    }
    protected void btnDelete_Click(object sender, EventArgs e)
    {
        try
        {

            if (conn.State != ConnectionState.Open)
            {
                conn.Open();
            }

            SqlCommand cmd = new SqlCommand("Delete  From  VoIPRateDetail     where  VID =@ID", conn);
            cmd.Parameters.AddWithValue("@ID", txtVoIPId.Text);
            SqlCommand cmd1 = new SqlCommand("Delete  From DescriptionDetails      where  VID =@ID", conn);
            cmd1.Parameters.AddWithValue("@ID", txtVoIPId.Text);
            SqlCommand cmd2 = new SqlCommand("Delete  From  VoIPMaster     where VID =@ID", conn);
            cmd2.Parameters.AddWithValue("@ID", txtVoIPId.Text);
            cmd1.ExecuteNonQuery();
            cmd2.ExecuteNonQuery();

            Response.Write("<script> alert('Deleted Successfully')</script>");
            Response.Redirect("~/Admin/VoIPMaster.aspx");
        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "EditVoIPMaster.aspx", "ddlPackage_SelectedIndexChanged");
        }
        finally
        {
            conn.Close(); //
        }
    }
    protected void btnUpdate_Click(object sender, EventArgs e)
    {
        try
        {

            if (conn.State != ConnectionState.Open)
            {
                conn.Open();
            }

          //  '" + txtDeviceId.Text.Trim() + "', '" + txtpbx.Text.Trim() + "', null ,'"+txtPackageName.Text.Trim()+"','" + DropDownList2.SelectedValue.ToString() + "','"+txtInternational.Text.Trim()+"'";

            SqlCommand cmd1 = new SqlCommand("UPDATE  VoIPMaster SET CDID = @CDID, PID = @PID, PackageName = @PackageName, CallPlan = @CallPlan , International = @International   where  VID =@VID", conn);
            cmd1.Parameters.AddWithValue("@CDID", txtDeviceId.Text);
            cmd1.Parameters.AddWithValue("@PID", txtpbx.Text.ToString());
            cmd1.Parameters.AddWithValue("@PackageName", txtPackageName.Text);
            cmd1.Parameters.AddWithValue("@CallPlan", DropDownList2.SelectedValue.ToString());
            cmd1.Parameters.AddWithValue("@International", txtInternational.Text);
            cmd1.Parameters.AddWithValue("@VID", txtVoIPId.Text);


            SqlCommand cmd2 = new SqlCommand("UPDATE  VoIPRateDetail SET  VoIP = @VoIP, Fax = @Fax   where VID  =@VID", conn);
            cmd2.Parameters.AddWithValue("@VoIP", txtVoip.Text);
            cmd2.Parameters.AddWithValue("@Fax", txtFax.Text.ToString());
            cmd2.Parameters.AddWithValue("@VID", txtVoIPId.Text);
            SqlCommand cmd3 = new SqlCommand("UPDATE  DescriptionDetails SET  Description1 = @Description1, Description2 =@Description2,  Description3 = @Description3,  Description4 = @Description4', Description5 = @Description5    where VID  =@VID", conn);
            cmd3.Parameters.AddWithValue("@Description1", txtdesc1.Text);
            cmd3.Parameters.AddWithValue("@Description2", txtdesc2.Text.ToString());
            cmd3.Parameters.AddWithValue("@Description3", txtdesc3.Text);
            cmd3.Parameters.AddWithValue("@Description4", txtdesc4.Text.ToString());
            cmd3.Parameters.AddWithValue("@Description5", txtdesc5.Text);
            cmd3.Parameters.AddWithValue("@VID", txtVoIPId.Text);


            cmd1.ExecuteNonQuery();
            cmd2.ExecuteNonQuery();
            cmd3.ExecuteNonQuery();
       



            Response.Write("<script> alert('Updated Successfully')</script>");
            Response.Redirect("~/Admin/VoIPMaster.aspx");
        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "EditVoIPMaster.aspx", "ddlPackage_SelectedIndexChanged");
        }
        finally
        {
            conn.Close(); //
        }

    }
}
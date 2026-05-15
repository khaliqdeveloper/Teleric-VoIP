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

public partial class Admin_VoIPMaster : System.Web.UI.Page
{
    //  SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    string sqlStr, sqlStr1, sqlStr2 = "";
    int VoIPMId;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadDataListDetails();
            loadDeviceName();
            loadPBX();
        }
    }


    protected void loadDeviceName()
    {
        try
        {
            using (SqlConnection conn = new SqlConnection(ctr))
            {
                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter("Select distinct DeviceName from CustomerDevice where DeviceName is not null", conn);
                DataSet ds = new DataSet();
                da.Fill(ds);

                ddlHDevice.DataTextField = "DeviceName";
                ddlHDevice.DataSource = ds;
                ddlHDevice.DataBind();
                ddlHDevice.Items.Insert(0, "--Select--");
            }

        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;            
        }
        finally
        {

        }
    }

    protected void ddlHDevice_SelectedIndexChanged(object sender, EventArgs e)
    {

        try
        {

            using (SqlConnection conn = new SqlConnection(ctr))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("select CDID, DeviceName from CustomerDevice  where DeviceName = @DeviceName", conn);
                cmd.Parameters.AddWithValue("@DeviceName", ddlHDevice.SelectedItem.Text.ToString());
                SqlDataReader dr;
                dr = cmd.ExecuteReader();
                while (dr.Read())
                {

                    txtDeviceId.Text = (dr["CDID"]).ToString();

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

    protected void loadPBX()
    {
        try
        {
            using (SqlConnection conn = new SqlConnection(ctr))
            {
                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter("Select distinct SoftwareName from PBXDetails where SoftwareName is not null", conn);
                DataSet ds = new DataSet();
                da.Fill(ds);

                ddlPBX.DataTextField = "SoftwareName";
                ddlPBX.DataSource = ds;
                ddlPBX.DataBind();
                ddlPBX.Items.Insert(0, "--Select--");
            }

        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;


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

            using (SqlConnection conn = new SqlConnection(ctr))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("select PID,SoftwareName from PBXDetails  where SoftwareName =@SoftwareName", conn);
                cmd.Parameters.AddWithValue("@SoftwareName", ddlPBX.SelectedItem.Text.ToString());
                SqlDataReader dr;
                dr = cmd.ExecuteReader();
                while (dr.Read())
                {


                    txtpbx.Text = (dr["PID"]).ToString();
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

    protected void btnAddAdmin_Click(object sender, EventArgs e)
    {
        try
        {
            {
                int retval = 0;
                //using (SqlConnection conn = new SqlConnection(ctr))
                //{
                //    conn.Open();
                //    sqlStr = "EXEC SP_InsertVoIPMaster '" + txtDeviceId.Text.Trim() + "', '" + txtpbx.Text.Trim() + "', null ,'" + txtPackageName.Text.Trim() + "','" + DropDownList2.SelectedValue.ToString() + "','" + txtInternational.Text.Trim() + "'";

                //    SqlCommand cmd = new SqlCommand("SP_InsertVoIPMaster", conn);
                //    cmd.CommandType = CommandType.StoredProcedure;
                //    SqlDataReader dr = cmd.ExecuteReader();
                //    retval = int.Parse(dr.RecordsAffected.ToString());


                //    if (retval != -1)
                //    {
                //        VoIPMId = 0;
                //        if (dr.Read())
                //        {
                //            VoIPMId = int.Parse(dr[0].ToString());

                //        }
                //        dr.Close();

                //        sqlStr1 += "EXEC SP_InsertVoIPDesc '" + VoIPMId + "','" + txtdesc1.Text.Trim() + "','" + txtdesc2.Text.Trim() + "','" + txtdesc3.Text.Trim() + "','" + txtdesc4.Text.Trim() + "','" + txtdesc5.Text.Trim() + "'";
                //        SqlCommand cmd1 = new SqlCommand(sqlStr1, conn);
                //        cmd1.ExecuteNonQuery();

                //        sqlStr2 += "EXEC SP_InsertVoIPRateDetail '" + VoIPMId + "','" + txtVoip.Text.Trim() + "','" + txtFax.Text.Trim() + "'";
                //        SqlCommand cmd2 = new SqlCommand(sqlStr2, conn);
                //        cmd2.ExecuteNonQuery();

                //        Response.Write("<script> alert('Saved Successfully')</script>");
                //        // Cancel();

                //        txtpbx.Text = "";
                //        txtPackageName.Text = "";
                //        txtInternational.Text = "";
                //        txtDeviceId.Text = "";
                //        txtFax.Text = "";
                //        txtVoip.Text = "";
                //        txtdesc1.Text = "";
                //        txtdesc2.Text = "";
                //        txtdesc3.Text = "";
                //        txtdesc4.Text = "";
                //        txtdesc5.Text = "";
                //        DropDownList2.SelectedValue = "";
                //        //ddlHDevice.SelectedValue = "--Select--";
                //        // ddlHDevice.SelectedValue = "";
                //        //ddlPBX.SelectedValue = "";
                //        // DropDownList2.SelectedValue = "";
                //        LoadDataListDetails();
                //    }

                //    else
                //    {
                //        Response.Write("<script> alert('Package Name already exists')</script>");

                //    }

                //}
            }

        }


        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;

        }
        
    }


    public void LoadDataListDetails()
    {
        try
        {
            using (SqlConnection conn = new SqlConnection(ctr))
            {
                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter(" Select a.VID,a.CDID,a.PID,a.PackageName, a.CallPlan, a.International, b.PID, b.SoftwareName, c.CDID, c.DeviceName,  d.VID, d.VoIP, d.Fax  from VoIPMaster a, PBXDetails b, CustomerDevice c, VoIPRateDetail d  where a.VID = d.VID and a.CDID = c.CDID and a.PID = b.PID", conn);
                DataSet ds = new DataSet();
                da.Fill(ds, "VoIPMaster");
                da.Fill(ds, "PBXDetails");
                da.Fill(ds, "CustomerDevice");
                da.Fill(ds, "VoIPRateDetail");
                GridView1.DataSource = ds;
                GridView1.DataBind();
                SqlCommand cmd = new SqlCommand("select COUNT(*) from VoIPMaster a, PBXDetails b, CustomerDevice c, VoIPRateDetail d  where a.VID = d.VID and a.CDID = c.CDID and a.PID = b.PID", conn);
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









    protected void btnEdit_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/Admin/EditVoIPMaster.aspx");
    }
    protected void btnDelete_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/Admin/EditVoIPMaster.aspx");
    }
}
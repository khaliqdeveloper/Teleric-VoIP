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


public partial class Admin_EditPackages : System.Web.UI.Page
{
    //SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();

    protected void Page_Load(object sender, EventArgs e)
    {
        // conn.Open();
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
                SqlDataAdapter da = new SqlDataAdapter("Select distinct PackageName from PackageMaster where PackageName is not null", conn);
                DataSet ds = new DataSet();
                conn.Open();
                da.Fill(ds);

                ddlPackage.DataTextField = "PackageName";
                ddlPackage.DataSource = ds;
                ddlPackage.DataBind();
                ddlPackage.Items.Insert(0, "--Select--");
            }


        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;


        }

    }

    protected void ddlPackage_SelectedIndexChanged(object sender, EventArgs e)
    {

        try
        {

            using (SqlConnection conn = new SqlConnection(ctr))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("select a.ID, a.PackageName, a.PackageType, a.PackageAmount, a.NoOfChannels, a.ChannelID,b.PackageId, b.PackageFeature from PackageMaster a, PackageDetail b  where a.ID = b.PackageId and  PackageName =@PackageName", conn);
                cmd.Parameters.AddWithValue("@PackageName", ddlPackage.SelectedItem.Text.ToString());
                SqlDataReader dr;
                dr = cmd.ExecuteReader();
                while (dr.Read())
                {
                    txtPackageId.Text = (dr["ID"]).ToString();
                    DropDownList3.SelectedValue = (dr["PackageType"]).ToString();
                    txtPrice.Text = (dr["PackageAmount"]).ToString();
                    txtChannels.Text = (dr["NoOfChannels"]).ToString();
                    txtChannelId.Text = (dr["ChannelID"]).ToString();
                    txtPackageFeature.Text = (dr["PackageFeature"]).ToString();
                    ddlPackage.Visible = false;
                    txtPackagelName.Visible = true;
                    txtPackagelName.Text = (dr["PackageName"]).ToString();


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
    protected void btnUpate_Click(object sender, EventArgs e)
    {
        try
        {
            using (SqlConnection conn = new SqlConnection(ctr))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("UPDATE PackageMaster SET  PackageName = @PackageName, PackageType = @PackageType , PackageAmount = @PackageAmount,NoOfChannels = @NoOfChannels ,ChannelID = @ChannelID     where  ID =@ID", conn);
                cmd.Parameters.AddWithValue("@PackageName", txtPackagelName.Text);
                cmd.Parameters.AddWithValue("@PackageType", DropDownList3.SelectedValue.ToString());
                cmd.Parameters.AddWithValue("@PackageAmount", txtPrice.Text);
                cmd.Parameters.AddWithValue("@NoOfChannels", txtChannels.Text);
                cmd.Parameters.AddWithValue("@ChannelID", txtChannelId.Text);
                cmd.Parameters.AddWithValue("@ID", txtPackageId.Text);
             

                SqlCommand cmd1 = new SqlCommand("UPDATE  PackageDetail SET  PackageFeature = @PackageFeature  where PackageId  =@PackageId", conn);
                cmd1.Parameters.AddWithValue("@PackageFeature", txtPackagelName.Text);
                cmd1.Parameters.AddWithValue("@PackageId", txtPackagelName.Text);
                
                cmd.ExecuteNonQuery();
                cmd1.ExecuteNonQuery();
                Response.Write("<script> alert('Updated Successfully')</script>");
                Response.Redirect("~/Admin/Packages.aspx");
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
                SqlCommand cmd = new SqlCommand("Delete  From PackageDetail      where  PackageId =@PackageId", conn);
                cmd.Parameters.AddWithValue("@PackageId", txtPackageId.Text);
                SqlCommand cmd1 = new SqlCommand("Delete  From PackageMaster     where  ID =@PackageId", conn);
                cmd1.Parameters.AddWithValue("@PackageId", txtPackageId.Text);
                conn.Open();
                cmd.ExecuteNonQuery();
                cmd1.ExecuteNonQuery();


                Response.Write("<script> alert('Deleted Successfully')</script>");
                Response.Redirect("~/Admin/Packages.aspx");
            }
            
        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
        
        }
      
    }
}
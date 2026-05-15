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


public partial class Admin_EditTVPackages : System.Web.UI.Page
{
    //SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    protected void Page_Load(object sender, EventArgs e)
    {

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
                SqlDataAdapter da = new SqlDataAdapter("Select distinct PackageName from TVPackages where PackageName is not null", conn);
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
                SqlCommand cmd = new SqlCommand("select PackageId, PackageName,  PackageAmount from TVPackages where PackageName =@PackageName", conn);
                cmd.Parameters.AddWithValue("@PackageName", ddlPackage.SelectedItem.Text.ToString());
                SqlDataReader dr;
                dr = cmd.ExecuteReader();
                while (dr.Read())
                {
                    txtPackageId.Text = (dr["PackageId"]).ToString();
                    txtPrice.Text = (dr["PackageAmount"]).ToString();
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

           using(SqlConnection conn= new SqlConnection(ctr))
            {
                SqlCommand cmd = new SqlCommand("UPDATE TVPackages SET  PackageName = @PackageName, PackageAmount = @PackageAmount      where  PackageId =@PackageId", conn);
                cmd.Parameters.AddWithValue("@PackageName", txtPackagelName.Text);
                cmd.Parameters.AddWithValue("@PackageAmount", txtPrice.Text);
                cmd.Parameters.AddWithValue("@PackageId", txtPackageId.Text);


                conn.Open();
                cmd.ExecuteNonQuery();

                Response.Write("<script> alert('Updated Successfully')</script>");
                Response.Redirect("~/Admin/TVPackges.aspx");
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
                conn.Open();
                SqlCommand cmd = new SqlCommand("Delete  From TVPackages      where  PackageId =@PackageId", conn);
                cmd.Parameters.AddWithValue("@PackageId", txtPackageId.Text);

                cmd.ExecuteNonQuery();

            }



            Response.Write("<script> alert('Deleted Successfully')</script>");
            Response.Redirect("~/Admin/TVPackges.aspx");
        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            
        }
       

    }
}
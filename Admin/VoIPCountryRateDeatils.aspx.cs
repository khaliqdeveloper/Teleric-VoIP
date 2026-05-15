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

public partial class Admin_VoIPCountryRateDeatils : System.Web.UI.Page
{
    // SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    protected void Page_Load(object sender, EventArgs e)
    {
        //conn.Open();
        if (!IsPostBack)
        {
            ShowCountry();
        }

    }
    protected void btnAddAdmin_Click(object sender, EventArgs e)
    {
        try
        {
            

            if ((FileUpload1.PostedFile.FileName != null) && (FileUpload1.PostedFile.ContentLength > 0))
            {
                string imagePath = System.IO.Path.GetFileName(FileUpload1.PostedFile.FileName);
                string image = "~\\ImageUpload\\" + imagePath;
                string SaveLocation = Server.MapPath("ImageUpload") + "\\" + imagePath;

                int retval = 0;
                using(SqlConnection conn= new SqlConnection(ctr))
                {
                    conn.Open();
                   
                    SqlCommand cmd = new SqlCommand("SP_InsertCountryDetails", conn);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Country", txtCountry.Text.Trim());
                    cmd.Parameters.AddWithValue("@Continent", txtContinent.Text.Trim());
                    cmd.Parameters.AddWithValue("@Alphabet", txtAlphabet.Text.Trim());
                    cmd.Parameters.AddWithValue("@ImagePath", image);
                    cmd.Parameters.AddWithValue("@FlagImage", imagePath);
                    cmd.Parameters.AddWithValue("@RateL", txtLline.Text.Trim());
                    cmd.Parameters.AddWithValue("@RateM", txtMobile.Text.Trim());

                    SqlDataReader dr = cmd.ExecuteReader();
                    retval = int.Parse(dr.RecordsAffected.ToString());


                    if (retval != -1)
                    {
                        try
                        {
                            FileUpload1.PostedFile.SaveAs(SaveLocation);

                        }
                        catch (Exception ex)
                        {
                            lblException.Text = "Error: " + ex.Message;

                        }


                        Response.Write("<script> alert('Saved Successfully')</script>");
                        // Cancel();

                        txtCountry.Text = "";
                        txtContinent.Text = "";
                        txtAlphabet.Text = "";
                        txtLline.Text = "";
                        txtMobile.Text = "";
                        ShowCountry();
                    }

                    else
                    {
                        Response.Write("<script> alert('Country Name  already exists')</script>");

                    }
                }
               
            }
        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;

        }
       
    }

    protected void btnCancel_Click(object sender, EventArgs e)
    {
        txtCountry.Text = "";
        txtContinent.Text = "";
        txtAlphabet.Text = "";
        txtLline.Text = "";
        txtMobile.Text = "";

    }

    public void ShowCountry()
    {
        try
        {
            using (SqlConnection conn = new SqlConnection(ctr))
            {
                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter("select * from VoIPCountryRateDetails  ", conn);
                DataSet ds = new DataSet();
                da.Fill(ds, "VoIPCountryRateDetails");
                GridView1.DataSource = ds;
                GridView1.DataBind();
                SqlCommand cmd = new SqlCommand("select COUNT(*) from VoIPCountryRateDetails", conn);
                int intCount = int.Parse(cmd.ExecuteScalar().ToString());
                lblRecCount.Text = intCount.ToString();
            }

        }
        catch (Exception ex)
        {
            lblException1.Visible = true;
            lblException1.Text = "ERROR :" + ex.Message;


        }
        finally
        {
            // conn.Close(); //
        }

    }
    protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        try
        {
            using (SqlConnection conn = new SqlConnection(ctr))
            {
                conn.Open();
                int cid = (int)GridView1.DataKeys[e.RowIndex].Value;
                TextBox country = (TextBox)GridView1.Rows[e.RowIndex].Cells[1].FindControl("txtcountry");
                TextBox continent = (TextBox)GridView1.Rows[e.RowIndex].Cells[2].FindControl("txtcontinent");
                TextBox alphabet = (TextBox)GridView1.Rows[e.RowIndex].Cells[3].FindControl("txtalphabet");
                FileUpload Fname = (FileUpload)GridView1.Rows[e.RowIndex].Cells[4].FindControl("FileUpload2");
                TextBox ratel = (TextBox)GridView1.Rows[e.RowIndex].Cells[5].FindControl("txtratel");
                TextBox ratem = (TextBox)GridView1.Rows[e.RowIndex].Cells[6].FindControl("txtratem");

                if ((Fname.PostedFile.FileName != null) && (Fname.PostedFile.ContentLength > 0))
                {
                    string imagePath = System.IO.Path.GetFileName(Fname.PostedFile.FileName);
                    string image = "~\\ImageUpload\\" + imagePath;
                    string SaveLocation = Server.MapPath("ImageUpload") + "\\" + imagePath;


                    SqlCommand cmd = new SqlCommand("UPDATE VoIPCountryRateDetails  SET Country = @Country  ,Continent = @Continent , Alphabet= @Alphabet,ImagePath =@ImagePath, FlagImage = @FlagImage ,RateL =@RateL ,RateM =@RateM WHERE CID = @CID", conn);
                    cmd.Parameters.AddWithValue("@Country", country.Text);
                    cmd.Parameters.AddWithValue("@Continent", continent.Text);
                    cmd.Parameters.AddWithValue("@Alphabet", alphabet.Text);
                    cmd.Parameters.AddWithValue("@ImagePath", imagePath);
                    cmd.Parameters.AddWithValue("@FlagImage", image);
                    cmd.Parameters.AddWithValue("@RateL", ratel.Text);
                    cmd.Parameters.AddWithValue("@RateM", ratem.Text);
                    cmd.Parameters.AddWithValue("@CID", cid);
                   
                    //SqlCommand cmd = new SqlCommand(strSql, conn);
                    cmd.ExecuteNonQuery();

                    try
                    {
                        Fname.PostedFile.SaveAs(SaveLocation);
                        ShowCountry();
                    }
                    catch (Exception ex)
                    {
                        Response.Write("Error: " + ex.Message);
                    }

                    lblException.Visible = true;
                    lblException.Text = "Country Details Updated Succesfully";
                    Response.Redirect("~/Admin/VoIPCountryRateDeatils.aspx");
                    ShowCountry();
                }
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
    protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        try
        {
            //conn.Open();
            int cid = (int)GridView1.DataKeys[e.RowIndex].Value; using (SqlConnection conn = new SqlConnection(ctr))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("Delete From  VoIPCountryRateDetails where  CID =" + cid + "", conn);
                cmd.ExecuteNonQuery();
            }
            GridView1.EditIndex = -1;
            ShowCountry();
        }
        catch (Exception ex)
        {
            lblException1.Visible = true;
            lblException1.Text = "ERROR :" + ex.Message;

        }
        finally
        {
            //
        }


    }

    protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
    {
        GridView1.EditIndex = e.NewEditIndex;
        ShowCountry();
    }
    protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
        GridView1.EditIndex = -1;
        ShowCountry();
    }
    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GridView1.PageIndex = e.NewPageIndex;
        ShowCountry();
    }
}
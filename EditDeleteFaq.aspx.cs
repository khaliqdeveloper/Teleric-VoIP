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

public partial class EditDeleteFaq : System.Web.UI.Page
{
    // SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    protected void Page_Load(object sender, EventArgs e)
    {
        // conn.Open();
        if (!IsPostBack)
        {


            if (Session["AdminId"] == null && Session["loginName"] == null)
            {
                //strAdminId = "null";
                Response.Redirect("~/AdminLogin.aspx");
            }
            else { ShowFAQ(); }

        }

    }
    public void ShowFAQ()
    {
        try
        {
            //if (conn.State != ConnectionState.Open)
            //{
            //    conn.Open();
            //}
            using (SqlConnection conn = new SqlConnection(ctr))
            {
                SqlDataAdapter da = new SqlDataAdapter("select  FaqId,CityName,Question,Answer from Faq", conn);
                DataSet ds = new DataSet();
                conn.Open();
                da.Fill(ds, "Faq");
                GridView1.DataSource = ds;
                GridView1.DataBind();
                SqlCommand cmd = new SqlCommand("select COUNT(*) from Faq", conn);
                int intCount = int.Parse(cmd.ExecuteScalar().ToString());
                lblRecCount.Text = intCount.ToString();
            }


        }
        catch (Exception ex)
        {
            lblException1.Visible = true;
            lblException1.Text = "ERROR :" + ex.Message;


        }
        //finally
        //{
        //    // conn.Close(); //
        //}

    }

    protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        try
        {



            int FID = (int)GridView1.DataKeys[e.RowIndex].Value;
            TextBox city = (TextBox)GridView1.Rows[e.RowIndex].Cells[2].FindControl("txtcity");
            TextBox question = (TextBox)GridView1.Rows[e.RowIndex].Cells[3].FindControl("txtquestion");
            TextBox answer = (TextBox)GridView1.Rows[e.RowIndex].Cells[4].FindControl("txtanswer");

            using (SqlConnection conn = new SqlConnection(ctr))
            {
                SqlCommand cmd = new SqlCommand("UPDATE Faq  SET CityName = @CityName, Question = @Question , Answer = @Answer WHERE FaqId = @FaqId", conn);
                cmd.Parameters.AddWithValue("@CityName", city.Text.Trim());
                cmd.Parameters.AddWithValue("@Question", question.Text.Trim());
                cmd.Parameters.AddWithValue("@Answer", answer.Text.Trim());
                cmd.Parameters.AddWithValue("@FaqId", FID);

                conn.Open();
                cmd.ExecuteNonQuery();
                GridView1.EditIndex = -1;
                ShowFAQ();
                lblException1.Visible = true;
                lblException1.Text = "Updated Successfully";
            }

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
    protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        try
        {
            //conn.Open();
            int FId = (int)GridView1.DataKeys[e.RowIndex].Value;
            using (SqlConnection conn = new SqlConnection(ctr))
            {
                SqlCommand cmd = new SqlCommand("Delete From  Faq where  FaqId =" + FId + "", conn);
                conn.Open();
                cmd.ExecuteNonQuery();
                GridView1.EditIndex = -1;
                ShowFAQ();
            }

        }
        catch (Exception ex)
        {
            lblException1.Visible = true;
            lblException1.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "EditDeleteFaq.aspx.cs", "GridView1_RowDeleting");
            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','EditDeletePackageDetails.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','GridView1_RowDeleting'", conn);
            //cmd.ExecuteNonQuery();
        }
        //finally
        //{
        //    //
        //}


    }

    protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
    {
        GridView1.EditIndex = e.NewEditIndex;
        ShowFAQ();
    }
    protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
        GridView1.EditIndex = -1;
        ShowFAQ();
    }



    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GridView1.PageIndex = e.NewPageIndex;
        ShowFAQ();
    }

}
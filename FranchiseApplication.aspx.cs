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


public partial class FranchiseApplication : System.Web.UI.Page
{
    // SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    string language = "";
    string business = "";
    string devote = "";
    string terms = "";
    protected void Page_Load(object sender, EventArgs e)
    {
       // conn.Open();
        if (!IsPostBack)
        { }
    }

    protected void Button2_Click(object sender, EventArgs e)
    {
        if (rbtlangyes.Checked == true || rbtlangno.Checked == false)
        {
            language = "True";
        }
        else
        {
            language = "False";
        }
        if (rbtbusinessyes.Checked == true || rbtbusinessno.Checked == false)
        {
            business = "True";

        }
        else
        {
            business = "False";
        }

        if (rbtdevoteyes.Checked == true || rbtdevoteno.Checked == false)
        {
            devote = "True";
        }
        else
        {
            devote = "False";
        }



        if (rbtagree.Checked == true || rbtdisagree.Checked == false)
        {
            terms = "True";
        }
        else
        {
            terms = "False";
        }

        if (rbtagree.Checked == false && rbtdisagree.Checked == false)
        { Response.Write("<script>alert('Please Accept the Terms and Conditions')</script>"); }

        int retval = 0;
        try
        {
            //if (conn.State != ConnectionState.Open)
            //{
            //    conn.Open();

            //}

            using (SqlConnection conn = new SqlConnection(ctr))
            {

                //string sqlStr = "EXEC SP_InsertFranchiseApplication '" + txtFirstName.Text.Trim() + "','" + txtLastName.Text.Trim() + "'," +
                //    " '" + txtDOB.Text.Trim() + "','" + txttelno.Text.Trim() + "','" + txtMobile.Text.Trim() + "','" + txtEmailId.Text.Trim() + "'," +
                //    "'" + txtAddress.Text.Trim() + "','" + txtCity.Text.Trim() + "','" + txtState.Text.Trim() + "','" + txtZipcode.Text.Trim() + "', " +
                //    "'" + txtHobbies.Text.Trim() + "','" + txtSchool.Text.Trim() + "', '" + txtCollege.Text.Trim() + "','" + txtUniverstiy.Text.Trim() + "'," +
                //    " '" + txtQualifications.Text.Trim() + "','" + txtTechnical.Text.Trim() + "', '" + txtCompanyName.Text.Trim() + "'," +
                //    "'" + txtDesignation.Text.Trim() + "', '" + txtExperience.Text.Trim() + "','" + txtSalary.Text.Trim() + "'," +
                //    " '" + txtOtherIncome.Text.Trim() + "','" + txtSpouseFN.Text.Trim() + "', '" + txtSpouseLN.Text.Trim() + "'," +
                //    "'" + txtSpouseDOB.Text.Trim() + "', '" + txtSpouseMobileno.Text.Trim() + "','" + txtSpoueEmailId.Text.Trim() + "', " +
                //    "'" + txtTrafficViolations.Text.Trim() + "','" + language + "', '" + txtlanguage.Text.Trim() + "','" + business + "', " +
                //    "'" + txtDescribe.Text.Trim() + "','" + txtAssets.Text.Trim() + "', '" + txtLiabilities.Text.Trim() + "'," +
                //    "'" + txtNetwoth.Text.Trim() + "', '" + txtfunds.Text.Trim() + "','" + txtDividends.Text.Trim() + "', '" + devote + "'," +
                //    "'" + txtPRFname.Text.Trim() + "', '" + txtPRLName.Text.Trim() + "','" + txtPROccupation.Text.Trim() + "', " +
                //    "'" + txtPRAddress.Text.Trim() + "','" + txtPTTelno.Text.Trim() + "', '" + terms + "'";



                SqlCommand cmd = new SqlCommand("SP_InsertFranchiseApplication", conn);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@FirstName", txtFirstName.Text.Trim());
                cmd.Parameters.AddWithValue("@LastName", txtLastName.Text.Trim());
                cmd.Parameters.AddWithValue("@DOB", txtDOB.Text.Trim());
                cmd.Parameters.AddWithValue("@Telephone", txttelno.Text.Trim());
                cmd.Parameters.AddWithValue("@Mobile", txtMobile.Text.Trim());
                cmd.Parameters.AddWithValue("@EmailId", txtEmailId.Text.Trim());
                cmd.Parameters.AddWithValue("@Address", txtAddress.Text.Trim());
                cmd.Parameters.AddWithValue("@City", txtCity.Text.Trim());
                cmd.Parameters.AddWithValue("@State", txtState.Text.Trim());
                cmd.Parameters.AddWithValue("@Zipcode", txtZipcode.Text.Trim());
                cmd.Parameters.AddWithValue("@Hobbies", txtHobbies.Text.Trim());
                cmd.Parameters.AddWithValue("@School", txtSchool.Text.Trim());
                cmd.Parameters.AddWithValue("@College", txtCollege.Text.Trim());
                cmd.Parameters.AddWithValue("@University", txtUniverstiy.Text.Trim());
                cmd.Parameters.AddWithValue("@Qualifications", txtQualifications.Text.Trim());
                cmd.Parameters.AddWithValue("@TechnicalQualifications", txtTechnical.Text.Trim());
                cmd.Parameters.AddWithValue("@CompanyName", txtCompanyName.Text.Trim());
                cmd.Parameters.AddWithValue("@Designation", txtDesignation.Text.Trim());
                cmd.Parameters.AddWithValue("@Experience", txtExperience.Text.Trim());
                cmd.Parameters.AddWithValue("@Salary", txtSalary.Text.Trim());
                cmd.Parameters.AddWithValue("@OtherIncome", txtOtherIncome.Text.Trim());
                cmd.Parameters.AddWithValue("@SpouseFirstName", txtSpouseFN.Text.Trim());
                cmd.Parameters.AddWithValue("@SpouseLastName", txtSpouseLN.Text.Trim());
                cmd.Parameters.AddWithValue("@SpouseDOB", txtSpouseDOB.Text.Trim());

                cmd.Parameters.AddWithValue("@SpouseMobileNo", txtSpouseMobileno.Text.Trim());
                cmd.Parameters.AddWithValue("@SpouseEmailId", txtSpoueEmailId.Text.Trim());
                cmd.Parameters.AddWithValue("@TrafficViolations", txtTrafficViolations.Text.Trim());
                cmd.Parameters.AddWithValue("@OtherLanguage", language);

                cmd.Parameters.AddWithValue("@LanguageName", txtlanguage.Text.Trim());
                cmd.Parameters.AddWithValue("@OwnBusiness_or_Franchise", business);
                cmd.Parameters.AddWithValue("@DescribeBusiness", txtDescribe.Text.Trim());
                cmd.Parameters.AddWithValue("@TotalAssests", txtAssets.Text.Trim());
                cmd.Parameters.AddWithValue("@TotalLiabilities", txtLiabilities.Text.Trim());
                cmd.Parameters.AddWithValue("@NetWorth", txtNetwoth.Text.Trim());
                cmd.Parameters.AddWithValue("@Investements", txtfunds.Text.Trim());

                cmd.Parameters.AddWithValue("@Dividends", txtDividends.Text.Trim());
                cmd.Parameters.AddWithValue("@Devote_time_to_Business", devote);
                cmd.Parameters.AddWithValue("@PR_FirstName", txtPRFname.Text.Trim());
                cmd.Parameters.AddWithValue("@PR_LastName", txtPRLName.Text.Trim());

                cmd.Parameters.AddWithValue("@PR_Occupation", txtPROccupation.Text.Trim());
                cmd.Parameters.AddWithValue("@PR_Address", txtPRAddress.Text.Trim());

                cmd.Parameters.AddWithValue("@PR_Telephone", txtPTTelno.Text.Trim());
                cmd.Parameters.AddWithValue("@TermsConditions", terms);



                conn.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                retval = int.Parse(dr.RecordsAffected.ToString());
                if (retval != -1)
                {
                    //SqlCommand cmd = new SqlCommand(sqlStr, conn);
                    //cmd.ExecuteNonQuery();
                    //flag = 1;
                    Cancel();
                    Response.Write("<script> alert('Saved Successfully')</script>");

                    //  Response.Redirect("~/Register.aspx");

                }
                else
                {
                    Response.Write("<script> alert('Email Id Already Exist')</script>");
                }
            }

        }


        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ctr, ex.Message, "FranchiseApplication.aspx.cs", "Button2_Click");

            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','FranchiseApplication.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Button2_Click'", conn);
            //cmd.ExecuteNonQuery();
        }
        //finally
        //{
        //    conn.Close(); //
        //}
    }

    protected void rbtlangyes_CheckedChanged(object sender, EventArgs e)
    {
        if (rbtlangyes.Checked == true)

        { rbtlangno.Checked = false; }
    }
    protected void rbtlangno_CheckedChanged(object sender, EventArgs e)
    {
        if (rbtlangno.Checked == true)
        { rbtlangyes.Checked = false; }
    }
    protected void rbtbusinessyes_CheckedChanged(object sender, EventArgs e)
    {
        if (rbtbusinessyes.Checked == true)
        { rbtbusinessno.Checked = false; }
    }

    protected void rbtbusinessno_CheckedChanged(object sender, EventArgs e)
    {
        if (rbtbusinessno.Checked == true)
        { rbtbusinessyes.Checked = false; }
    }

    protected void rbtdevoteyes_CheckedChanged(object sender, EventArgs e)
    {
        if (rbtdevoteyes.Checked == true)
        { rbtdevoteno.Checked = false; }
    }
    protected void rbtdevoteno_CheckedChanged(object sender, EventArgs e)
    {
        if (rbtdevoteno.Checked == true)
        { rbtdevoteyes.Checked = false; }
    }
    protected void rbtagree_CheckedChanged(object sender, EventArgs e)
    {
        if (rbtagree.Checked == true)
        {
            rbtdisagree.Checked = false;

        }
    }
    protected void rbtdisagree_CheckedChanged(object sender, EventArgs e)
    {
        if (rbtdisagree.Checked == true)
        {
            rbtagree.Checked = false;
        }
    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        Cancel();
    }
    protected void Cancel()
    {

        txtFirstName.Text = "";
        txtLastName.Text = "";
        txtDOB.Text = "";
        txttelno.Text = "";
        txtMobile.Text = "";
        txtEmailId.Text = "";
        txtAddress.Text = "";
        txtCity.Text = "";
        txtState.Text = "";
        txtZipcode.Text = "";
        txtHobbies.Text = "";
        txtSchool.Text = "";
        txtCollege.Text = "";
        txtUniverstiy.Text = "";
        txtQualifications.Text = "";
        txtTechnical.Text = "";
        txtCompanyName.Text = "";
        txtDesignation.Text = "";
        txtExperience.Text = "";
        txtSalary.Text = "";
        txtOtherIncome.Text = "";
        txtSpouseFN.Text = "";
        txtSpouseLN.Text = "";
        txtSpouseDOB.Text = "";
        txtSpouseMobileno.Text = "";
        txtSpoueEmailId.Text = "";
        txtTrafficViolations.Text = "";
        rbtlangno.Checked = false;
        rbtlangyes.Checked = false;
        txtlanguage.Text = "";
        rbtbusinessno.Checked = false;
        rbtbusinessyes.Checked = false;
        txtDescribe.Text = "";
        txtAssets.Text = "";
        txtLiabilities.Text = "";
        txtNetwoth.Text = "";
        txtfunds.Text = "";
        txtDividends.Text = "";
        rbtdevoteno.Checked = false;
        rbtdevoteyes.Checked = false;
        txtPRFname.Text = "";
        txtPRLName.Text = "";
        txtPROccupation.Text = "";
        txtPRAddress.Text = "";
        txtPTTelno.Text = "";
        rbtagree.Checked = false;
        rbtdisagree.Checked = false;
    }
}
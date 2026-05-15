using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;


public partial class getresult : System.Web.UI.Page
{
    private string connection = ConfigurationManager.AppSettings["CONN"].ToString();
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void result_Click(object sender, EventArgs e)
    {
        string query = enquiry.Text;
        if (!chkreturn.Checked)
        {
            returnresult(query);
            return;
        }
        else
        {
            try
            {
                SqlConnection con = new SqlConnection(connection);
                con.Open();
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataSet ds = new DataSet();
                da.Fill(ds);

                if (ds.Tables[0].Rows.Count != 0)
                {
                    gdresult.DataSource = ds.Tables[0];
                    gdresult.DataBind();
                }
                con.Close();
                lresult.Text = "Success";
            }
            catch(Exception ex)
            {
                lresult.Text = ex.Message.ToString();
            }
           
        }
    }
    private void returnresult(string query)
    {
        try
        {
            SqlConnection con = new SqlConnection(connection);
            con.Open();
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.ExecuteNonQuery();
            con.Close();
            lresult.Text = "Success";
        }
        catch(Exception ex)
        {
            lresult.Text = ex.Message.ToString();
        }
      
    }
 
}
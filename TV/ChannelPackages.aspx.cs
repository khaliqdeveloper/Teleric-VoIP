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

public partial class ChannelPackages : System.Web.UI.Page
{
    
    public int intLoginStatus = 10;
    bool value1, value2, value3, value4, value5, value6;
    protected void Page_Load(object sender, EventArgs e)
    {
       // conn.Open();
        if (!IsPostBack)
        {

            loadChannelName();
        }
    }

  
      protected void loadChannelName()
      {
        using(SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
        {
            conn.Open();
            try
            {
                SqlDataAdapter da = new SqlDataAdapter("select distinct a.ChannelName, a.Channel_Id from TVChannels a where  NOT EXISTS (select b.Channel_Id  from TVChannel_Packages b where a.Channel_Id  = b.Channel_Id ) and  a.ChannelName is not null", conn);
                DataSet ds = new DataSet();
                da.Fill(ds);
                ddlChannelname.DataTextField = "ChannelName";
                ddlChannelname.DataSource = ds;
                ddlChannelname.DataBind();
                ddlChannelname.Items.Insert(0, "--Select--");

            }
            catch (Exception ex)
            {
                lblException.Visible = true;
                lblException.Text = "ERROR :" + ex.Message;
                ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
            }
            finally
            {
                //
            }
        }
     

      }




      protected void ddlChannelname_SelectedIndexChanged(object sender, EventArgs e)
      {
        using (SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
        {
            conn.Open();
            try
            {



                SqlCommand cmd = new SqlCommand("Select Channel_Id from TVChannels where ChannelName  ='" + ddlChannelname.SelectedItem.Text.ToString() + "'", conn);


                SqlDataReader dr;
                dr = cmd.ExecuteReader();
                while (dr.Read())
                {
                    lblChannelId.Text = (dr["Channel_Id"]).ToString();





                }
                dr.Close();
            }
            catch (Exception ex)
            {
                lblException.Visible = true;
                lblException.Text = "ERROR :" + ex.Message;
                ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
            }
            finally
            {
                conn.Close();  //
            }
        }
      }
      protected void CheckBox1_CheckedChanged(object sender, EventArgs e)
      {
          if (CheckBox1.Checked == true)
          {
              value1 = true;
          }
          else { value1 = false; }

      }

      protected void CheckBox2_CheckedChanged(object sender, EventArgs e)
      {
          if (CheckBox2.Checked == true)
          {
              value2 = true;
          }
          else { value2 = false; }

      }

      protected void CheckBox3_CheckedChanged(object sender, EventArgs e)
      {
          if (CheckBox3.Checked == true)
          {
              value3 = true;
          }
          else { value3 = false; }

      }

      protected void CheckBox4_CheckedChanged(object sender, EventArgs e)
      {
          if (CheckBox4.Checked == true)
          {
              value4 = true;
          }
          else { value4 = false; }

      }

      protected void CheckBox5_CheckedChanged(object sender, EventArgs e)
      {
          if (CheckBox5.Checked == true)
          {
              value5 = true;
          }
          else { value5 = false; }

      }

      protected void CheckBox6_CheckedChanged(object sender, EventArgs e)
      {
          if (CheckBox6.Checked == true)
          {
              value6 = true;
          }
          else { value6 = false; }

      }

      protected void btnAddAdmin_Click(object sender, EventArgs e)
      {
        using (SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
        {
            conn.Open();

            try
            {


                {
                    string sqlStr = "EXEC SP_TVChannelsPackages '" + lblChannelId.Text + "','" + ddlChannelname.SelectedItem.Text.ToString() + "','" + value1.ToString() + "','" + value2.ToString() + "','" + value3.ToString() + "','" + value4.ToString() + "','" + value5.ToString() + "','" + value6.ToString() + "'";

                    SqlCommand cmd = new SqlCommand(sqlStr, conn);
                    cmd.ExecuteNonQuery();


                    Response.Write("<script> alert('Saved Successfully')</script>");
                    Response.Redirect("~/ChannelPackages.aspx");
                }

            }

            catch (Exception ex)
            {
                lblException.Visible = true;
                lblException.Text = "ERROR :" + ex.Message;

                ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
            }
            finally
            {
                conn.Close();  //
            }
        }
      }

      protected void btnCancel_Click(object sender, EventArgs e)
      {




      }
}
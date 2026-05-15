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


public partial class Modem : System.Web.UI.Page
{
    //SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    protected void Page_Load(object sender, EventArgs e)
    {
        if(!IsPostBack)
        {
            string price = Session["price"].ToString();
            TextBox1.Text = Convert.ToDouble(price).ToString("#0.00");
            Label10.Text = Convert.ToDouble(price).ToString("#0.00");
            totPrice.InnerHtml = Convert.ToDouble(price).ToString("#0.00");
            GetModemPrice();
        }
    }
    
    protected void RadioButton_CheckedChanged(object sender, System.EventArgs e)
    {
        if (ModemOption.SelectedValue == "rbtBuy")
        {
            TextBox2.Text = Convert.ToDouble(PurchasePrice.Value).ToString("#0.00");
            string total = Convert.ToString(Convert.ToDouble(TextBox1.Text) + Convert.ToDouble(TextBox2.Text));
            Label10.Text = Convert.ToDouble(total).ToString("#0.00");
            totPrice.InnerHtml =  Convert.ToDouble(total).ToString("#0.00");
            ShowPurchaseDiscount();
        }
        else if (ModemOption.SelectedValue == "rbtLease")
        {
            TextBox2.Text = Convert.ToDouble(LeasePrice.Value).ToString("#0.00");
            string total = Convert.ToString(Convert.ToDouble(TextBox1.Text) + Convert.ToDouble(TextBox2.Text));
            Label10.Text = Convert.ToDouble(total).ToString("#0.00");
            totPrice.InnerHtml =  Convert.ToDouble(total).ToString("#0.00");
            //Session["total"] = Label10.Text.ToString();
            ShowLeaseDiscount();
        }
    }
    protected void ShowPurchaseDiscount()
    {
       // double combodiscount = (Convert.ToDouble(Session["price"].ToString()) - Convert.ToDouble(Session["comboprice"].ToString()));
        if (hdnPromo.Value == "True")
        {
          
                totLess.InnerHtml = Convert.ToDouble(PurchasePrice.Value).ToString("#0.00");
                FinalAmount.InnerHtml = Convert.ToDouble(Session["price"].ToString()).ToString("#0.00");
                Session["total"] = Convert.ToDouble(Session["price"].ToString());
           
        }
        else
        {
                totLess.InnerHtml = Convert.ToDouble("0").ToString("#0.00");
                FinalAmount.InnerHtml = (Convert.ToDouble(Session["price"].ToString()) + Convert.ToDouble(PurchasePrice.Value)).ToString("#0.00");
                Session["total"] = (Convert.ToDouble(Session["price"].ToString()) + Convert.ToDouble(PurchasePrice.Value));
          
        }
    }
    protected void ShowLeaseDiscount()
    {
       // double combodiscount = (Convert.ToDouble(Session["price"].ToString()) - Convert.ToDouble(Session["comboprice"].ToString()));
        if (hdnPromo.Value == "True")
        {
           
                totLess.InnerHtml =  Convert.ToDouble(LeasePrice.Value).ToString("#0.00");
                FinalAmount.InnerHtml = Convert.ToDouble(Session["price"].ToString()).ToString("#0.00");
                Session["total"] = Convert.ToDouble(Session["price"].ToString());           
        }
        else
        {            
                totLess.InnerHtml = Convert.ToDouble("0").ToString("#0.00");
                FinalAmount.InnerHtml = (Convert.ToDouble(Session["price"].ToString()) + Convert.ToDouble(LeasePrice.Value)).ToString("#0.00");
                Session["total"] = (Convert.ToDouble(Session["price"].ToString()) + Convert.ToDouble(LeasePrice.Value));
         }
    }
    protected void GetModemPrice()
    {
        try
        {
           //conn.Open();
           using(SqlConnection conn= new SqlConnection(ctr))
            {
                string txtQuery = "Select * from Modem";
                SqlCommand myCommand = new SqlCommand(txtQuery, conn);
                myCommand.CommandType = CommandType.Text;
                conn.Open();
                SqlDataReader Dr = myCommand.ExecuteReader();
                if (Dr.HasRows)
                {
                    Dr.Read();
                    lblModemPurchase.Text = "$" + Convert.ToDouble(Dr["PurchasePrice"].ToString()).ToString("#0.00");
                    lblModemLease.Text = "$" + Convert.ToDouble(Dr["LeasePrice"].ToString()).ToString("#0.00");
                    hdnPromo.Value = Dr["IsPromotion"].ToString();
                    PromoStart.Value = Dr["PromotionStartDate"].ToString();
                    PromoEnd.Value = Dr["PromotionEndDate"].ToString();
                    PurchasePrice.Value = Dr["PurchasePrice"].ToString();
                    LeasePrice.Value = Dr["LeasePrice"].ToString();
                    dvOffer.InnerHtml = "<b>Start Date:</b> " + Convert.ToDateTime(Dr["PromotionStartDate"].ToString()).ToString("MM/dd/yyyy") + "<br><b>End Date:</b> " + Convert.ToDateTime(Dr["PromotionEndDate"].ToString()).ToString("MM/dd/yyyy");
                    DateTime DT = DateTime.Now;
                    int day = (Convert.ToDateTime(Dr["PromotionEndDate"].ToString()) - DT).Days;
                    if (hdnPromo.Value == "True" && day > 0)
                    {
                        dvOfferArea.Visible = true;
                    }
                }
                if (!Dr.IsClosed)
                {
                    Dr.Close();
                }
            }
            
        }
        catch (Exception ex)
        {

        }
        //finally
        //{
        //    conn.Close();
        //}
    }
   
    protected void Button1_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/checkout.aspx");
    }

}
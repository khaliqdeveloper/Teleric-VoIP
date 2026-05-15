using System;
using System.Collections.Generic;
using System.Configuration;
//using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class FreeTrial : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

        
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        try
        {
            SendMail mail = new SendMail();
            
            mail.Mail(
            ConfigurationManager.AppSettings["FROM"],
           ConfigurationManager.AppSettings["FROM"],
            //  mail.CC.Add(cc);
            "Iteleric - Free Trial",
            "<h1>" + txtName.Text.Trim() + " has requested for Free Trial Subscrition</h1><br/><h2>Customer Name: " + txtName.Text.ToString() + "</h2><br/><h2>Customer Email: " + txtEmail.Text.ToString() + "</h2>",
            true,
            ConfigurationManager.AppSettings["SMTP"],
           Convert.ToInt32(ConfigurationManager.AppSettings["PORT"]),
            ConfigurationManager.AppSettings["FROM"],
            ConfigurationManager.AppSettings["PASSWORD"]);
            Response.Redirect("/MailSent.html");
        }catch (Exception ex)
        {
            Response.Write("<h3 style='padding:1%;' class='text-danger danger'>"+ex.Message+"</h3>");
        }
        
    }
}
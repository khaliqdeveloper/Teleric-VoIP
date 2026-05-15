using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class test : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        string program = string.Empty;
        foreach (ListItem prog in CheckBoxList1.Items)
        {
            

            if (prog.Selected)
                program += string.Format("{0} <br />", prog.Text);
         Label2.Text = string.Format("You have Selected : <br /> {0}", program);

         //if (Label2.Text == "Internet")
         //{
         //    Panel1.Visible = true;
         //}  
            
        }
       
    }
}
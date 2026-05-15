using System;
using System.Collections.Generic;

using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;


public partial class Newtest : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void Button1_Click(object sender, System.EventArgs e)
   {
       string search = TextBox1.Text;
       string[] files = Directory.GetFiles(@"\\ftp://Teladmin@74.208.42.230/iteleric.com/", "*.*", SearchOption.AllDirectories);
       int Flag = 0;
       string dir = @"\ftp://Teladmin@74.208.42.230/iteleric.com/";
       string[] files1;
       int numFiles;
       files1 = Directory.GetFiles(dir);
       numFiles = files.Length;
       Response.Write("Files searched : " + numFiles + "<br>");
       for (int i = 0; i < numFiles; i++)
       {


           string file = files[i].ToString();

           int file1 = file.IndexOf(search, StringComparison.CurrentCultureIgnoreCase);
           if (file1 != -1)
           {
               Response.Write("<br>" + file);
               //Response.Write("<div style='position:absolute;top:" + file + "px;left:" +  "px'>"+file! + "</div>");
               Flag = 1;

           }




       }
       if (Flag == 0)
       {
           Response.Write("No Matches Found");
       }
   }
}
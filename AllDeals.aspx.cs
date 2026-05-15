using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class AllDeals : System.Web.UI.Page
{
    //  SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    private string ctr = ConfigurationManager.AppSettings["CONN"].ToString();
    int intCount = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            string sqlQuery = " Where Internet <>'' and TV <> '' and Phone='' and HomeSecurity=''";
            ShowPackages(sqlQuery);
        }
    }
    public void ShowPackages(string filterParameter)
    {
        try
        {
            string strSql = "";
            if (filterParameter == "")
            {
                strSql = "Select * from ComboOffer order by id";
            }
            else
            {
                strSql = "Select * from ComboOffer " + filterParameter + " order by id";
            }
            //if (conn.State != ConnectionState.Open)
            //{
            //    conn.Open();
            //}
            using (SqlConnection conn = new SqlConnection(ctr))
            {
                SqlDataAdapter da = new SqlDataAdapter(strSql, conn);
                DataSet ds = new DataSet();
                conn.Open();
                da.Fill(ds, "offer");
                ListView1.DataSource = ds.Tables["offer"];
                ListView1.DataBind();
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




    protected void chkServices_SelectedIndexChanged(object sender, EventArgs e)
    {
        string sqlQuery = "Where ";
        //string chkboxlistValue = "";
        string[,] arrPackage = new string[,]
        {
            {"Internet","=''"},
            {"TV","=''"},
            {"Phone","=''"},
            {"HomeSecurity","=''"},
        };
        int i = 0;
        foreach (ListItem val in chkServices.Items)
        {
            if (val.Selected)
            {
                for (int j = 0; j < 4; j++)
                {
                    if (arrPackage[j, 0] == val.Value)
                    {
                        arrPackage[j, 1] = "<> ''";
                    }
                }
                // chkboxlistValue += val.Value + ",";
                i++;
            }
        }
        if (i == 0)
        {
            sqlQuery = sqlQuery + " Internet <>'' and TV <> '' and Phone='' and HomeSecurity=''";
            ShowPackages(sqlQuery);
        }
        else if (i == 1)
        {
            ShowPackages("");
        }
        else if (i > 1)
        {
            sqlQuery = sqlQuery + arrPackage[0, 0] + " " + arrPackage[0, 1];
            sqlQuery = sqlQuery + " and " + arrPackage[1, 0] + " " + arrPackage[1, 1];
            sqlQuery = sqlQuery + " and " + arrPackage[2, 0] + " " + arrPackage[2, 1];
            sqlQuery = sqlQuery + " and " + arrPackage[3, 0] + " " + arrPackage[3, 1];
            ShowPackages(sqlQuery);
        }


    }
}
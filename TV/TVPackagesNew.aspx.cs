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

public partial class TV_TVPackages : System.Web.UI.Page
{
       SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]);
    protected void Page_Load(object sender, EventArgs e)
    {
        using (conn)
        {
            conn.Open();
            LoadDataListDetails();
            PopularDataListDetails();
            PremierDataListDetails();
            //LoadDataListDetails1();
            SportsDataListDetails();
            EntertainmentDataListDetails();
            KidsfamilyDataListDetails();
            NewsDataListDetails();
            LocalDataListDetails();
            PremiumsDataListDetails();
            MoviesDataListDetails();
            MusicDataListDetails();
            BonousChannelEconomy();
            BonusChannelPopular();
            BonusChannelPremier();
            PriceChannelEconomy();
            PriceChannelPopular();
            PriceChannelPremier();
            ChannelDataListDetails();
            GetPackagePriceAndTotalChannels();
            conn.Close();
        }
    }
    //economy featured channels
    public void LoadDataListDetails()
    {
        try
        {
            //string packagename = "popular";
            string query = @"Select distinct c.id ChannelId,c.Name ChannelName,c.ImagePath,c.Featuring 
                            from TVChannelsNew c 
                            INNER JOIN TVChannels_Package_Mapping PM
                            ON PM.channelid=c.id
                            and pm.Economy=1
                            where c.Featuring = 1 
                            and c.name is not null";
            SqlCommand cmd = new SqlCommand(query, conn);
           // cmd.Parameters.AddWithValue("@packagename", packagename);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            da.Fill(ds);
            DataList1.DataSource = ds;
            DataList1.DataBind();
           
        }
        catch (Exception ex)
        {
            //  lblException.Visible = true;
            //  lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception ' " + ex.Message + "','Default3.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Page_Load'", conn);
           // cmd.ExecuteNonQuery();
        }
        finally
        {
            //
        }
    }

    public void BonousChannelEconomy()
    {  
        try
        {
          //  string packagename = "Economy";
            string query = @"Select distinct c.id ChannelId,c.Name ChannelName,c.ImagePath,c.BonusChannel 
                            from TVChannelsNew c 
                            INNER JOIN TVChannels_Package_Mapping PM
                            ON PM.channelid=c.id
                            and pm.economy=1
                            where c.BonusChannel = 1 
                            and c.name is not null";
            SqlCommand cmd = new SqlCommand(query, conn);
          //  cmd.Parameters.AddWithValue("@packagename", packagename);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            da.Fill(ds);
            DataList12.DataSource = ds;
            DataList12.DataBind();
           
        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','Default3.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Page_Load'", conn);
            //cmd.ExecuteNonQuery();
        }
        finally
        {

        }


    }

    public void PriceChannelEconomy()
    {
        try
        {
            string packagename = "Economy";
            string query = @"Select distinct p.Id PackageId, 
                            p.Name PackageName, 
                            CAST(p.Price AS VARCHAR(50))  PackageAmount 
                            from TVPackages p 
                            where p.name =@packagename";
            SqlCommand cmd = new SqlCommand(query, conn);
            cmd.Parameters.AddWithValue("@packagename", packagename);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            da.Fill(ds);
            DataList15.DataSource = ds;
            DataList15.DataBind();

        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;
             ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");

            //SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','Default3.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Page_Load'", conn);
            //cmd.ExecuteNonQuery();
        }
        finally
        {

        }


    }
    public void PopularDataListDetails()
    {
        try
        {
            //string packagename = "popular";
            string query = @"Select distinct c.id ChannelId,c.Name ChannelName,c.ImagePath,c.Featuring 
                            from TVChannelsNew c 
                            INNER JOIN TVChannels_Package_Mapping PM
                            ON PM.channelid=c.id
                            and pm.Popular=1
                            where c.Featuring = 1 
                            and c.name is not null";
            SqlCommand cmd = new SqlCommand(query, conn);
            //cmd.Parameters.AddWithValue("@packagename", packagename);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            da.Fill(ds);
            DataList10.DataSource = ds;
            DataList10.DataBind();
        }
        catch (Exception ex)
        {
            //  lblException.Visible = true;
            //  lblException.Text = "ERROR :" + ex.Message;

            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
        }
        finally
        {
            //
        }
    }

    public void BonusChannelPopular()
    {
        try

        {
            //string packagename = "Popular";
            string query = @"Select distinct c.id ChannelId,c.Name ChannelName,c.ImagePath,c.BonusChannel 
                            from TVChannelsNew c 
                            INNER JOIN TVChannels_Package_Mapping PM
                            ON PM.channelid=c.id
                            and pm.popular=1
                            where c.BonusChannel = 1 
                            and c.name is not null";
            SqlCommand cmd = new SqlCommand(query, conn);
           // cmd.Parameters.AddWithValue("@packagename", packagename);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            da.Fill(ds);
            DataList13.DataSource = ds;
            DataList13.DataBind();

        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;

            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
        }
        finally
        {

        }
    }

    public void PriceChannelPopular()
    {

        try
        {
            string packagename = "Popular";
            string query = @"Select distinct p.Id PackageId, 
                            p.Name PackageName, 
                            CAST(p.Price AS VARCHAR(50)) PackageAmount 
                            from TVPackages p 
                            where p.name =@packagename";
            SqlCommand cmd = new SqlCommand(query, conn);
            cmd.Parameters.AddWithValue("@packagename", packagename);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            da.Fill(ds);
            DataList16.DataSource = ds;
            DataList16.DataBind();

        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;

            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
        }
        finally
        {

        }
    } 
    public void BonusChannelPremier()
    {
        try
        {
           // string packagename = "Premier";
            string query = @"Select distinct c.id ChannelId,c.Name ChannelName,c.ImagePath,c.BonusChannel 
                            from TVChannelsNew c 
                            INNER JOIN TVChannels_Package_Mapping PM
                            ON PM.channelid=c.id
                            and pm.Premier=1
                            where c.BonusChannel = 1 
                            and c.name is not null";
            SqlCommand cmd = new SqlCommand(query, conn);
           // cmd.Parameters.AddWithValue("@packagename", packagename);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            da.Fill(ds);
            DataList14.DataSource = ds;
            DataList14.DataBind();

        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;

            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
        }
        finally
        {

        }
    }


    public void PremierDataListDetails()
    {
        try
        {
           // string packagename = "Premier";
            string query = @"Select distinct c.id ChannelId,c.Name ChannelName,c.ImagePath,c.Featuring 
                            from TVChannelsNew c 
                            INNER JOIN TVChannels_Package_Mapping PM
                            ON PM.channelid=c.id
                            and pm.Premier=1
                            where c.Featuring = 1 
                            and c.name is not null";
            SqlCommand cmd = new SqlCommand(query, conn);
          //  cmd.Parameters.AddWithValue("@packagename", packagename);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            da.Fill(ds);
            DataList11.DataSource = ds;
            DataList11.DataBind();
        }
        catch (Exception ex)
        {
            //  lblException.Visible = true;
            //  lblException.Text = "ERROR :" + ex.Message;

            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
        }
        finally
        {
            //
        }
    }

    public void PriceChannelPremier()
    {
        try
        {
            string packagename = "Premier";
            string query = @"Select distinct p.Id PackageId, 
                            p.Name PackageName, 
                            CAST(p.Price AS VARCHAR(50))  PackageAmount 
                            from TVPackages p 
                            where p.name =@packagename";
            SqlCommand cmd = new SqlCommand(query, conn);
            cmd.Parameters.AddWithValue("@packagename", packagename);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            da.Fill(ds);
            DataList17.DataSource = ds;
            DataList17.DataBind();
        }
        catch (Exception ex)
        {
            lblException.Visible = true;
            lblException.Text = "ERROR :" + ex.Message;

            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
        }
        finally
        {

        }
    }
    //public void LoadDataListDetails1()
    //{
    //    try
    //    {

    //        //conn.Open();
    //        SqlDataAdapter da = new SqlDataAdapter("SELECT a.Channel_Id, a.ChannelName, a.ChannelCategory, a.HD, a.imageName,b.Channel_Id, b.ChannelName, b.BasicPlus, b.Economy, b.Starter, b.Preffered, b.PrefferedPlus, b.Premier FROM TVChannels a, TVChannel_Packages b where a.Channel_Id = b.Channel_Id ", conn);
    //        DataSet ds = new DataSet();
    //        da.Fill(ds, "TVChannels");
    //        da.Fill(ds, "TVChannel_Packages");
    //        GridView1.DataSource = ds;
    //        GridView1.DataBind();
    //    }
    //    catch (Exception ex)
    //    {
    //        lblException.Visible = true;
    //        lblException.Text = "ERROR :" + ex.Message;

    //        SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','Channels.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','Page_Load'", conn);
    //        cmd.ExecuteNonQuery();
    //    }
    //    finally
    //    {
    //        //
    //    }
    //}

    //protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    //{
    //    GridView1.PageIndex = e.NewPageIndex;
    //    LoadDataListDetails1();
    //}

    //protected void drpOption_SelectedIndexChanged(object sender, EventArgs e)
    //{

    //    if (drpOption.SelectedItem.Text == "A - Z")
    //    {

    //        SqlDataAdapter da = new SqlDataAdapter("SELECT a.Channel_Id, a.ChannelName, a.ChannelCategory, a.HD, a.imageName,b.Channel_Id, b.ChannelName, b.BasicPlus, b.Economy, b.Starter, b.Preffered, b.PrefferedPlus, b.Premier FROM TVChannels a, TVChannel_Packages b where a.Channel_Id = b.Channel_Id  ORDER BY  a.ChannelName ASC", conn);
    //        DataSet ds = new DataSet();
    //        da.Fill(ds, "TVChannels");
    //        da.Fill(ds, "TVChannel_Packages");
    //        GridView1.DataSource = ds;
    //        GridView1.DataBind();
    //    }

    //    if (drpOption.SelectedItem.Text == "Category")
    //    {

    //        SqlDataAdapter da = new SqlDataAdapter("SELECT a.Channel_Id, a.ChannelName, a.ChannelCategory, a.HD, a.imageName,b.Channel_Id, b.ChannelName, b.BasicPlus, b.Economy, b.Starter, b.Preffered, b.PrefferedPlus, b.Premier FROM TVChannels a, TVChannel_Packages b where a.Channel_Id = b.Channel_Id  ORDER BY  a.ChannelCategory ", conn);
    //        DataSet ds = new DataSet();
    //        da.Fill(ds, "TVChannels");
    //        da.Fill(ds, "TVChannel_Packages");
    //        GridView1.DataSource = ds;
    //        GridView1.DataBind();
    //    }

    //}

    public void SportsDataListDetails()
    {
        try
        {
            string category = "sports";
            string query = @"SELECT C.ID ChannelId, c.Name ChannelName,CC.NAME ChannelCategory, C.ImagePath, C.ImageName,C.Price FROM TVChannelsNew C
                            INNER JOIN TVchannelCategory CC
                            ON CC.ID=C.TvChannelCategoryId where CC.NAME =@category";
            SqlCommand cmd = new SqlCommand(query, conn);
            cmd.Parameters.AddWithValue("@category", category);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            da.Fill(ds);
            DataList2.DataSource = ds;
            DataList2.DataBind();
        }
        catch (Exception ex)
        {
            //  lblException.Visible = true;
            //  lblException.Text = "ERROR :" + ex.Message;

            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
        }
        finally
        {
            //
        }
    }

    public void EntertainmentDataListDetails()
    {
        try
        {
            string category = "ENTERTAINMENT";
            string query = @"SELECT C.ID ChannelId, c.Name ChannelName,CC.NAME ChannelCategory, C.ImagePath, C.ImageName,C.Price FROM TVChannelsNew C
                            INNER JOIN TVchannelCategory CC
                            ON CC.ID=C.TvChannelCategoryId where CC.NAME =@category";
            SqlCommand cmd = new SqlCommand(query, conn);
            cmd.Parameters.AddWithValue("@category", category);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            da.Fill(ds);
            DataList3.DataSource = ds;
            DataList3.DataBind();
        }
        catch (Exception ex)
        {
            //  lblException.Visible = true;
            //  lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
        }
        finally
        {
            //
        }
    }

    public void KidsfamilyDataListDetails()
    {
        try
        {
            string category = "KIDS & FAMILY";
            string query = @"SELECT C.ID ChannelId, c.Name ChannelName,CC.NAME ChannelCategory, C.ImagePath, C.ImageName,C.Price FROM TVChannelsNew C
                            INNER JOIN TVchannelCategory CC
                            ON CC.ID=C.TvChannelCategoryId where CC.NAME =@category";
            SqlCommand cmd = new SqlCommand(query, conn);
            cmd.Parameters.AddWithValue("@category", category);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            da.Fill(ds);
            DataList4.DataSource = ds;
            DataList4.DataBind();
        }
        catch (Exception ex)
        {
            //  lblException.Visible = true;
            //  lblException.Text = "ERROR :" + ex.Message;

            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
        }
        finally
        {
            //
        }
    }

    public void NewsDataListDetails()
    {
        try
        {
            string category = "NEWS";
            string query = @"SELECT C.ID ChannelId, c.Name ChannelName,CC.NAME ChannelCategory, C.ImagePath, C.ImageName,C.Price FROM TVChannelsNew C
                            INNER JOIN TVchannelCategory CC
                            ON CC.ID=C.TvChannelCategoryId where CC.NAME =@category";
            SqlCommand cmd = new SqlCommand(query, conn);
            cmd.Parameters.AddWithValue("@category", category);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            da.Fill(ds);
            DataList5.DataSource = ds;
            DataList5.DataBind();
        }
        catch (Exception ex)
        {
            //  lblException.Visible = true;
            //  lblException.Text = "ERROR :" + ex.Message;

            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
        }
        finally
        {
            //
        }
    }
    public void LocalDataListDetails()
    {
        try
        {
            string category = "LOCAL";
            string query = @"SELECT C.ID ChannelId, c.Name ChannelName,CC.NAME ChannelCategory, C.ImagePath, C.ImageName,C.Price FROM TVChannelsNew C
                            INNER JOIN TVchannelCategory CC
                            ON CC.ID=C.TvChannelCategoryId where CC.NAME =@category";
            SqlCommand cmd = new SqlCommand(query, conn);
            cmd.Parameters.AddWithValue("@category", category);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            da.Fill(ds);
            DataList6.DataSource = ds;
            DataList6.DataBind();
        }
        catch (Exception ex)
        {
            //  lblException.Visible = true;
            //  lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
        }
        finally
        {
            //
        }
    }
    public void PremiumsDataListDetails()
    {
        try
        {
            string category = "PREMIUMS";
            string query = @"SELECT C.ID ChannelId, c.Name ChannelName,CC.NAME ChannelCategory, C.ImagePath, C.ImageName,C.Price FROM TVChannelsNew C
                            INNER JOIN TVchannelCategory CC
                            ON CC.ID=C.TvChannelCategoryId where CC.NAME =@category";
            SqlCommand cmd = new SqlCommand(query, conn);
            cmd.Parameters.AddWithValue("@category", category);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            da.Fill(ds);
            DataList7.DataSource = ds;
            DataList7.DataBind();
        }
        catch (Exception ex)
        {
            //  lblException.Visible = true;
            //  lblException.Text = "ERROR :" + ex.Message;

            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
        }
        finally
        {
            //
        }
    }

    public void MoviesDataListDetails()
    {
        try
        {
            string category = "MOVIES";
            string query = @"SELECT C.ID ChannelId, c.Name ChannelName,CC.NAME ChannelCategory, C.ImagePath, C.ImageName,C.Price FROM TVChannelsNew C
                            INNER JOIN TVchannelCategory CC
                            ON CC.ID=C.TvChannelCategoryId where CC.NAME =@category";
            SqlCommand cmd = new SqlCommand(query, conn);
            cmd.Parameters.AddWithValue("@category", category);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            da.Fill(ds);
            DataList8.DataSource = ds;
            DataList8.DataBind();
        }
        catch (Exception ex)
        {
            //  lblException.Visible = true;
            //  lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
        }
        finally
        {
            //
        }
    }
    public void MusicDataListDetails()
    {
        try
        {
            string category = "MUSIC";
            string query = @"SELECT C.ID ChannelId, c.Name ChannelName,CC.NAME ChannelCategory, C.ImagePath, C.ImageName,C.Price FROM TVChannelsNew C
                            INNER JOIN TVchannelCategory CC
                            ON CC.ID=C.TvChannelCategoryId where CC.NAME =@category";
            SqlCommand cmd = new SqlCommand(query, conn);
            cmd.Parameters.AddWithValue("@category", category);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            da.Fill(ds);
            DataList9.DataSource = ds;
            DataList9.DataBind();
        }
        catch (Exception ex)
        {
            //  lblException.Visible = true;
            //  lblException.Text = "ERROR :" + ex.Message;

            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
        }
        finally
        {
            //
        }
    }

    public void ChannelDataListDetails()
    { 
    
    
     try
        {
            string query = @"SELECT c.id ChannelId, 
                            c.name ChannelName,
                            c.Standalone, 
                            c.ImagePath,
                            ISNULL(PC.Economy,0) Economy,
                            ISNULL(PC.Popular,0) Popular,
                            ISNULL(PC.Premier,0) Premier
                            from TVChannelsNew C
                            LEFT JOIN TVChannels_Package_Mapping PC
                            ON PC.ChannelId=C.ID
                            order by C.Name ASC
                            ";
            SqlCommand cmd = new SqlCommand(query, conn);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            da.Fill(ds);
            DataList18.DataSource = ds;
            DataList18.DataBind();
        }
        catch (Exception ex)
        {
            //  lblException.Visible = true;
            //  lblException.Text = "ERROR :" + ex.Message;
            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
        }
        finally
        {
            //
        }
    
    
    
    
    
    }

   
    protected void Button1_Click(object sender, EventArgs e)
    {
          try
            {
             

                string pname = "Popular";
                //conn.Open();
                SqlCommand cmd = new SqlCommand("Select distinct a.CID, a.ChannelName, a.ChannelImage, b.PackageId,b.PackageName, c.PackageId, c.ChannelId, c.Featuring from  ChannelMaster a, TVPackages b, TVPackageChannel c where a.CID = c.ChannelId and b.PackageId = c.PackageId and b.PackageName ='" + pname.ToString() + "' and a.ChannelName='" + txtSearchPopular.Text.ToString() + "'", conn);
                SqlDataReader dr;
                dr = cmd.ExecuteReader();
                if (dr.HasRows)
                {
                    dr.Read();
                    SqlDataAdapter da = new SqlDataAdapter("Select distinct a.CID, a.ChannelName, a.ChannelImage, b.PackageId,b.PackageName, c.PackageId, c.ChannelId, c.Featuring from  ChannelMaster a, TVPackages b, TVPackageChannel c where a.CID = c.ChannelId and b.PackageId = c.PackageId  and b.PackageName ='" + pname.ToString() + "' and a.ChannelName='" + txtSearchPopular.Text.ToString() + "'", conn);
                    DataSet ds = new DataSet();
                    da.Fill(ds, "ChannelMaster");
                    DataList20.DataSource = ds;
                    DataList20.DataBind();

                    bool showModal = true;
                    if (showModal)
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "PopularSearchModal", "$('#PopularSearchModal').modal('show');", true);
                }
                else 
                  
        {  
          //  bool showModal1= true;
           // if (showModal1)
                ScriptManager.RegisterStartupScript(this, this.GetType(), "EconomySearchModal", "$('#EconomySearchModal').modal('show');", true);
        }

             

            }
            catch (Exception ex)
            {
            //  lblException.Visible = true;
            //  lblException.Text = "ERROR :" + ex.Message;

            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
        }
            finally
            {
                //
            }
        
        }

    
    protected void Button2_Click(object sender, EventArgs e)
    {
        try
        {


            string pname = "Premier";
            //conn.Open();
            SqlCommand cmd = new SqlCommand("Select distinct a.CID, a.ChannelName, a.ChannelImage, b.PackageId,b.PackageName, c.PackageId, c.ChannelId, c.Featuring from  ChannelMaster a, TVPackages b, TVPackageChannel c where a.CID = c.ChannelId and b.PackageId = c.PackageId and  b.PackageName ='" + pname.ToString() + "' and a.ChannelName='" + txtSearchPremier.Text.ToString() + "'", conn);
            SqlDataReader dr;
            dr = cmd.ExecuteReader();
            if (dr.HasRows)
            {
                dr.Read();
                SqlDataAdapter da = new SqlDataAdapter("Select distinct a.CID, a.ChannelName, a.ChannelImage, b.PackageId,b.PackageName, c.PackageId, c.ChannelId, c.Featuring from  ChannelMaster a, TVPackages b, TVPackageChannel c where a.CID = c.ChannelId and b.PackageId = c.PackageId and  b.PackageName ='" + pname.ToString() + "' and a.ChannelName='" + txtSearchPremier.Text.ToString() + "'", conn);
                DataSet ds = new DataSet();
                da.Fill(ds, "ChannelMaster");
                DataList21.DataSource = ds;
                DataList21.DataBind();

                bool showModal = true;
                if (showModal)
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "PremierSearchModal", "$('#PremierSearchModal').modal('show');", true);
            }
            else
            {
                //  bool showModal1= true;
                // if (showModal1)
                ScriptManager.RegisterStartupScript(this, this.GetType(), "EconomySearchModal", "$('#EconomySearchModal').modal('show');", true);
            }



        }
        catch (Exception ex)
        {
            //  lblException.Visible = true;
            //  lblException.Text = "ERROR :" + ex.Message;

            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
        }
        finally
        {
            //
        }
        
    }
    protected void Button5_Click(object sender, EventArgs e)
    {
       
            try
            {
             

                string pname = "Economy";
                //conn.Open();
                SqlCommand cmd = new SqlCommand("Select distinct a.CID, a.ChannelName, a.ChannelImage, b.PackageId,b.PackageName, c.PackageId, c.ChannelId, c.Featuring from  ChannelMaster a, TVPackages b, TVPackageChannel c where a.CID = c.ChannelId and b.PackageId = c.PackageId and b.PackageName ='" + pname.ToString() + "' and a.ChannelName='" + txtSearchEconomy.Text.ToString() + "'", conn);
                SqlDataReader dr;
                dr = cmd.ExecuteReader();
                if (dr.HasRows)
                {
                    dr.Read();
                    SqlDataAdapter da = new SqlDataAdapter("Select distinct a.CID, a.ChannelName, a.ChannelImage, b.PackageId,b.PackageName, c.PackageId, c.ChannelId, c.Featuring from  ChannelMaster a, TVPackages b, TVPackageChannel c where a.CID = c.ChannelId and b.PackageId = c.PackageId  and b.PackageName ='" + pname.ToString() + "' and a.ChannelName='" + txtSearchEconomy.Text.ToString() + "'", conn);
                    DataSet ds = new DataSet();
                    da.Fill(ds, "ChannelMaster");
                    DataList19.DataSource = ds;
                    DataList19.DataBind();

                    bool showModal = true;
                    if (showModal)
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "EconomySearchModal1", "$('#EconomySearchModal1').modal('show');", true);
                }
                else 
                  
        {  
          //  bool showModal1= true;
           // if (showModal1)
                ScriptManager.RegisterStartupScript(this, this.GetType(), "EconomySearchModal", "$('#EconomySearchModal').modal('show');", true);
        }

             

            }
            catch (Exception ex)
            {
            //  lblException.Visible = true;
            //  lblException.Text = "ERROR :" + ex.Message;

            ExceptionHandler.WriteExceptionToDB(ConfigurationManager.AppSettings["CONN"], ex.Message, "TVPackages.aspx", "LoadDataListDetails");
        }
            finally
            {
                //
            }
        
        }

    protected void Button3_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/TV.aspx");
    }

    protected void Button4_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/TV.aspx");
    }
    protected void Button6_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/TV.aspx");
    }

    //to be continued
    private void GetPackagePriceAndTotalChannels()
    {
        using (SqlConnection conn = new SqlConnection(ConfigurationManager.AppSettings["CONN"]))
        {
            conn.Open();
            try
            {
                SqlCommand cmd = new SqlCommand("getPackagePriceAndTotalChannels", conn);
                cmd.CommandType = CommandType.StoredProcedure;
                //adding parameters
                cmd.Parameters.Add("@EconomyPrice", SqlDbType.VarChar, 50);
                cmd.Parameters.Add("@PopularPrice", SqlDbType.VarChar, 50);
                cmd.Parameters.Add("@PremierPrice", SqlDbType.VarChar, 50);
                cmd.Parameters.Add("@EconomyChannelCount", SqlDbType.Int);
                cmd.Parameters.Add("@PopularChannelCount", SqlDbType.Int);
                cmd.Parameters.Add("@PremierChannelCount", SqlDbType.Int);

                //setting parameter direction 
                cmd.Parameters["@EconomyPrice"].Direction = ParameterDirection.Output;
                cmd.Parameters["@PopularPrice"].Direction = ParameterDirection.Output;
                cmd.Parameters["@PremierPrice"].Direction = ParameterDirection.Output;
                cmd.Parameters["@EconomyChannelCount"].Direction = ParameterDirection.Output;
                cmd.Parameters["@PopularChannelCount"].Direction = ParameterDirection.Output;
                cmd.Parameters["@PremierChannelCount"].Direction = ParameterDirection.Output;

                //executing stored procedure
                cmd.ExecuteNonQuery();

                //getting results   
                lblEconomyprice.Text = cmd.Parameters["@EconomyPrice"].Value.ToString();
                lblEconomyTotalChannels.Text = cmd.Parameters["@EconomyChannelCount"].Value.ToString();
                lblEconomyTotalChannels2.Text = lblEconomyTotalChannels.Text;

                lblPopularPrice.Text = cmd.Parameters["@PopularPrice"].Value.ToString();
                lblPopularTotalChannels.Text = cmd.Parameters["@PopularChannelCount"].Value.ToString();
                lblPopularTotalChannels2.Text = lblPopularTotalChannels.Text;

                lblPremierPrice.Text = cmd.Parameters["@PremierPrice"].Value.ToString();
                lblPremierTotalChannels.Text = cmd.Parameters["@PremierChannelCount"].Value.ToString();
                lblPremierTotalChannels2.Text = lblPremierTotalChannels.Text;
            }
            catch (Exception ex)
            {
                SqlCommand cmd = new SqlCommand("EXEC SP_Exception '" + ex.Message + "','TVPackagesNew.aspx.cs','" + DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt") + "','GetPackagePriceAndTotalChannels'", conn);
                cmd.ExecuteNonQuery();
            }
            finally
            {
                //
            }
        }
    }
}

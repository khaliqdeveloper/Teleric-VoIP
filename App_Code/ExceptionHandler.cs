using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
//using System.Linq;
using System.Web;

/// <summary>
/// Summary description for ExceptionHandler
/// </summary>
public class ExceptionHandler
{
    /// <summary>
    /// This Method will print your errors into the database with SP name SP_Exception
    /// </summary>
    public static void WriteExceptionToDB(string ConnectionString,string ErrorMessage, string PageName,string EventName)
    {
        using (SqlConnection conn = new SqlConnection(ConnectionString))
        {
            SqlCommand cmd = new SqlCommand("SP_Exception", conn);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@ErrorMessage", ErrorMessage);
            cmd.Parameters.AddWithValue("@Page", PageName);
            cmd.Parameters.AddWithValue("@Date", DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt"));
            cmd.Parameters.AddWithValue("@Event", EventName);
            conn.Open();
            cmd.ExecuteNonQuery();
        }
    }
}
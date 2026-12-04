using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public class DBHelper
{
    private static readonly string conStr =
        ConfigurationManager.ConnectionStrings["BookifyDB"].ConnectionString;

    // 🔹 Get SQL Connection
    public static SqlConnection GetConnection()
    {
        return new SqlConnection(conStr);
    }

    // 🔹 SELECT → Return DataTable
    public static DataTable GetTable(string query, SqlParameter[] prm = null)
    {
        DataTable dt = new DataTable();

        try
        {
            using (SqlConnection con = GetConnection())
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                if (prm != null)
                    cmd.Parameters.AddRange(prm);

                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    da.Fill(dt);
                }
            }
        }
        catch (Exception ex)
        {
            throw new Exception("Database SELECT Error: " + ex.Message);
        }

        return dt;
    }

    // 🔹 INSERT / UPDATE / DELETE
    public static int Execute(string query, SqlParameter[] prm = null)
    {
        int rows = 0;

        try
        {
            using (SqlConnection con = GetConnection())
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                if (prm != null)
                    cmd.Parameters.AddRange(prm);

                con.Open();
                rows = cmd.ExecuteNonQuery();
            }
        }
        catch (Exception ex)
        {
            throw new Exception("Database Execute Error: " + ex.Message);
        }

        return rows;
    }

    // 🔹 Return Single Value
    public static object Scalar(string query, SqlParameter[] prm = null)
    {
        object result = null;

        try
        {
            using (SqlConnection con = GetConnection())
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                if (prm != null)
                    cmd.Parameters.AddRange(prm);

                con.Open();
                result = cmd.ExecuteScalar();
            }
        }
        catch (Exception ex)
        {
            throw new Exception("Database Scalar Error: " + ex.Message);
        }

        return result;
    }
}
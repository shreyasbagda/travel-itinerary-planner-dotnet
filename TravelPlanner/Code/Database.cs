using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace TravelPlanner
{
    /// <summary>
    /// All the ADO.NET plumbing lives here so the pages stay short.
    /// Every query uses PARAMETERS (@Name) instead of joining strings,
    /// which protects the website from SQL injection.
    /// </summary>
    public static class Database
    {
        /// <summary>Reads the connection string out of Web.config.</summary>
        public static string ConnectionString
        {
            get
            {
                return ConfigurationManager
                       .ConnectionStrings["TravelPlannerDB"].ConnectionString;
            }
        }

        /// <summary>Runs a SELECT and gives back the rows in a DataTable.</summary>
        public static DataTable GetTable(string sql, params SqlParameter[] parameters)
        {
            DataTable table = new DataTable();

            using (SqlConnection con = new SqlConnection(ConnectionString))
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                if (parameters != null)
                {
                    cmd.Parameters.AddRange(parameters);
                }

                SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                adapter.Fill(table);
            }

            return table;
        }

        /// <summary>Runs an INSERT, UPDATE or DELETE. Returns rows affected.</summary>
        public static int Execute(string sql, params SqlParameter[] parameters)
        {
            using (SqlConnection con = new SqlConnection(ConnectionString))
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                if (parameters != null)
                {
                    cmd.Parameters.AddRange(parameters);
                }

                con.Open();
                return cmd.ExecuteNonQuery();
            }
        }

        /// <summary>Runs a query that returns one single value.</summary>
        public static object GetValue(string sql, params SqlParameter[] parameters)
        {
            using (SqlConnection con = new SqlConnection(ConnectionString))
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                if (parameters != null)
                {
                    cmd.Parameters.AddRange(parameters);
                }

                con.Open();
                return cmd.ExecuteScalar();
            }
        }

        /// <summary>Short way of making a parameter.</summary>
        public static SqlParameter P(string name, object value)
        {
            return new SqlParameter(name, value ?? System.DBNull.Value);
        }
    }
}

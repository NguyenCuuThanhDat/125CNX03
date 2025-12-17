using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace TravelTourDuLichCK.DAL
{
    public static class DatabaseHelper
    {
        private static readonly string connStr =
            ConfigurationManager.ConnectionStrings["TravelTourDB"].ConnectionString;

        public static SqlConnection GetConnection()
        {
            return new SqlConnection(connStr);
        }

        // Dùng cho SELECT thường
        public static DataTable ExecQuery(string sql, SqlParameter[] prms = null)
        {
            using (SqlConnection conn = GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    if (prms != null) cmd.Parameters.AddRange(prms);

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        return dt;
                    }
                }
            }
        }

        // Dùng cho INSERT/UPDATE/DELETE thường
        public static int ExecNonQuery(string sql, SqlParameter[] prms = null)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    if (prms != null) cmd.Parameters.AddRange(prms);
                    return cmd.ExecuteNonQuery();
                }
            }
        }

        // Dùng cho Stored Procedure (SELECT)
        public static DataTable ExecStored(string spName, SqlParameter[] prms = null)
        {
            using (SqlConnection conn = GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(spName, conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    if (prms != null) cmd.Parameters.AddRange(prms);

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        return dt;
                    }
                }
            }
        }

        // Dùng cho Stored Procedure (NonQuery)
        public static int ExecStoredNonQuery(string spName, SqlParameter[] prms = null)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                using (SqlCommand cmd = new SqlCommand(spName, conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    if (prms != null) cmd.Parameters.AddRange(prms);
                    return cmd.ExecuteNonQuery();
                }
            }
        }
        // Dùng để trả về 1 giá trị duy nhất (COUNT, SUM, MAX…)
        public static object ExecScalar(string sql, SqlParameter[] prms = null)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    if (prms != null)
                        cmd.Parameters.AddRange(prms);

                    return cmd.ExecuteScalar();
                }
            }
        }
        public static object ExecScalarStored(string spName, SqlParameter[] prms = null)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                using (SqlCommand cmd = new SqlCommand(spName, conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    if (prms != null)
                        cmd.Parameters.AddRange(prms);
                    return cmd.ExecuteScalar();
                }
            }
        }
    }

}

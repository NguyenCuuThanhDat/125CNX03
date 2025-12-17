using System;
using System.Data;
using System.Data.SqlClient;
using TravelTourDuLichCK.Models;

namespace TravelTourDuLichCK.DAL
{
    public static class UserDAL
    {
        /// <summary>
        /// Kiểm tra đăng nhập.
        /// Lưu ý: demo dùng MatKhauHash = mật khẩu plain text trong DB
        /// (admin: hashed_admin_pwd, staff/cust: pwd).
        /// </summary>
        public static User CheckLogin(string username, string password)
        {
            string sql = @"
SELECT TOP 1 nd.MaNguoiDung, nd.MaVaiTro, vt.TenVaiTro,
       nd.TenDangNhap, nd.HoTen, nd.Email, nd.DienThoai, nd.KhoaTaiKhoan
FROM dbo.BangNguoiDung nd
JOIN dbo.BangVaiTro vt ON nd.MaVaiTro = vt.MaVaiTro
WHERE nd.TenDangNhap = @user
  AND nd.MatKhauHash = @pass
";

            SqlParameter[] prms =
            {
                new SqlParameter("@user", SqlDbType.NVarChar, 100){ Value = username },
                new SqlParameter("@pass", SqlDbType.NVarChar, 256){ Value = password }
            };

            DataTable dt = DatabaseHelper.ExecQuery(sql, prms);

            if (dt.Rows.Count == 0)
                return null;

            DataRow r = dt.Rows[0];

            // Nếu muốn chặn tài khoản bị khóa:
            if (r["KhoaTaiKhoan"] != DBNull.Value && (bool)r["KhoaTaiKhoan"])
                return null;

            return new User
            {
                MaNguoiDung = (int)r["MaNguoiDung"],
                MaVaiTro = (int)r["MaVaiTro"],
                TenVaiTro = r["TenVaiTro"].ToString(),
                TenDangNhap = r["TenDangNhap"].ToString(),
                HoTen = r["HoTen"].ToString(),
                Email = r["Email"] == DBNull.Value ? null : r["Email"].ToString(),
                DienThoai = r["DienThoai"] == DBNull.Value ? null : r["DienThoai"].ToString(),
                KhoaTaiKhoan = r["KhoaTaiKhoan"] != DBNull.Value && (bool)r["KhoaTaiKhoan"]
            };
        }
    }
}

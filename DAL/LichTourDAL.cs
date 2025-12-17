using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using TravelTourDuLichCK.Models;

namespace TravelTourDuLichCK.DAL
{
    public static class LichTourDAL
    {
        // Lấy tất cả lịch theo mã Tour
        public static List<LichTour> GetByTour(int maTour)
        {
            string sql = @"
SELECT lt.*, t.TieuDe
FROM BangLichTour lt
JOIN BangTour t ON lt.MaTour = t.MaTour
WHERE lt.MaTour = @tour
ORDER BY lt.NgayKhoiHanh ASC";

            SqlParameter[] p = { new SqlParameter("@tour", maTour) };
            DataTable dt = DatabaseHelper.ExecQuery(sql, p);

            List<LichTour> list = new List<LichTour>();

            foreach (DataRow r in dt.Rows)
            {
                list.Add(new LichTour
                {
                    MaLich = (int)r["MaLich"],
                    MaTour = (int)r["MaTour"],
                    TenTour = r["TieuDe"].ToString(),
                    NgayKhoiHanh = Convert.ToDateTime(r["NgayKhoiHanh"]),
                    TongSoCho = Convert.ToInt32(r["TongSoCho"]),
                    SoChoTrong = Convert.ToInt32(r["SoChoTrong"]),
                    GiaMoiNguoi = Convert.ToDecimal(r["GiaMoiNguoi"]),
                });
            }

            return list;
        }

        // Lấy lịch theo ID
        public static LichTour GetById(int id)
        {
            string sql = "SELECT * FROM BangLichTour WHERE MaLich = @id";
            SqlParameter[] p = { new SqlParameter("@id", id) };
            DataTable dt = DatabaseHelper.ExecQuery(sql, p);

            if (dt.Rows.Count == 0) return null;

            DataRow r = dt.Rows[0];

            return new LichTour
            {
                MaLich = (int)r["MaLich"],
                MaTour = (int)r["MaTour"],
                NgayKhoiHanh = Convert.ToDateTime(r["NgayKhoiHanh"]),
                TongSoCho = Convert.ToInt32(r["TongSoCho"]),
                SoChoTrong = Convert.ToInt32(r["SoChoTrong"]),
                GiaMoiNguoi = Convert.ToDecimal(r["GiaMoiNguoi"]),
            };
        }

        // Thêm lịch - SP sp_ThemLichTour
        public static int Insert(LichTour lt)
        {
            SqlParameter[] p =
            {
                new SqlParameter("@MaTour", lt.MaTour),
                new SqlParameter("@NgayKhoiHanh", lt.NgayKhoiHanh),
                new SqlParameter("@TongSoCho", lt.TongSoCho),
                new SqlParameter("@GiaMoiNguoi", lt.GiaMoiNguoi)
            };

            return DatabaseHelper.ExecStoredNonQuery("sp_ThemLichTour", p);
        }

        // Sửa lịch - SP sp_CapNhatLichTour
        public static int Update(LichTour lt)
        {
            SqlParameter[] p =
            {
                new SqlParameter("@MaLich", lt.MaLich),
                new SqlParameter("@NgayKhoiHanh", lt.NgayKhoiHanh),
                new SqlParameter("@TongSoCho", lt.TongSoCho),
                new SqlParameter("@SoChoTrong", lt.SoChoTrong),
                new SqlParameter("@GiaMoiNguoi", lt.GiaMoiNguoi),
            };

            return DatabaseHelper.ExecStoredNonQuery("sp_CapNhatLichTour", p);
        }
    }
}

using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using TravelTourDuLichCK.Models;

namespace TravelTourDuLichCK.DAL
{
    public static class TourDAL
    {
        // Lấy danh sách tất cả Tour
        public static List<Tour> GetAll()
        {
            string sql = @"
SELECT MaTour, TieuDe, MoTaNgan, MoTaChiTiet, GiaCoBan, KichHoat, NgayTao
FROM dbo.BangTour
ORDER BY MaTour DESC";

            DataTable dt = DatabaseHelper.ExecQuery(sql);
            List<Tour> list = new List<Tour>();

            foreach (DataRow r in dt.Rows)
            {
                list.Add(new Tour
                {
                    MaTour = (int)r["MaTour"],
                    TieuDe = r["TieuDe"].ToString(),
                    MoTaNgan = r["MoTaNgan"].ToString(),
                    MoTaChiTiet = r["MoTaChiTiet"].ToString(),
                    GiaCoBan = Convert.ToDecimal(r["GiaCoBan"]),
                    KichHoat = Convert.ToBoolean(r["KichHoat"]),
                    NgayTao = Convert.ToDateTime(r["NgayTao"])
                });
            }

            return list;
        }

        // Lấy 1 tour theo ID
        public static Tour GetById(int id)
        {
            string sql = @"SELECT * FROM BangTour WHERE MaTour = @id";
            SqlParameter[] p =
            {
                new SqlParameter("@id", id)
            };

            DataTable dt = DatabaseHelper.ExecQuery(sql, p);

            if (dt.Rows.Count == 0) return null;

            DataRow r = dt.Rows[0];

            return new Tour
            {
                MaTour = (int)r["MaTour"],
                TieuDe = r["TieuDe"].ToString(),
                MoTaNgan = r["MoTaNgan"].ToString(),
                MoTaChiTiet = r["MoTaChiTiet"].ToString(),
                GiaCoBan = Convert.ToDecimal(r["GiaCoBan"]),
                KichHoat = Convert.ToBoolean(r["KichHoat"])
            };
        }

        // Thêm Tour – gọi Store sp_ThemTour
        public static int Insert(Tour t, int taoBoi)
        {
            SqlParameter[] p =
            {
                new SqlParameter("@TieuDe", t.TieuDe),
                new SqlParameter("@MoTaNgan", t.MoTaNgan),
                new SqlParameter("@MoTaChiTiet", t.MoTaChiTiet),
                new SqlParameter("@GiaCoBan", t.GiaCoBan),
                new SqlParameter("@TaoBoi", taoBoi)
            };

            return DatabaseHelper.ExecStoredNonQuery("sp_ThemTour", p);
        }

        // Cập nhật Tour – gọi sp_CapNhatTour
        public static int Update(Tour t)
        {
            SqlParameter[] p =
            {
                new SqlParameter("@MaTour", t.MaTour),
                new SqlParameter("@TieuDe", t.TieuDe),
                new SqlParameter("@MoTaNgan", t.MoTaNgan),
                new SqlParameter("@MoTaChiTiet", t.MoTaChiTiet),
                new SqlParameter("@GiaCoBan", t.GiaCoBan),
                new SqlParameter("@KichHoat", t.KichHoat)
            };

            return DatabaseHelper.ExecStoredNonQuery("sp_CapNhatTour", p);
        }
    }
}

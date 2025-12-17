using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using TravelTourDuLichCK.Models;

namespace TravelTourDuLichCK.DAL
{
    public static class AnhTourDAL
    {
        // Lấy danh sách ảnh theo Tour
        public static List<AnhTour> GetByTour(int maTour)
        {
            string sql = "SELECT * FROM BangAnhTour WHERE MaTour = @id";
            SqlParameter[] p = { new SqlParameter("@id", maTour) };

            DataTable dt = DatabaseHelper.ExecQuery(sql, p);
            List<AnhTour> list = new List<AnhTour>();

            foreach (DataRow r in dt.Rows)
            {
                list.Add(new AnhTour
                {
                    MaAnh = (int)r["MaAnh"],
                    MaTour = (int)r["MaTour"],
                    DuongDanAnh = r["DuongDanAnh"].ToString(),
                    ChuThich = r["ChuThich"].ToString()
                });
            }

            return list;
        }

        // Thêm ảnh (gọi stored procedure)
        public static int Insert(AnhTour a)
        {
            SqlParameter[] p =
            {
                new SqlParameter("@MaTour", a.MaTour),
                new SqlParameter("@DuongDanAnh", a.DuongDanAnh),
                new SqlParameter("@ChuThich", a.ChuThich)
            };

            return DatabaseHelper.ExecStoredNonQuery("sp_ThemAnhTour", p);
        }

        // Xóa ảnh
        public static int Delete(int maAnh)
        {
            SqlParameter[] p = { new SqlParameter("@MaAnh", maAnh) };
            return DatabaseHelper.ExecStoredNonQuery("sp_XoaAnhTour", p);
        }
    }
}

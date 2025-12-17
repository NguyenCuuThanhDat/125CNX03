using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using TravelTourDuLichCK.Models;

namespace TravelTourDuLichCK.DAL
{
    public static class BookingDAL
    {
        // Lấy danh sách tất cả đặt tour
        public static List<Booking> GetAll()
        {
            string sql = @"
SELECT d.MaDatTour, d.MaLich, d.MaKhachHang, d.SoNguoi, d.TongTien, d.TrangThai,
       t.TieuDe AS TenTour,
       CONVERT(varchar, l.NgayKhoiHanh, 103) AS NgayKhoiHanh
FROM BangDatTour d
JOIN BangLichTour l ON d.MaLich = l.MaLich
JOIN BangTour t ON l.MaTour = t.MaTour
ORDER BY d.MaDatTour DESC";

            DataTable dt = DatabaseHelper.ExecQuery(sql);
            List<Booking> list = new List<Booking>();

            foreach (DataRow r in dt.Rows)
            {
                list.Add(new Booking
                {
                    MaDatTour = (int)r["MaDatTour"],
                    MaLich = (int)r["MaLich"],
                    MaKhachHang = (int)r["MaKhachHang"],
                    SoNguoi = Convert.ToInt32(r["SoNguoi"]),
                    TongTien = Convert.ToDecimal(r["TongTien"]),
                    TrangThai = r["TrangThai"].ToString(),
                    TenTour = r["TenTour"].ToString(),
                    NgayKhoiHanh = r["NgayKhoiHanh"].ToString()
                });
            }

            return list;
        }

        // Gọi SP đặt tour
        public static bool DatTour(int maLich, int maKH, int soNguoi, out string error)
        {
            error = "";

            try
            {
                SqlParameter[] p =
                {
                    new SqlParameter("@MaLich", maLich),
                    new SqlParameter("@MaKhachHang", maKH),
                    new SqlParameter("@SoNguoi", soNguoi)
                };

                DatabaseHelper.ExecStoredNonQuery("sp_DatTour", p);
                return true;
            }
            catch (Exception ex)
            {
                error = ex.Message;
                return false;
            }
        }
    }
}

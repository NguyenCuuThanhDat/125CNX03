using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using TravelTourDuLichCK.Models;

namespace TravelTourDuLichCK.DAL
{
    public static class PaymentDAL
    {
        // Gọi SP thanh toán
        public static bool ThanhToan(int maDatTour, string hinhThuc, decimal soTien, out string error)
        {
            error = "";

            try
            {
                SqlParameter[] p =
                {
                    new SqlParameter("@MaDatTour", maDatTour),
                    new SqlParameter("@HinhThucThanhToan", hinhThuc),
                    new SqlParameter("@SoTien", soTien)
                };

                DatabaseHelper.ExecStoredNonQuery("sp_ThanhToan", p);

                // Sau khi thanh toán, cập nhật trạng thái ĐÃ THANH TOÁN
                string sql = @"UPDATE BangDatTour SET TrangThai='Paid', NgayCapNhat=SYSUTCDATETIME()
                               WHERE MaDatTour = @id";

                DatabaseHelper.ExecNonQuery(sql, new SqlParameter[]
                {
                    new SqlParameter("@id", maDatTour)
                });

                return true;
            }
            catch (Exception ex)
            {
                error = ex.Message;
                return false;
            }
        }

        // Lấy danh sách thanh toán
        public static DataTable GetAll()
        {
            string sql = @"
SELECT tt.MaThanhToan, tt.MaDatTour, tt.HinhThucThanhToan, tt.SoTien,
       FORMAT(tt.NgayThanhToan,'dd/MM/yyyy HH:mm') AS NgayThanhToan,
       tt.TrangThai,
       t.TieuDe AS TenTour
FROM BangThanhToan tt
JOIN BangDatTour d ON tt.MaDatTour = d.MaDatTour
JOIN BangLichTour l ON d.MaLich = l.MaLich
JOIN BangTour t ON l.MaTour = t.MaTour
ORDER BY tt.MaThanhToan DESC";

            return DatabaseHelper.ExecQuery(sql);
        }
    }
}

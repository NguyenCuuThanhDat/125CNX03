using System;
using System.Data;
using TravelTourDuLichCK.DAL;

namespace TravelTourDuLichCK.Admin
{
    public partial class Report : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            RoleHelper.RequireRole("Admin");

            if (!IsPostBack)
            {
                LoadRevenueChart();
                LoadBookingChart();
                LoadTopTourChart();
            }
        }

        // 1. Doanh thu theo tháng
        void LoadRevenueChart()
        {
            string sql = @"
                SELECT MONTH(NgayThanhToan) AS Thang,
                       SUM(SoTien) AS DoanhThu
                FROM BangThanhToan
                GROUP BY MONTH(NgayThanhToan)
                ORDER BY Thang";

            DataTable dt = DatabaseHelper.ExecQuery(sql);

            chartRevenue.Series["Revenue"]
                .Points.DataBind(dt.DefaultView, "Thang", "DoanhThu", "");
        }

        // 2. Số lượt đặt theo tour
        void LoadBookingChart()
        {
            string sql = @"
                SELECT t.TieuDe,
                       COUNT(d.MaDatTour) AS SoLuong
                FROM BangDatTour d
                JOIN BangLichTour l ON d.MaLich = l.MaLich
                JOIN BangTour t ON l.MaTour = t.MaTour
                GROUP BY t.TieuDe
                ORDER BY SoLuong DESC";

            DataTable dt = DatabaseHelper.ExecQuery(sql);

            chartBooking.Series["Booking"]
                .Points.DataBind(dt.DefaultView, "TieuDe", "SoLuong", "");
        }

        // 3. Top 5 tour bán chạy nhất
        void LoadTopTourChart()
        {
            string sql = @"
                SELECT TOP 5 t.TieuDe,
                       COUNT(d.MaDatTour) AS SoLuong
                FROM BangDatTour d
                JOIN BangLichTour l ON d.MaLich = l.MaLich
                JOIN BangTour t ON l.MaTour = t.MaTour
                GROUP BY t.TieuDe
                ORDER BY SoLuong DESC";

            DataTable dt = DatabaseHelper.ExecQuery(sql);

            chartTop.Series["TopTour"]
                .Points.DataBind(dt.DefaultView, "TieuDe", "SoLuong", "");
        }
    }
}

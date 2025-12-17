using System;
using System.Data;
using TravelTourDuLichCK.DAL;

namespace TravelTourDuLichCK.Admin
{
    public partial class Dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCounters();
                LoadTopTours();
                LoadBookingByMonth();
            }
        }

        // 1. Load số lượng tổng
        void LoadCounters()
        {
            lblTour.Text = DatabaseHelper.ExecScalar("SELECT COUNT(*) FROM BangTour").ToString();
            lblLich.Text = DatabaseHelper.ExecScalar("SELECT COUNT(*) FROM BangLichTour").ToString();
            lblBooking.Text = DatabaseHelper.ExecScalar("SELECT COUNT(*) FROM BangDatTour").ToString();

            object rev = DatabaseHelper.ExecScalar("SELECT SUM(TongTien) FROM BangDatTour");
            lblRevenue.Text = (rev == DBNull.Value ? 0 : Convert.ToDecimal(rev)).ToString("N0");
        }

        // 2. Load top tour
        void LoadTopTours()
        {
            string sql = @"
SELECT TOP 5 t.TieuDe,
       SUM(d.SoNguoi) AS SoLuong,
       SUM(d.TongTien) AS TongTien
FROM BangDatTour d
JOIN BangLichTour l ON d.MaLich = l.MaLich
JOIN BangTour t ON l.MaTour = t.MaTour
GROUP BY t.TieuDe
ORDER BY SoLuong DESC";

            gvTop.DataSource = DatabaseHelper.ExecQuery(sql);
            gvTop.DataBind();
        }

        // 3. Load chart booking theo tháng
        void LoadBookingByMonth()
        {
            string sql = @"
        SELECT MONTH(NgayTao) AS Thang,
               COUNT(*) AS SoDon
        FROM BangDatTour
        GROUP BY MONTH(NgayTao)
        ORDER BY Thang";

            DataTable dt = DatabaseHelper.ExecQuery(sql);

            chartBookingMonth.Series["BookingMonth"].Points.Clear(); // BẮT BUỘC

            chartBookingMonth.Series["BookingMonth"]
                .Points.DataBind(dt.DefaultView, "Thang", "SoDon", "");

            chartBookingMonth.ChartAreas["Area1"].AxisX.Title = "Tháng";
            chartBookingMonth.ChartAreas["Area1"].AxisY.Title = "Số đơn đặt";

        }
    }
}

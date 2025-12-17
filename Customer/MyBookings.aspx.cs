using System;
using System.Data;
using System.Data.SqlClient;
using TravelTourDuLichCK.DAL;

namespace TravelTourDuLichCK.Customer
{
    public partial class MyBookings : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            RoleHelper.RequireRole("Customer");

            if (!IsPostBack)
            {
                LoadBookings();
            }
        }

        void LoadBookings()
        {
            string sql = @"
SELECT 
    d.MaDatTour,
    t.TieuDe AS TenTour,
    l.NgayKhoiHanh,
    d.SoNguoi,
    d.TongTien,
    d.TrangThai
FROM BangDatTour d
JOIN BangLichTour l ON d.MaLich = l.MaLich
JOIN BangTour t ON l.MaTour = t.MaTour
WHERE d.MaKhachHang = @id
ORDER BY d.NgayTao DESC";

            SqlParameter[] p =
            {
                new SqlParameter("@id", Session["USERID"])
            };

            gvBooking.DataSource = DatabaseHelper.ExecQuery(sql, p);
            gvBooking.DataBind();
        }
    }
}

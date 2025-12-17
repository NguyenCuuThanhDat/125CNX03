using System;
using System.Data;
using TravelTourDuLichCK.DAL;

namespace TravelTourDuLichCK.Admin
{
    public partial class BookingList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            RoleHelper.RequireRole("Admin", "Staff");

            if (!IsPostBack)
                LoadData();
        }

        void LoadData()
        {
            string sql = @"
SELECT d.MaDatTour,
       t.TieuDe AS TenTour,
       l.NgayKhoiHanh,
       d.SoNguoi,
       d.TongTien,
       d.TrangThai
FROM BangDatTour d
JOIN BangLichTour l ON d.MaLich = l.MaLich
JOIN BangTour t ON l.MaTour = t.MaTour
ORDER BY d.MaDatTour DESC";

            gvBooking.DataSource = DatabaseHelper.ExecQuery(sql);
            gvBooking.DataBind();
        }
    }
}

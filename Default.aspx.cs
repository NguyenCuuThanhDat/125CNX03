using System;
using System.Data;
using TravelTourDuLichCK.DAL;

namespace TravelTourDuLichCK
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadTour();
        }

        void LoadTour()
        {
            string sql = @"
SELECT TOP 50 t.MaTour, t.TieuDe, t.MoTaNgan, t.GiaCoBan,
       (SELECT TOP 1 DuongDanAnh FROM BangAnhTour a WHERE a.MaTour = t.MaTour) AS AnhDaiDien
FROM BangTour t
WHERE t.KichHoat = 1
ORDER BY t.NgayTao DESC";

            rpTour.DataSource = DatabaseHelper.ExecQuery(sql);
            rpTour.DataBind();
        }
    }
}

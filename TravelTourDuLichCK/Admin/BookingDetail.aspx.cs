using System;
using System.Data;
using TravelTourDuLichCK.DAL;

namespace TravelTourDuLichCK.Admin
{
    public partial class BookingDetail : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadDetail();
        }

        void LoadDetail()
        {
            string id = Request.QueryString["id"];
            if (id == null) return;

            string sql = @"
SELECT d.*, t.TieuDe, l.NgayKhoiHanh
FROM BangDatTour d
JOIN BangLichTour l ON d.MaLich = l.MaLich
JOIN BangTour t ON l.MaTour = t.MaTour
WHERE d.MaDatTour = @id";

            DataTable dt = DatabaseHelper.ExecQuery(sql,
                new[] { new System.Data.SqlClient.SqlParameter("@id", id) });

            if (dt.Rows.Count == 0) return;

            var r = dt.Rows[0];
            lblTour.Text = r["TieuDe"].ToString();
            lblNgay.Text = Convert.ToDateTime(r["NgayKhoiHanh"]).ToString("dd/MM/yyyy");
            lblSoNguoi.Text = r["SoNguoi"].ToString();
            lblTien.Text = string.Format("{0:N0} đ", r["TongTien"]);
            lblTrangThai.Text = r["TrangThai"].ToString();
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin/BookingList.aspx");
        }
    }
}

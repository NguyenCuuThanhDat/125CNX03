using System;
using System.Data;
using TravelTourDuLichCK.DAL;

namespace TravelTourDuLichCK.Admin
{
    public partial class PaymentList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            RoleHelper.RequireRole("Admin");

            if (!IsPostBack)
                LoadData();
        }

        void LoadData()
        {
            string sql = @"
                SELECT p.MaThanhToan, p.MaDatTour, p.SoTien, 
                       p.HinhThucThanhToan, p.NgayThanhToan, p.TrangThai
                FROM BangThanhToan p
                ORDER BY p.MaThanhToan DESC";

            gvPayment.DataSource = DatabaseHelper.ExecQuery(sql);
            gvPayment.DataBind();
        }
    }
}

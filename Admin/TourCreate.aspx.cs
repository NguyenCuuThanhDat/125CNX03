using System;
using System.Data.SqlClient;
using TravelTourDuLichCK.DAL;

namespace TravelTourDuLichCK.Admin
{
    public partial class TourCreate : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            RoleHelper.RequireRole("Admin", "Staff");
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            SqlParameter[] p =
            {
                new SqlParameter("@TieuDe", txtTieuDe.Text),
                new SqlParameter("@MoTaNgan", txtMoTaNgan.Text),
                new SqlParameter("@MoTaChiTiet", txtMoTaChiTiet.Text),
                new SqlParameter("@GiaCoBan", txtGia.Text),
                new SqlParameter("@TaoBoi", Session["USERID"])
            };

            DatabaseHelper.ExecStoredNonQuery("sp_ThemTour", p);

            Response.Redirect("~/Admin/TourList.aspx");
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin/TourList.aspx");
        }
    }
}

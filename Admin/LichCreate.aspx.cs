using System;
using System.Data.SqlClient;
using TravelTourDuLichCK.DAL;

namespace TravelTourDuLichCK.Admin
{
    public partial class LichCreate : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            RoleHelper.RequireRole("Admin", "Staff");

            if (!IsPostBack)
            {
                if (Request.QueryString["tour"] == null)
                    Response.Redirect("~/Admin/LichList.aspx");

                hdfTour.Value = Request.QueryString["tour"];
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            SqlParameter[] p =
            {
                new SqlParameter("@MaTour", hdfTour.Value),
                new SqlParameter("@NgayKhoiHanh", txtNgay.Text),
                new SqlParameter("@TongSoCho", txtTong.Text),
                new SqlParameter("@GiaMoiNguoi", txtGia.Text)
            };

            DatabaseHelper.ExecStoredNonQuery("sp_ThemLichTour", p);

            Response.Redirect("~/Admin/LichList.aspx?tour=" + hdfTour.Value);
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin/LichList.aspx?tour=" + hdfTour.Value);
        }
    }
}

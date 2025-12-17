using System;
using System.Data;
using System.Data.SqlClient;
using TravelTourDuLichCK.DAL;

namespace TravelTourDuLichCK.Admin
{
    public partial class TourEdit : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            RoleHelper.RequireRole("Admin", "Staff");

            if (!IsPostBack)
            {
                if (Request.QueryString["id"] == null)
                    Response.Redirect("~/Admin/TourList.aspx");

                hdfId.Value = Request.QueryString["id"];
                LoadData();
            }
        }

        void LoadData()
        {
            string sql = "SELECT * FROM BangTour WHERE MaTour=@id";
            SqlParameter[] p = { new SqlParameter("@id", hdfId.Value) };

            DataTable dt = DatabaseHelper.ExecQuery(sql, p);

            if (dt.Rows.Count == 0) return;

            DataRow r = dt.Rows[0];
            txtTieuDe.Text = r["TieuDe"].ToString();
            txtMoTaNgan.Text = r["MoTaNgan"].ToString();
            txtMoTaChiTiet.Text = r["MoTaChiTiet"].ToString();
            txtGia.Text = r["GiaCoBan"].ToString();
            chkActive.Checked = Convert.ToBoolean(r["KichHoat"]);
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            SqlParameter[] p =
            {
                new SqlParameter("@MaTour", hdfId.Value),
                new SqlParameter("@TieuDe", txtTieuDe.Text),
                new SqlParameter("@MoTaNgan", txtMoTaNgan.Text),
                new SqlParameter("@MoTaChiTiet", txtMoTaChiTiet.Text),
                new SqlParameter("@GiaCoBan", txtGia.Text),
                new SqlParameter("@KichHoat", chkActive.Checked),
            };

            DatabaseHelper.ExecStoredNonQuery("sp_CapNhatTour", p);

            Response.Redirect("~/Admin/TourList.aspx");
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin/TourList.aspx");
        }
    }
}

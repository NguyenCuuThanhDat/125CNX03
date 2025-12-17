using System;
using System.Data;
using System.Data.SqlClient;
using TravelTourDuLichCK.DAL;

namespace TravelTourDuLichCK.Admin
{
    public partial class LichEdit : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            RoleHelper.RequireRole("Admin", "Staff");

            if (!IsPostBack)
            {
                if (Request.QueryString["id"] == null)
                    Response.Redirect("~/Admin/LichList.aspx");

                hdfId.Value = Request.QueryString["id"];
                LoadData();
            }
        }

        void LoadData()
        {
            string sql = "SELECT * FROM BangLichTour WHERE MaLich=@id";
            SqlParameter[] p = { new SqlParameter("@id", hdfId.Value) };

            DataTable dt = DatabaseHelper.ExecQuery(sql, p);

            if (dt.Rows.Count == 0) return;

            DataRow r = dt.Rows[0];
            txtNgay.Text = Convert.ToDateTime(r["NgayKhoiHanh"]).ToString("yyyy-MM-dd");
            txtTong.Text = r["TongSoCho"].ToString();
            txtTrong.Text = r["SoChoTrong"].ToString();
            txtGia.Text = r["GiaMoiNguoi"].ToString();
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            SqlParameter[] p =
            {
                new SqlParameter("@MaLich", hdfId.Value),
                new SqlParameter("@NgayKhoiHanh", txtNgay.Text),
                new SqlParameter("@TongSoCho", txtTong.Text),
                new SqlParameter("@SoChoTrong", txtTrong.Text),
                new SqlParameter("@GiaMoiNguoi", txtGia.Text)
            };

            DatabaseHelper.ExecStoredNonQuery("sp_CapNhatLichTour", p);

            Response.Redirect("~/Admin/LichList.aspx");
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin/LichList.aspx");
        }
    }
}

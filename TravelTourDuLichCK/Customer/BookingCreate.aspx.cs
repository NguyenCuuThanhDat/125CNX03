using System;
using System.Data;
using System.Data.SqlClient;
using TravelTourDuLichCK.DAL;

namespace TravelTourDuLichCK.Customer
{
    public partial class BookingCreate : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            RoleHelper.RequireRole("Customer");

            if (!IsPostBack)
            {
                string id = Request.QueryString["lich"];
                if (id == null)
                {
                    Response.Redirect("~/Default.aspx");
                    return;
                }

                hdfLich.Value = id;

                LoadInfo(id);
            }
        }

        void LoadInfo(string lichId)
        {
            string sql = @"
SELECT t.TieuDe, l.NgayKhoiHanh, l.GiaMoiNguoi, l.SoChoTrong
FROM BangLichTour l
JOIN BangTour t ON l.MaTour = t.MaTour
WHERE l.MaLich = @id";

            SqlParameter[] p = { new SqlParameter("@id", lichId) };
            DataTable dt = DatabaseHelper.ExecQuery(sql, p);

            if (dt.Rows.Count == 0)
            {
                lblMessage.Text = "Không tìm thấy lịch!";
                return;
            }

            lblTour.Text = dt.Rows[0]["TieuDe"].ToString();
            lblNgay.Text = Convert.ToDateTime(dt.Rows[0]["NgayKhoiHanh"]).ToString("dd/MM/yyyy");
            lblGia.Text = Convert.ToDecimal(dt.Rows[0]["GiaMoiNguoi"]).ToString("N0") + " đ";
            lblTrong.Text = dt.Rows[0]["SoChoTrong"].ToString();
        }

        protected void btnDat_Click(object sender, EventArgs e)
        {
            try
            {
                SqlParameter[] p =
                {
                    new SqlParameter("@MaLich", hdfLich.Value),
                    new SqlParameter("@MaKhachHang", Session["USERID"]),
                    new SqlParameter("@SoNguoi", txtSoNguoi.Text)
                };

                DatabaseHelper.ExecStoredNonQuery("sp_DatTour", p);

                Response.Redirect("~/Customer/MyBookings.aspx");
            }
            catch (Exception ex)
            {
                lblMessage.Text = ex.Message;
            }
        }
    }
}

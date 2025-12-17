using System;
using System.Data;
using System.Data.SqlClient;
using TravelTourDuLichCK.DAL;

namespace TravelTourDuLichCK.Customer
{
    public partial class PaymentCustomer : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            RoleHelper.RequireRole("Customer");

            if (!IsPostBack)
            {
                string id = Request.QueryString["id"];
                if (id == null)
                {
                    Response.Redirect("~/Customer/MyBookings.aspx");
                    return;
                }

                hdfMaDatTour.Value = id;
                LoadInfo(id);
            }
        }

        void LoadInfo(string id)
        {
            string sql = @"
SELECT t.TieuDe, l.NgayKhoiHanh, d.SoNguoi, d.TongTien, d.TrangThai
FROM BangDatTour d
JOIN BangLichTour l ON d.MaLich = l.MaLich
JOIN BangTour t ON l.MaTour = t.MaTour
WHERE d.MaDatTour = @id AND d.MaKhachHang = @kh";

            SqlParameter[] p =
            {
                new SqlParameter("@id", id),
                new SqlParameter("@kh", Session["USERID"])
            };

            DataTable dt = DatabaseHelper.ExecQuery(sql, p);

            if (dt.Rows.Count == 0)
            {
                lblMessage.Text = "Không tìm thấy đơn đặt tour!";
                return;
            }

            lblTour.Text = dt.Rows[0]["TieuDe"].ToString();
            lblNgay.Text = Convert.ToDateTime(dt.Rows[0]["NgayKhoiHanh"]).ToString("dd/MM/yyyy");
            lblSoNguoi.Text = dt.Rows[0]["SoNguoi"].ToString();
            lblTongTien.Text = Convert.ToDecimal(dt.Rows[0]["TongTien"]).ToString("N0") + " đ";
            lblTrangThai.Text = dt.Rows[0]["TrangThai"].ToString();
        }

        protected void btnPay_Click(object sender, EventArgs e)
        {
            try
            {
                SqlParameter[] p =
                {
                    new SqlParameter("@MaDatTour", hdfMaDatTour.Value),
                    new SqlParameter("@HinhThucThanhToan", ddlHinhThuc.SelectedValue),
                    new SqlParameter("@SoTien", txtSoTien.Text)
                };

                // Lưu vào bảng thanh toán
                DatabaseHelper.ExecStoredNonQuery("sp_ThanhToan", p);

                // Cập nhật trạng thái đơn đặt
                string sql = "UPDATE BangDatTour SET TrangThai='Paid' WHERE MaDatTour=@id";
                SqlParameter[] p2 = { new SqlParameter("@id", hdfMaDatTour.Value) };
                DatabaseHelper.ExecNonQuery(sql, p2);

                Response.Redirect("~/Customer/MyBookings.aspx");
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Lỗi: " + ex.Message;
            }
        }
    }
}

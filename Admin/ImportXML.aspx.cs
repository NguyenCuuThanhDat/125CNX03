using System;
using System.Data;
using System.Data.SqlClient;
using TravelTourDuLichCK.DAL;

namespace TravelTourDuLichCK.Admin
{
    public partial class ImportXML : System.Web.UI.Page
    {
        protected void btnImportTour_Click(object sender, EventArgs e)
        {
            if (!fileTour.HasFile)
            {
                lblMessage.Text = "Chưa chọn file!";
                return;
            }

            string path = Server.MapPath("~/App_Data/XML/" + fileTour.FileName);
            fileTour.SaveAs(path);

            DataSet ds = new DataSet();
            ds.ReadXml(path);

            DataTable dt = ds.Tables[0];

            foreach (DataRow r in dt.Rows)
            {
                string sql = @"
INSERT INTO BangTour (TieuDe, MoTaNgan, MoTaChiTiet, GiaCoBan, TaoBoi, KichHoat)
VALUES (@tieu, @ngan, @chi, @gia, NULL, 1)
";

                SqlParameter[] p =
                {
                    new SqlParameter("@tieu", r["TieuDe"]),
                    new SqlParameter("@ngan", r["MoTaNgan"]),
                    new SqlParameter("@chi", r["MoTaChiTiet"]),
                    new SqlParameter("@gia", r["GiaCoBan"])
                };

                DatabaseHelper.ExecNonQuery(sql, p);
            }

            lblMessage.Text = "✔ Nhập Tour XML thành công!";
        }

        protected void btnImportLich_Click(object sender, EventArgs e)
        {
            if (!fileLich.HasFile)
            {
                lblMessage.Text = "Chưa chọn file!";
                return;
            }

            string path = Server.MapPath("~/App_Data/XML/" + fileLich.FileName);
            fileLich.SaveAs(path);

            DataSet ds = new DataSet();
            ds.ReadXml(path);

            DataTable dt = ds.Tables[0];

            foreach (DataRow r in dt.Rows)
            {
                string sql = @"
INSERT INTO BangLichTour (MaTour, NgayKhoiHanh, TongSoCho, SoChoTrong, GiaMoiNguoi)
VALUES (@tour, @ngay, @tong, @trong, @gia)
";

                SqlParameter[] p =
                {
                    new SqlParameter("@tour", r["MaTour"]),
                    new SqlParameter("@ngay", r["NgayKhoiHanh"]),
                    new SqlParameter("@tong", r["TongSoCho"]),
                    new SqlParameter("@trong", r["SoChoTrong"]),
                    new SqlParameter("@gia", r["GiaMoiNguoi"])
                };

                DatabaseHelper.ExecNonQuery(sql, p);
            }

            lblMessage.Text = "✔ Nhập Lịch XML thành công!";
        }

        protected void btnImportBooking_Click(object sender, EventArgs e)
        {
            if (!fileBooking.HasFile)
            {
                lblMessage.Text = "Chưa chọn file!";
                return;
            }

            string path = Server.MapPath("~/App_Data/XML/" + fileBooking.FileName);
            fileBooking.SaveAs(path);

            DataSet ds = new DataSet();
            ds.ReadXml(path);

            DataTable dt = ds.Tables[0];

            foreach (DataRow r in dt.Rows)
            {
                string sql = @"
INSERT INTO BangDatTour (MaLich, MaKhachHang, SoNguoi, TongTien, TrangThai)
VALUES (@lich, @kh, @so, @tien, @tt)
";

                SqlParameter[] p =
                {
                    new SqlParameter("@lich", r["MaLich"]),
                    new SqlParameter("@kh", r["MaKhachHang"]),
                    new SqlParameter("@so", r["SoNguoi"]),
                    new SqlParameter("@tien", r["TongTien"]),
                    new SqlParameter("@tt", r["TrangThai"])
                };

                DatabaseHelper.ExecNonQuery(sql, p);
            }

            lblMessage.Text = "✔ Nhập Booking XML thành công!";
        }
    }
}

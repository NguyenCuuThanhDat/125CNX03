using System;
using System.Data;
using System.Data.SqlClient;
using TravelTourDuLichCK.DAL;

namespace TravelTourDuLichCK.Customer
{
    public partial class TourDetail : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string id = Request.QueryString["id"];
                if (id == null) Response.Redirect("~/Default.aspx");

                LoadTour(id);
                LoadImages(id);
                LoadSchedules(id);
            }
        }

        void LoadTour(string id)
        {
            string sql = "SELECT * FROM BangTour WHERE MaTour = @id";

            SqlParameter[] p = { new SqlParameter("@id", id) };
            DataTable dt = DatabaseHelper.ExecQuery(sql, p);

            if (dt.Rows.Count == 0) return;

            lblTieuDe.Text = dt.Rows[0]["TieuDe"].ToString();
            lblMoTa.Text = dt.Rows[0]["MoTaChiTiet"].ToString();
        }

        void LoadImages(string id)
        {
            string sql = "SELECT * FROM BangAnhTour WHERE MaTour = @id";
            SqlParameter[] p = { new SqlParameter("@id", id) };

            rpImages.DataSource = DatabaseHelper.ExecQuery(sql, p);
            rpImages.DataBind();
        }

        void LoadSchedules(string id)
        {
            string sql = "SELECT * FROM BangLichTour WHERE MaTour = @id ORDER BY NgayKhoiHanh";

            SqlParameter[] p = { new SqlParameter("@id", id) };
            gvLich.DataSource = DatabaseHelper.ExecQuery(sql, p);
            gvLich.DataBind();
        }
    }
}

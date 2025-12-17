using System;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI.WebControls;
using TravelTourDuLichCK.DAL;
using TravelTourDuLichCK.Models;

namespace TravelTourDuLichCK.Admin
{
    public partial class TourImages : System.Web.UI.Page
    {
        int maTour;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.QueryString["id"] == null)
            {
                Response.Redirect("~/Admin/TourList.aspx");
                return;
            }

            if (!int.TryParse(Request.QueryString["id"], out maTour))
            {
                Response.Redirect("~/Admin/TourList.aspx");
                return;
            }

            hdfTourId.Value = maTour.ToString();

            if (!IsPostBack)
                LoadImages();
        }


        void LoadImages()
        {
            rpAnhTour.DataSource = AnhTourDAL.GetByTour(maTour);
            rpAnhTour.DataBind();
        }

        protected void btnUpload_Click(object sender, EventArgs e)
        {
            if (!fileAnh.HasFile)
                return;

            // Tạo tên file duy nhất
            string fileName = DateTime.Now.Ticks + "_" + fileAnh.FileName;
            string folder = Server.MapPath("~/Uploads/Tours/");
            string filePath = folder + fileName;

            // Nếu thư mục chưa có thì tạo
            if (!Directory.Exists(folder))
                Directory.CreateDirectory(folder);

            // Lưu file
            fileAnh.SaveAs(filePath);

            // Lưu vào DB
            AnhTour img = new AnhTour
            {
                MaTour = maTour,
                DuongDanAnh = "~/Uploads/Tours/" + fileName,
                ChuThich = txtChuThich.Text.Trim()
            };

            AnhTourDAL.Insert(img);

            txtChuThich.Text = "";
            LoadImages();
        }
        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin/TourList.aspx");
        }
        protected void rpAnhTour_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "deleteImg")
            {
                string sql = "DELETE FROM BangAnhTour WHERE MaAnh=@id";
                SqlParameter[] p = { new SqlParameter("@id", e.CommandArgument) };

                DatabaseHelper.ExecNonQuery(sql, p);

                LoadImages();
            }
        }

    }
}

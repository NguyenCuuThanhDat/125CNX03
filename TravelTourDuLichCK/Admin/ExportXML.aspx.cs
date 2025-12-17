using System;
using System.Data;
using System.IO;
using TravelTourDuLichCK.DAL;

namespace TravelTourDuLichCK.Admin
{
    public partial class ExportXML : System.Web.UI.Page
    {
        string folder;

        protected void Page_Load(object sender, EventArgs e)
        {
            folder = Server.MapPath("~/App_Data/XML/");

            // nếu thư mục chưa tồn tại thì tự tạo
            if (!Directory.Exists(folder))
                Directory.CreateDirectory(folder);
        }

        protected void btnTour_Click(object sender, EventArgs e)
        {
            DataTable dt = DatabaseHelper.ExecQuery("SELECT * FROM BangTour");

            DataSet ds = new DataSet("ExportData");

            DataTable tb = dt.Clone();   // Copy structure
            tb.TableName = "BangTour";   // Set table name

            foreach (DataRow r in dt.Rows)
                tb.ImportRow(r);         // Copy data safely

            ds.Tables.Add(tb);
            ds.WriteXml(folder + "Tours.xml", XmlWriteMode.WriteSchema);

            lblMsg.Text = "✔ Xuất Tour XML thành công!";
        }



        protected void btnLich_Click(object sender, EventArgs e)
        {
            DataTable dt = DatabaseHelper.ExecQuery("SELECT * FROM BangLichTour");

            DataSet ds = new DataSet("ExportData");

            DataTable tb = dt.Clone();
            tb.TableName = "BangLichTour";

            foreach (DataRow r in dt.Rows)
                tb.ImportRow(r);

            ds.Tables.Add(tb);
            ds.WriteXml(folder + "LichTour.xml", XmlWriteMode.WriteSchema);

            lblMsg.Text = "✔ Xuất Lịch XML thành công!";
        }



        protected void btnBooking_Click(object sender, EventArgs e)
        {
            DataTable dt = DatabaseHelper.ExecQuery("SELECT * FROM BangDatTour");

            DataSet ds = new DataSet("ExportData");

            DataTable tb = dt.Clone();
            tb.TableName = "BangDatTour";

            foreach (DataRow r in dt.Rows)
                tb.ImportRow(r);

            ds.Tables.Add(tb);
            ds.WriteXml(folder + "Booking.xml", XmlWriteMode.WriteSchema);

            lblMsg.Text = "✔ Xuất Đặt Tour XML thành công!";
        }


    }
}

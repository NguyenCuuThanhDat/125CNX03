using System;
using System.Data.SqlClient;
using TravelTourDuLichCK.DAL;

namespace TravelTourDuLichCK.Admin
{
    public partial class BookingCancel : System.Web.UI.Page
    {
        protected void btnCancel_Click(object sender, EventArgs e)
        {
            string id = Request.QueryString["id"];
            if (id == null) return;

            string sql = "UPDATE BangDatTour SET TrangThai='Canceled' WHERE MaDatTour=@id";

            DatabaseHelper.ExecNonQuery(sql, new[] {
                new SqlParameter("@id", id)
            });

            Response.Redirect("~/Admin/BookingList.aspx");
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin/BookingList.aspx");
        }
    }
}

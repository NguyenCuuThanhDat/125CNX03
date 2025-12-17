using System;
using TravelTourDuLichCK.DAL;
using System.Data.SqlClient;

namespace TravelTourDuLichCK.Admin
{
    public partial class BookingApprove : System.Web.UI.Page
    {
        protected void btnApprove_Click(object sender, EventArgs e)
        {
            string id = Request.QueryString["id"];
            if (id == null) return;

            string sql = "UPDATE BangDatTour SET TrangThai='Approved' WHERE MaDatTour=@id";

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

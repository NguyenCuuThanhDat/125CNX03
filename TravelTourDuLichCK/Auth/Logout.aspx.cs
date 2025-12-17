using System;
using System.Web;

namespace TravelTourDuLichCK.Auth
{
    public partial class Logout : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Xóa session đăng nhập
            Session.Clear();
            Session.Abandon();

            // Quay về trang đăng nhập
            Response.Redirect("~/Auth/Login.aspx");
        }
    }
}

using System;
using TravelTourDuLichCK.DAL;
using TravelTourDuLichCK.Models;

namespace TravelTourDuLichCK.Auth
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Nếu đã đăng nhập thì chuyển về trang admin
                if (Session["CURRENT_USER"] != null)
                {
                    Response.Redirect("~/Admin/Dashboard.aspx");
                }
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string user = txtUser.Text.Trim();
            string pass = txtPass.Text.Trim();

            if (string.IsNullOrEmpty(user) || string.IsNullOrEmpty(pass))
            {
                lblMessage.Text = "Vui lòng nhập đầy đủ tài khoản và mật khẩu.";
                return;
            }

            User u = UserDAL.CheckLogin(user, pass);
            if (u == null)
            {
                lblMessage.Text = "Tài khoản hoặc mật khẩu không đúng, hoặc tài khoản đã bị khóa.";
                return;
            }

            // Lưu thông tin người dùng vào Session
            Session["CURRENT_USER"] = u;
            Session["USERID"] = u.MaNguoiDung;   // 🔥 Quan trọng nhất
            Session["ROLE"] = u.TenVaiTro;       // Admin / Staff / Customer

            // Điều hướng theo vai trò
            if (u.TenVaiTro == "Admin" || u.TenVaiTro == "Staff")
                Response.Redirect("~/Admin/Dashboard.aspx");
            else
                Response.Redirect("~/Default.aspx");
        }

    }
}

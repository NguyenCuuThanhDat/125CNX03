using System;

namespace TravelTourDuLichCK
{
    public partial class Site : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadRoleMenu();
        }

        void LoadRoleMenu()
        {
            // Ẩn toàn bộ menu trước
            menuAdmin.Visible = false;
            menuStaff.Visible = false;
            menuCustomer.Visible = false;

            if (Session["ROLE"] == null)
            {
                // Không login → chỉ cho customer xem Default.aspx
                menuCustomer.Visible = true;
                litUser.Text = "Khách vãng lai";
                return;
            }

            string role = Session["ROLE"].ToString();
            string name = Session["FULLNAME"]?.ToString() ?? "";

            litUser.Text = $"{name} ({role})";

            switch (role)
            {
                case "Admin":
                    menuAdmin.Visible = true;
                    break;

                case "Staff":
                    menuStaff.Visible = true;
                    break;

                case "Customer":
                    menuCustomer.Visible = true;
                    break;
            }
        }
    }
}

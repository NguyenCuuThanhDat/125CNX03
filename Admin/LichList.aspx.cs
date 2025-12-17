using System;
using System.Data;
using System.Data.SqlClient;
using TravelTourDuLichCK.DAL;

namespace TravelTourDuLichCK.Admin
{
    public partial class LichList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            RoleHelper.RequireRole("Admin", "Staff");

            if (!IsPostBack)
            {
                LoadData();
            }
        }

        void LoadData()
        {
            string sql =
                @"SELECT MaLich, NgayKhoiHanh, TongSoCho, SoChoTrong, GiaMoiNguoi 
                  FROM BangLichTour
                  ORDER BY NgayKhoiHanh ASC";

            gvLich.DataSource = DatabaseHelper.ExecQuery(sql);
            gvLich.DataBind();
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            string tourId = Request.QueryString["tour"];
            Response.Redirect("~/Admin/LichCreate.aspx?tour=" + tourId);
        }


        protected void gvLich_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName == "edit")
            {
                string id = e.CommandArgument.ToString();
                Response.Redirect("~/Admin/LichEdit.aspx?id=" + id);
            }
        }
    }
}

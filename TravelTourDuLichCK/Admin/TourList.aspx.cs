using System;
using TravelTourDuLichCK.DAL;

namespace TravelTourDuLichCK.Admin
{
    public partial class TourList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadData();
        }

        private void LoadData()
        {
            gvTour.DataSource = TourDAL.GetAll();
            gvTour.DataBind();
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin/TourCreate.aspx");
        }

        protected void gvTour_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "editItem")
                Response.Redirect("~/Admin/TourEdit.aspx?id=" + id);

            if (e.CommandName == "images")
                Response.Redirect("~/Admin/TourImages.aspx?id=" + id);

            if (e.CommandName == "lich")
                Response.Redirect("~/Admin/LichList.aspx?tour=" + id);
        }
    }
}

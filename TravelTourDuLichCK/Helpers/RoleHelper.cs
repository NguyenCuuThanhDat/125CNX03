using System;
using System.Web;

namespace TravelTourDuLichCK
{
    public static class RoleHelper
    {
        public static bool IsLogged()
        {
            return HttpContext.Current.Session["CURRENT_USER"] != null;
        }

        public static string GetRole()
        {
            return (HttpContext.Current.Session["ROLE"] ?? "").ToString();
        }

        public static void RequireRole(params string[] roles)
        {
            string role = GetRole();

            if (!IsLogged() || Array.IndexOf(roles, role) < 0)
            {
                HttpContext.Current.Response.Redirect("~/Unauthorized.aspx");
            }
        }
    }
}

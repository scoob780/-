using System;
using System.Data;
using WebApplication1;

namespace WebApplication1
{
    public partial class AdminDeleteUser : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Admin"] == null || (bool)Session["Admin"] != true)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            string email = Request.QueryString["email"];
            if (string.IsNullOrEmpty(email))
            {
                Response.Redirect("AdminHome.aspx");
                return;
            }

            // הצגת המייל למשתמש
            userEmailDisplay.InnerText = email;

            // בדיקה שזה לא מנהל (ליתר ביטחון אם מישהו ניסה לעקוף דרך הכתובת)
            string checkQuery = "SELECT isAdmin FROM tbl_users WHERE Email='" + email + "'";
            DataTable dt = SqlDBHelper.ExecuteSelectQuery(checkQuery);
            if (dt.Rows.Count > 0 && dt.Rows[0]["isAdmin"] != DBNull.Value && (bool)dt.Rows[0]["isAdmin"])
            {
                Response.Write("<script>alert('אין אפשרות למחוק מנהל מערכת!'); window.location.href='AdminHome.aspx';</script>");
            }
        }

        protected void btnConfirm_Click(object sender, EventArgs e)
        {
            string email = Request.QueryString["email"];
            string queryStr = "DELETE FROM tbl_users WHERE Email='" + email + "'";

            if (SqlDBHelper.ExecuteNonQuery(queryStr))
                Response.Redirect("AdminHome.aspx");
            else
                Response.Redirect("AdminHome.aspx?code=2");
        }
    }
}
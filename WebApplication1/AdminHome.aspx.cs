using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using WebApplication1;

namespace WebApplication1
{
    public partial class AdminHome : System.Web.UI.Page
    {
        public string adm = "";
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Admin"] == null || (bool)Session["Admin"] != true)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            string queryStr = "SELECT * FROM tbl_users WHERE 1=1";
            string generalSearch = Request.Form["genericSearch"];
            string genderFilter = Request.Form["userGender"];

            if (!string.IsNullOrEmpty(generalSearch))
            {
                queryStr += " AND (Email LIKE N'%" + generalSearch + "%' OR Username LIKE N'%" + generalSearch + "%' OR FullName LIKE N'%" + generalSearch + "%')";
            }

            if (!string.IsNullOrEmpty(genderFilter) && genderFilter != "all")
            {
                queryStr += " AND gender = '" + genderFilter + "'";
            }

            DataTable table = SqlDBHelper.ExecuteSelectQuery(queryStr);

            int length = table.Rows.Count;
            if (length > 0)
            {
                adm = "";
                adm += "<table border='1' style='width:100%; text-align:center;'>";
                adm += "<tr><th>דואר אלקטרוני</th><th>שם משתמש</th><th>שם מלא</th><th>מספר טלפון</th><th>גיל</th><th>מין</th><th>מנהל?</th><th colspan=2>פעולות</th></tr>";

                for (int i = 0; i < length; i++)
                {
                    string currentEmail = table.Rows[i]["Email"].ToString();
                    bool isRowAdmin = (table.Rows[i]["isAdmin"] != DBNull.Value && (bool)table.Rows[i]["isAdmin"]);

                    adm += "<tr>";
                    adm += "<td>" + currentEmail + "</td>";
                    adm += "<td>" + table.Rows[i]["Username"] + "</td>";
                    adm += "<td>" + table.Rows[i]["FullName"] + "</td>";
                    adm += "<td>" + table.Rows[i]["phoneNumber"] + "</td>";
                    adm += "<td>" + table.Rows[i]["age"] + "</td>";
                    adm += "<td>" + table.Rows[i]["gender"] + "</td>";
                    adm += "<td>" + (isRowAdmin ? "כן" : "לא") + "</td>";

                    // חסימה: אם המשתמש בשורה הוא מנהל, לא נציג כפתורי עריכה ומחיקה
                    if (!isRowAdmin)
                    {
                        adm += "<td><a href='AdminEditUser.aspx?email=" + currentEmail + "'>ערוך</a></td>";
                        adm += "<td><a href='AdminUserDelete.aspx?email=" + currentEmail + "'>מחק</a></td>";
                    }
                    else
                    {
                        adm += "<td colspan='2' style='color:gray;'>מנהל מערכת</td>";
                    }

                    adm += "</tr>";
                }
                adm += "</table>";
                userstable.InnerHtml = adm;
            }
            else
            {
                userstable.InnerHtml = "<h3>לא נמצאו משתמשים</h3>";
            }
        }
    }
}
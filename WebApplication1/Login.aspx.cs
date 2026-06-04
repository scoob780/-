using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using WebApplication1;

namespace WebApplication1
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) // אבחנה האם טעינה ראשונה של הקובץ או לאחר שליחת הטופס
            {
                // הוספת isAdmin למשתנים
                string queryStr, name, isAdmin;
                string mail = Request.Form["Email"];
                string password = Request.Form["Password"];

                // בדיקה האם קיימת רשומה בטבלה עם אותם ערכים (לפי שמות העמודות שלך)
                queryStr = "Select * from tbl_users where Email = '" + mail + "' AND Password = '" + password + "'";

                // שליפת השם המלא וסוג המשתמש (isAdmin)
                name = SqlDBHelper.GetFieldValue(queryStr, "FullName");
                isAdmin = SqlDBHelper.GetFieldValue(queryStr, "isAdmin");

                // בדיקת מנהל - לפי המבנה של המצגת
                if (isAdmin != null && isAdmin.ToLower() == "true")
                {
                    Session["FullName"] = "מנהל";
                    Session["Admin"] = true; // חשוב כדי שהדפים האחרים שכתבנו יעבדו
                    // עדכון מונה (וודא ש-Application["counter"] מאותחל ב-Global.asax)
                    if (Application["counter"] != null)
                        Application["counter"] = (int)Application["counter"] + 1;
                    Response.Redirect("AdminHome.aspx");
                }
                // כניסת משתמש רגיל
                else if (name != null)
                {
                    Session["FullName"] = name;

                    // עדכון מונה (וודא ש-Application["counter"] מאותחל ב-Global.asax)
                    if (Application["counter"] != null)
                        Application["counter"] = (int)Application["counter"] + 1;

                    Response.Redirect("homepage.aspx");
                }
                else // כשלון
                {
                    Response.Redirect("Login.aspx?code=1");
                }
            }
        }
    }
}
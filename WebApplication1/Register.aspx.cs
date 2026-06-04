using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using WebApplication1;

namespace WebApplication1
{
    public partial class Register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
            {
                string queryStr;

                string Email = Request.Form["Email"];
                string Username = Request.Form["Username"];
                string Password = Request.Form["Password"];
                string FullName = Request.Form["FullName"];
                string PhoneNumber = Request.Form["phoneNumber"];
                string Age = Request.Form["age"];
                string Gender = Request.Form["gender"];
                string terms = Request.Form["terms"];

                // בדיקה האם האימייל כבר קיים במערכת
                queryStr = "Select * from tbl_users where Email = '" + Email + "'";

                if (SqlDBHelper.IsExist(queryStr) == true)
                {
                    Response.Redirect("Register.aspx?code=1");
                }
                else
                {
                    // בניית שאילתת ההכנסה (Insert)
                    queryStr = "insert into tbl_users ";
                    queryStr += "(Email, Username, Password, FullName, phoneNumber, age, gender, terms, isAdmin)";
                    queryStr += " VALUES (";
                    queryStr += "'" + Email + "'";
                    queryStr += ",N'" + Username + "'";
                    queryStr += ",'" + Password + "'";
                    queryStr += ",N'" + FullName + "'";
                    queryStr += ",'" + PhoneNumber + "'";
                    queryStr += ",'" + Age + "'";
                    queryStr += ",'" + Gender + "'";
                    queryStr += ",'" + terms + "'";
                    queryStr += ", 'false'"; // ברירת מחדל למשתמש חדש: לא מנהל
                    queryStr += ")";

                    if (SqlDBHelper.ExecuteNonQuery(queryStr) == true)
                    {
                        // --- כאן קורה הקסם של ה"התחברות אוטומטית" ---

                        // 1. שמירת השם ב-Session כדי שהאתר יזהה את המשתמש
                        Session["FullName"] = FullName;

                        // 2. הגדרת Admin כ-false (כי הוא הרגע נרשם כמשתמש רגיל)
                        Session["Admin"] = false;

                        // 3. עדכון מונה המשתמשים (כמו שעשינו ב-Login)
                        if (Application["counter"] != null)
                        {
                            Application.Lock(); // מומלץ לנעול כשמעדכנים משתנה גלובלי
                            Application["counter"] = (int)Application["counter"] + 1;
                            Application.UnLock();
                        }

                        // עכשיו נעביר אותו לדף הבית כשהוא כבר מחובר
                        Response.Redirect("Homepage.aspx");
                    }
                    else
                    {
                        Response.Redirect("Register.aspx?code=2");
                    }
                }
            }
        }
    }
}
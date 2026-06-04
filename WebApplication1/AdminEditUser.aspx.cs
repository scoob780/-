using System;
using System.Data;
using System.Web.UI;

namespace WebApplication1
{
    public partial class AdminEditUser : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Admin"] == null || (bool)Session["Admin"] != true)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                string emailFromUrl = Request.QueryString["email"];

                // בדיקה שזה לא מנהל - אסור לערוך מנהלים
                string checkQuery = "SELECT isAdmin FROM tbl_users WHERE Email='" + emailFromUrl + "'";
                DataTable dtCheck = SqlDBHelper.ExecuteSelectQuery(checkQuery);
                if (dtCheck.Rows.Count > 0 && dtCheck.Rows[0]["isAdmin"] != DBNull.Value && (bool)dtCheck.Rows[0]["isAdmin"])
                {
                    Response.Write("<script>alert('אין אפשרות לערוך מנהל מערכת!'); window.location.href='AdminHome.aspx';</script>");
                    return;
                }

                FirstRender(); // הקריאה הקיימת שלך
            }
        }

        private void FirstRender()
        {
            string emailFromUrl = Request.QueryString["email"];

            if (emailFromUrl != null)
            {
                string queryStr = "SELECT * FROM tbl_users WHERE Email = '" + emailFromUrl + "'";
                DataTable dt = SqlDBHelper.ExecuteSelectQuery(queryStr);

                if (dt.Rows.Count > 0)
                {
                    userMail.Value = dt.Rows[0]["Email"].ToString();
                    userFname.Value = dt.Rows[0]["Username"].ToString();
                    userLname.Value = dt.Rows[0]["FullName"].ToString();
                    userPhone.Value = dt.Rows[0]["phoneNumber"].ToString();

                    // עדכון בחירת הגיל ב-Select
                    string ageValue = dt.Rows[0]["age"].ToString();
                    userAge.Value = ageValue;

                    // עדכון המין (תואם ל-Male/Female של דף ההרשמה)
                    string gender = dt.Rows[0]["gender"].ToString();
                    if (gender == "Male") male.Checked = true;
                    else if (gender == "Female") female.Checked = true;

                    if (dt.Rows[0]["isAdmin"] != DBNull.Value && (bool)dt.Rows[0]["isAdmin"])
                        isAdmin.Checked = true;
                }
            }
        }

        protected void UpdateUserData(object sender, EventArgs e)
        {
            // שליפת המין הנבחר
            string uGender = male.Checked ? "Male" : "Female";
            int adminVal = isAdmin.Checked ? 1 : 0;

            string queryStr = "UPDATE tbl_users SET ";
            queryStr += "Username = N'" + userFname.Value + "', ";
            queryStr += "FullName = N'" + userLname.Value + "', ";
            queryStr += "gender = '" + uGender + "', ";
            queryStr += "phoneNumber = '" + userPhone.Value + "', ";
            queryStr += "age = '" + userAge.Value + "', "; // כאן זה נשמר כטקסט (כמו 10-20)
            queryStr += "isAdmin = " + adminVal;
            queryStr += " WHERE Email = '" + userMail.Value + "'";

            if (SqlDBHelper.ExecuteNonQuery(queryStr))
                Response.Redirect("AdminHome.aspx");
            else
                Response.Redirect("AdminHome.aspx?code=1");
        }
    }
}
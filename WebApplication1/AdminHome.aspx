<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="AdminHome.aspx.cs" Inherits="WebApplication1.AdminHome" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h1>טבלת משתמשים</h1>
    
    <h3>סינון תוצאות חיפוש לפי:</h3>
    <form name="search" method="post" action="AdminHome.aspx" runat="server">
        <table>
            <tr>
                <td>
                    <label style="font-weight: bold;">חיפוש כללי (אימייל/שם):</label>
                    <input type="text" name="genericSearch" id="genericSearch" />
                </td>

                <td style="width: 10%;"></td>

                <td>
                    <label style="font-weight: bold;">מגדר:</label>
                    <input type="radio" id="male" name="userGender" value="male" /> זכר
                    <input type="radio" id="female" name="userGender" value="female" /> נקבה
                    <input type="radio" id="all" name="userGender" value="all" checked /> הכל
                </td>

                <td style="width: 10%;"></td>
                <td>
                    <input type="submit" name="submitSearch" id="submitSearch" value="סינון" />
                </td>
            </tr>
        </table>
    </form>
    <br />
    <hr />

    <p id="DebugPlace" style="color:black; font-weight:bold" runat="server"></p>

    <div id="userstable" runat="server">
        <%-- הטבלה תיווצר כאן בצד השרת --%>
    </div>
</asp:Content>
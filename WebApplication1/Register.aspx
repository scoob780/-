<%@ Page Title="Register" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="WebApplication1.Register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <h1 class="main-title">Register</h1>

    <form method="post" action="Register.aspx" runat="server">
        <table class="form-table">
            <!-- שם משתמש -->
            <tr>
                <td>
                    <label for="username">Username:</label></td>
                <td>
                    <input type="text" id="username" name="username" required /></td>
            </tr>

            <!-- סיסמה -->
            <tr>
                <td>
                    <label for="password">Password:</label></td>
                <td>
                    <input type="password" id="password" name="password" required /></td>
            </tr>

           <%-- אימייל--%>
            <tr>
                <td>
                    <label for="Email">Email:</label></td>
                <td>
                    <input type="text" id="Email" name="Email" required /></td>
                <tr>

                    <!-- אימות סיסמה -->
                    <tr>
                        <td>
                            <label for="confirmPassword">Confirm Password:</label></td>
                        <td>
                            <input type="password" id="confirmPassword" name="confirmPassword" required /></td>
                    </tr>

            <!-- שם מלא -->
            <tr>
                <td>
                    <label for="fullName">Full Name:</label></td>
                <td>
                    <input type="text" id="fullName" name="fullName" required /></td>
            </tr>


            <!-- מין -->
            <tr>
                <td>Gender:</td>
                <td>
                    <input type="radio" id="male" name="gender" value="Male" required />
                    <label for="male">Male</label>
                    <input type="radio" id="female" name="gender" value="Female" />
                    <label for="female">Female</label>
                </td>
            </tr>

            <!-- מספר טלפון -->
            <tr>
                <td>
                    <label for="phone">Phone:</label></td>
                <td>
                    <input type="text" id="phoneNumber" name="phoneNumber" /></td>
            </tr>

            <!-- גיל -->
            <tr>
                <td>
                    <label for="age">Age:</label></td>
                <td>
                    <select id="age" name="age">
                        <option value="10-20">10-20</option>
                        <option value="21-30">21-30</option>
                        <option value="31-40">31-40</option>
                        <option value="41+">41+</option>
                    </select>
                </td>
            </tr>



            <!-- תיבת סימון נוספת (לדוגמא: קבלת תנאי שימוש) -->
            <tr>
                <td>Accept Terms:</td>
                <td>
                    <input type="checkbox" id="terms" name="terms" value="Accepted" required />
                    <label for="terms">I accept the terms and conditions</label>
                </td>
            </tr>

            <!-- כפתורי Submit וניקוי -->
            <tr>
                <td colspan="2" style="text-align: center;">
                    <input type="submit" value="Register" class="submit-btn" />
                    <input type="reset" value="Clear" class="submit-btn" />
                </td>
            </tr>
        </table>
    </form>

</asp:Content>

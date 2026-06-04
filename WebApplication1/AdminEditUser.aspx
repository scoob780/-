<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="AdminEditUser.aspx.cs" Inherits="WebApplication1.AdminEditUser" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* מרכז את כל התיבה לאמצע הדף */
        .edit-container {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            margin: 50px auto;
            width: 100%;
        }
        .box {
            background-color: #f9f9f9;
            border: 1px solid #ccc;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="edit-container">
        <h2>עדכון פרטי משתמש רשום</h2>
        <br />

        <div class="box" style="width: 30em; padding: 25px;">
            <form id="updateForm" runat="server">
                <table style="width: 100%; border-spacing: 10px;">
                    <tr>
                        <td style="width: 35%;">Email:</td>
                        <td><input type="text" id="userMail" readonly runat="server" style="background-color:#eee; width:100%;"/></td>
                    </tr>
                    <tr>
                        <td>Username:</td>
                        <td><input type="text" id="userFname" runat="server" style="width:100%;"/></td>
                    </tr>
                    <tr>
                        <td>Full Name:</td>
                        <td><input type="text" id="userLname" runat="server" style="width:100%;"/></td>
                    </tr>
                    <tr>
                        <td>Phone:</td>
                        <td><input type="text" id="userPhone" runat="server" style="width:100%;"/></td>
                    </tr>
                    <tr>
                        <td>Age:</td>
                        <td>
                            <select id="userAge" runat="server" style="width:100%;">
                                <option value="10-20">10-20</option>
                                <option value="21-30">21-30</option>
                                <option value="31-40">31-40</option>
                                <option value="41+">41+</option>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <td>Gender:</td>
                        <td>
                            <input type="radio" id="male" name="gender" value="Male" runat="server"/> Male
                            <input type="radio" id="female" name="gender" value="Female" runat="server"/> Female
                        </td>
                    </tr>
                    <tr>
                        <td>Admin Status:</td>
                        <td><input type="checkbox" id="isAdmin" runat="server"/> Is Admin</td>
                    </tr>
                    <tr>
                        <td colspan="2" style="text-align: center; padding-top: 20px;">
                            <input type="submit" id="btnUpdate" value="Update User" runat="server" onserverclick="UpdateUserData" class="submit-btn" style="padding: 10px 20px; cursor:pointer;" />
                            <input type="button" value="Back" onclick="window.history.back();" style="padding: 10px 20px; cursor:pointer;">
                        </td>
                    </tr>
                </table>
            </form>
        </div>
    </div>
</asp:Content>
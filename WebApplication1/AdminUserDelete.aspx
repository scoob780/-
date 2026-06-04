<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="AdminUserDelete.aspx.cs" Inherits="WebApplication1.AdminDeleteUser" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .delete-box {
            text-align: center;
            margin: 100px auto;
            padding: 30px;
            border: 2px solid red;
            width: 350px;
            background-color: #fff1f1;
            border-radius: 15px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="delete-box">
        <h2>אישור מחיקה</h2>
        <p>האם למחוק את המשתמש:</p>
        <h4 runat="server" id="userEmailDisplay"></h4>
        <br />
        <form runat="server">
            <asp:Button ID="btnConfirm" runat="server" Text="כן, מחק!" OnClick="btnConfirm_Click" BackColor="Red" ForeColor="White" />
            &nbsp;&nbsp;
            <input type="button" value="ביטול" onclick="window.location.href='AdminHome.aspx';" />
        </form>
    </div>
</asp:Content>

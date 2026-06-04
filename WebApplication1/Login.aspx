<%@ Page Title="Login" Language="C#" MasterPageFile="~/Site1.Master"
    AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="WebApplication1.Login" %>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <h1 class="main-title">Login</h1>

    <form method="post" action="Login.aspx" runat="server">
        <table class="form-table">
            <tr>
                <td><label for="Email">Email:</label></td>
                <td><input type="text" id="Email" name="Email" required /></td>
            </tr>
            <tr>
                <td><label for="Password">Password:</label></td>
                <td><input type="Password" id="Password" name="Password" required /></td>
            </tr>
            <tr>
                <td colspan="2">
                    <input type="submit" value="Login" class="submit-btn" />
                </td>
            </tr>
        </table>
    </form>

</asp:Content>

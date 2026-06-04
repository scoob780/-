<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="2D Graphics.aspx.cs" Inherits="WebApplication1.WebForm1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link rel="stylesheet" type="text/css" href="StyleSheet1.css" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <h1 class="main-title">2D Graphics in Gaming</h1>

    <p>
        2D graphics are the backbone of early video games. These graphics are created using sprites and tiles, offering a flat, two-dimensional perspective.
    </p>

    <h2 id="gallery">Gallery of 2D Games</h2>

    <table class="gallery-table">
        <tr>
            <td><a href="\images\2d1.jpg" target="_blank"><img src="\images\2d1.jpg" class="gallery-img" /></a></td>
        </tr>
        <tr>
            <td><a href="\images\2d2.png" target="_blank"><img src="\images\2d2.png" class="gallery-img" /></a></td>
        </tr>
        <tr>
            <td><a href="\images\2d3.png" target="_blank"><img src="\images\2d3.png" class="gallery-img" /></a></td>
        </tr>
    </table>

    <ul>
        <li><a href="#gallery">Go to Gallery</a></li>
        <li><a href="Homepage.aspx">Back to Homepage</a></li>
        <li><a href="3D Graphics.aspx">Next: 3D Graphics</a></li>
    </ul>

</asp:Content>

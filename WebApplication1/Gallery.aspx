<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Gallery.aspx.cs" Inherits="WebApplication1.Gallery" %>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <h1>Graphics Gallery</h1>
    <p>Here are some examples of video game graphics evolution!</p>

    <table class="gallery-table">
        <tr>
            <td>
                <strong>Pokemon series graphics evolution:</strong><br/>
                <a href="\images\2d1.png" target="_blank">
                    <img src="\images\2d1.png" class="gallery-img" />
                </a>
                <p>From simple 2d pixel art to high poly 3d graphics! gotta catch them all!</p>
            </td>
        </tr>
        <tr>
            <td>
                <strong>Mario game evolution:</strong><br/>
                <a href="\images\2d2.jpg" target="_blank">
                    <img src="\images\2d2.jpg" class="gallery-img" />
                </a>
                <p>From a simple side scroller and platformer to a revolutionary 3d platoformer that pushes the limits! yahoo!</p>
            </td>
        </tr>
        <tr>
            <td>
                <strong>Resident evil series evolution:</strong><br/>
                <a href="\images\image3e.jpg" target="_blank">
                    <img src="\images\image3e.jpg" class="gallery-img" />
                </a>
                <p>A series of horros games that keeps pushing the graphical limits to brings new horrors to scare us!</p>
            </td>
        </tr>
    </table>

    <p><a href="Homepage.aspx">Back to Homepage</a></p>

</asp:Content>

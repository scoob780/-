<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="3D Graphics.aspx.cs" Inherits="WebApplication1.WebForm2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link rel="stylesheet" type="text/css" href="StyleSheet1.css" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <h1 class="main-title">3D Graphics: Then & Now</h1>

    <p>
        3D graphics revolutionized gaming by adding depth, realism, and immersive worlds.
        Early 3D games used very few polygons and simple textures, while modern titles
        feature millions of polygons, realistic lighting, and lifelike animations.
    </p>

    <h2 id="gallery">Gallery: Evolution of 3D Games</h2>

    <table class="gallery-table">
        <tr>
            <td>
                <strong>Then:</strong><br/>
                <a href="\images\doom.jpg" target="_blank">
                    <img src="\images\doom.jpg" class="gallery-img" />
                </a>
                <p>Early 3D game from the 90s: low-poly characters, flat textures.</p>
            </td>
        </tr>
        <tr>
            <td>
                <strong>Now:</strong><br/>
                <a href="\images\metro.jpg" target="_blank">
                    <img src="\images\metro.jpg" class="gallery-img" />
                </a>
                <p>Modern 3D game: high polygon count, advanced lighting, realistic textures.</p>
            </td>
        </tr>
    </table>

    <ul>
        <li><a href="#gallery">Jump to Gallery</a></li>
        <li><a href="2D Graphics.aspx">Back to 2D Graphics</a></li>
        <li><a href="GameEngines.aspx">Next: Game Engines</a></li>
    </ul>

</asp:Content>
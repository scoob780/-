<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="GameEngines.aspx.cs" Inherits="WebApplication1.GameEngines" %>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <h1>Evolution of Game Engines</h1>

    <p>
        Game engines are the software frameworks that allow developers to create games. 
        Over the years, engines have evolved from simple 2D rendering tools to complex 3D physics and real-time rendering platforms.
    </p>

    <h2 id="engines-list">Popular Game Engines</h2>

    <table class="gallery-table">
        <tr>
            <th>Engine</th>
            <th>Year Released</th>
            <th>Notable Games</th>
        </tr>
        <tr>
            <td>Unreal Engine</td>
            <td>1998</td>
            <td><a href="https://www.epicgames.com/unrealtournament" target="_blank">Unreal Tournament</a></td>
        </tr>
        <tr>
            <td>Unity</td>
            <td>2005</td>
            <td><a href="https://unity.com/games" target="_blank">Various Indie Games</a></td>
        </tr>
        <tr>
            <td>Frostbite</td>
            <td>2008</td>
            <td><a href="https://www.ea.com/frostbite" target="_blank">Battlefield Series</a></td>
        </tr>
    </table>

    <h2 id="engine-gallery">Engine Gallery</h2>

    <table class="gallery-table">
        <tr>
            <td><a href="\images\unreal.png" target="_blank"><img src="\images\unreal.png" class="gallery-img" /></a><br/>Unreal Engine</td>
        </tr>
        <tr>
            <td><a href="\images\unity.png" target="_blank"><img src="\images\unity.png" class="gallery-img" /></a><br/>Unity Engine</td>
        </tr>
        <tr>
            <td><a href="\images\frostbite.jpg" target="_blank"><img src="\images\frostbite.jpg" class="gallery-img" /></a><br/>Frostbite Engine</td>
        </tr>
    </table>

    <h2 id="learn-more">Learn More</h2>
    <ul>
        <li><a href="Homepage.aspx">Back to Homepage</a></li>
        <li><a href="2D Graphics.aspx#gallery">2D Graphics Gallery</a></li>
        <li><a href="3D Graphics.aspx#gallery">3D Graphics Gallery</a></li>
        <li><a href="https://en.wikipedia.org/wiki/Game_engine" target="_blank">Wikipedia: Game Engine</a></li>
    </ul>

</asp:Content>

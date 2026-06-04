<%@ Page Title="Homepage" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Homepage.aspx.cs" Inherits="WebApplication1.Homepage" %>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <h1>Video Game Graphics Evolution</h1>

    <p>
        Welcome to my site! Here we explore the evolution of video game graphics over the years,
        from simple pixel art to modern high-fidelity visuals.
    </p>
    
    <p>
        Want to see examples? Check out our <a href="Gallery.aspx">Graphics Gallery</a>!
    </p>

    <h2>Topics You Can Explore:</h2>
    <ul>
        <li><a href="2D Graphics.aspx">2D Graphics</a></li>
        <li><a href="3D Graphics.aspx">3D Graphics</a></li>
        <li><a href="GameEngines.aspx">Game Engines</a></li>
        <li><a href="Milestones.aspx">Milestones in Gaming</a></li>
        
        <%-- בדיקה האם המשתמש הוא מנהל כדי להציג קישורים נוספים --%>
        <% if (Session["Admin"] != null && (bool)Session["Admin"] == true) { %>
            <li><a href="AdminHome.aspx">דף הבית מנהל</a></li>
        <% } %>
    </ul>

</asp:Content>



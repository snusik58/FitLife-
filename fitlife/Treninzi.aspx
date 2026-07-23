<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Treninzi.aspx.cs" Inherits="fitlife.Treninzi" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Treninzi - FitLife</title>
    <link rel="stylesheet" href="style.css" />
</head>
<body>
<nav class="navbar">
    <div class="logo">FitLife <span>Studio</span></div>
    <div class="nav-links">
        <a href="Default.aspx">Početna</a>
        <asp:PlaceHolder ID="pnlGost" runat="server">
            <a href="Registracija.aspx">Registracija</a>
            <a href="Login.aspx">Login</a>
        </asp:PlaceHolder>
        <asp:PlaceHolder ID="pnlUlogovan" runat="server" Visible="false">
            <a href="Treninzi.aspx">Treninzi</a>
            <a href="Ishrana.aspx">Ishrana</a>
            <asp:PlaceHolder ID="pnlAdmin" runat="server" Visible="false">
                <a href="Admin.aspx">Admin</a>
            </asp:PlaceHolder>
            <a href="Logout.aspx">Odjavi se</a>
        </asp:PlaceHolder>
    </div>
    <asp:PlaceHolder ID="pnlPozdrav" runat="server" Visible="false">
        <span class="pozdrav">🏋 Zdravo, <asp:Label ID="lblKorisnik" runat="server" /></span>
    </asp:PlaceHolder>
</nav>
    <form runat="server">
        <div class="page-content">
            <h2 class="page-title">Treninzi</h2>
            <div class="search-bar">
                <asp:TextBox ID="txtPretraga" runat="server" CssClass="input-field" placeholder="Pretraži trening..." />
                <asp:DropDownList ID="ddlKategorija" runat="server" CssClass="input-field">
                    <asp:ListItem Value="">Sve kategorije</asp:ListItem>
                    <asp:ListItem Value="Grudi">Grudi</asp:ListItem>
                    <asp:ListItem Value="Noge">Noge</asp:ListItem>
                    <asp:ListItem Value="Ledja">Leđa</asp:ListItem>
                    <asp:ListItem Value="Ramena">Ramena</asp:ListItem>
                    <asp:ListItem Value="Ruke">Ruke</asp:ListItem>
                </asp:DropDownList>
                <asp:Button ID="btnPretrazi" runat="server" Text="Pretraži" CssClass="btn-green" OnClick="btnPretrazi_Click" />
            </div>
            <div class="cards-grid">
                <asp:Repeater ID="rptTreninzi" runat="server">
                    <ItemTemplate>
                        <div class="card">
                            <div class="card-header">
                                <h3><%# Eval("Naziv") %></h3>
                                <span class="badge"><%# Eval("Tezina") %></span>
                            </div>
                            <p class="card-kategorija"><%# Eval("Kategorija") %></p>
                            <p class="card-opis"><%# Eval("Opis") %></p>
                            <button class="btn-green">Započni trening</button>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </form>
    <footer>© 2026 FitLife Studio | Tvoj fitness put počinje ovde</footer>
</body>
</html>
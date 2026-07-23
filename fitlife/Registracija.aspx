<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Registracija.aspx.cs" Inherits="fitlife.Registracija" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Registracija - FitLife</title>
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
        <div class="form-wrapper">
            <div class="form-box">
                <h2>FitLife <span>Registracija</span></h2>
                <asp:TextBox ID="txtIme" runat="server" CssClass="input-field" placeholder="Ime" />
                <asp:TextBox ID="txtPrezime" runat="server" CssClass="input-field" placeholder="Prezime" />
                <asp:TextBox ID="txtKorisnickoIme" runat="server" CssClass="input-field" placeholder="Korisničko ime" />
                <asp:TextBox ID="txtLozinka" runat="server" CssClass="input-field" placeholder="Lozinka" TextMode="Password" />
                <asp:DropDownList ID="ddlPol" runat="server" CssClass="input-field">
                    <asp:ListItem Value="Muski">Muški</asp:ListItem>
                    <asp:ListItem Value="Zenski">Ženski</asp:ListItem>
                </asp:DropDownList>
                <asp:TextBox ID="txtGodine" runat="server" CssClass="input-field" placeholder="Godine" TextMode="Number" />
                <asp:TextBox ID="txtVisina" runat="server" CssClass="input-field" placeholder="Visina (cm)" TextMode="Number" />
                <asp:TextBox ID="txtTezina" runat="server" CssClass="input-field" placeholder="Težina (kg)" TextMode="Number" />
                <asp:DropDownList ID="ddlCilj" runat="server" CssClass="input-field">
                    <asp:ListItem Value="Masa">Masa</asp:ListItem>
                    <asp:ListItem Value="Mrsavljenje">Mršavljenje</asp:ListItem>
                    <asp:ListItem Value="Kondicija">Kondicija</asp:ListItem>
                    <asp:ListItem Value="Definicija">Definicija</asp:ListItem>
                </asp:DropDownList>
                <asp:Label ID="lblPoruka" runat="server" CssClass="poruka" />
                <asp:Button ID="btnRegistruj" runat="server" Text="Registruj se" CssClass="btn-green" OnClick="btnRegistruj_Click" />
            </div>
        </div>
    </form>
    <footer>© 2026 FitLife Studio | Tvoj fitness put počinje ovde</footer>
</body>
</html>
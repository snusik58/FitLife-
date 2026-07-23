<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="fitlife.Login" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Login - FitLife</title>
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
                <h2>FitLife <span>Login</span></h2>
                <asp:TextBox ID="txtKorisnickoIme" runat="server" CssClass="input-field" placeholder="Korisničko ime" />
                <asp:TextBox ID="txtLozinka" runat="server" CssClass="input-field" placeholder="Lozinka" TextMode="Password" />
                <asp:Label ID="lblPoruka" runat="server" CssClass="poruka" />
                <asp:Button ID="btnLogin" runat="server" Text="Prijavi se" CssClass="btn-green" OnClick="btnLogin_Click" />
                <p style="margin-top:10px; text-align:center;">Nemaš nalog? <a href="Registracija.aspx">Registruj se</a></p>
            </div>
        </div>
    </form>
    <footer>© 2026 FitLife Studio | Tvoj fitness put počinje ovde</footer>
</body>
</html>
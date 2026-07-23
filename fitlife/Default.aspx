<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="fitlife._Default" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>FitLife Studio</title>
    <link rel="stylesheet" href="style.css" />
</head>
<body>
    <form runat="server">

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
</nav>        <div class="hero">
            <h1>Transformiši svoje telo</h1>
            <p>FitLife Studio ti pomaže da pratiš treninge, ishranu i napredak na jednom mestu.</p>
            <a href="Registracija.aspx" class="btn-green">Započni sada</a>
        </div>

        <div class="stats">
            <div class="stat-box"><h2>500+</h2><p>Korisnika</p></div>
            <div class="stat-box"><h2>120+</h2><p>Vežbi</p></div>
            <div class="stat-box"><h2>50+</h2><p>Planova ishrane</p></div>
            <div class="stat-box"><h2>24/7</h2><p>Pristup</p></div>
        </div>

        <div class="features">
            <div class="feature-box">
                <h3>🏋 Treninzi</h3>
                <p>Broji vežbe po cilju i težini.</p>
            </div>
            <div class="feature-box">
                <h3>🥗 Ishrana</h3>
                <p>Planovi ishrane za masu i definiciju.</p>
            </div>
            <div class="feature-box">
                <h3>📈 Napredak</h3>
                <p>Prati svoje rezultate kroz vreme.</p>
            </div>
        </div>

        <br />
        <br />
        <div class="bmi-section">
    <h2 class="page-title">Zainteresovan si gde se trenutno nalaziš?</h2>
    <p class="bmi-opis">Izračunaj svoj BMI (Body Mass Index) i saznaj u kojoj kategoriji se nalaziš.</p>
    
    <div class="bmi-box">
        <div class="bmi-inputs">
            <div class="bmi-input-group">
                <label>Visina (cm)</label>
                <asp:TextBox ID="txtVisina" runat="server" CssClass="input-field" placeholder="npr. 180" TextMode="Number" />
            </div>
            <div class="bmi-input-group">
                <label>Težina (kg)</label>
                <asp:TextBox ID="txtTezina" runat="server" CssClass="input-field" placeholder="npr. 75" TextMode="Number" />
            </div>
            <asp:Button ID="btnBMI" runat="server" Text="Izračunaj BMI" CssClass="btn-green" OnClick="btnBMI_Click" />
        </div>
        <asp:Panel ID="pnlRezultat" runat="server" Visible="false" CssClass="bmi-rezultat">
            <h3>Tvoj BMI: <asp:Label ID="lblBMI" runat="server" CssClass="bmi-broj" /></h3>
            <p>Kategorija: <asp:Label ID="lblKategorija" runat="server" CssClass="bmi-kategorija" /></p>
            <div class="bmi-skala">
                <div class="bmi-skala-item pothranjen">Pothranjen<br/>&lt; 18.5</div>
                <div class="bmi-skala-item normalan">Normalan<br/>18.5 - 24.9</div>
                <div class="bmi-skala-item prekomerna">Prekomerna<br/>25 - 29.9</div>
                <div class="bmi-skala-item gojaznost">Gojaznost<br/>&gt; 30</div>
            </div>
        </asp:Panel>
    </div>
</div>
        <br />
        <br />
        <br />
      
        <footer>© 2026 FitLife Studio | Tvoj fitness put počinje ovde</footer>
    </form>
</body>
</html>
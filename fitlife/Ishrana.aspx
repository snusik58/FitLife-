<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Ishrana.aspx.cs" Inherits="fitlife.Ishrana" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Ishrana - FitLife</title>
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
            <h2 class="page-title">Ishrana</h2>
            <div class="search-bar">
                <asp:TextBox ID="txtPretraga" runat="server" CssClass="input-field" placeholder="Pretraži obrok..." />
                <asp:DropDownList ID="ddlTip" runat="server" CssClass="input-field">
                    <asp:ListItem Value="">Svi tipovi</asp:ListItem>
                    <asp:ListItem Value="Proteinska">Proteinska</asp:ListItem>
                    <asp:ListItem Value="Niskokalorijska">Niskokalorijska</asp:ListItem>
                    <asp:ListItem Value="Energetska">Energetska</asp:ListItem>
                    <asp:ListItem Value="Visoko proteinska">Visoko proteinska</asp:ListItem>
                </asp:DropDownList>
                <asp:Button ID="btnPretrazi" runat="server" Text="Pretraži" CssClass="btn-green" OnClick="btnPretrazi_Click" />
            </div>
            <div class="cards-grid">
                <asp:Repeater ID="rptIshrana" runat="server">
                    <ItemTemplate>
                        <div class="card">
                            <div class="card-header">
                                <h3><%# Eval("NazivObroka") %></h3>
                                <span class="badge"><%# Eval("TipIshrane") %></span>
                            </div>
                            <p class="card-kategorija">🍽 <%# Eval("Obrok") %></p>
                            <p class="card-opis">🔥 <%# Eval("Kalorije") %> kcal</p>
                            <button class="btn-green">Dodaj u plan</button>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </form>
    <footer>© 2026 FitLife Studio | Tvoj fitness put počinje ovde</footer>
</body>
</html>
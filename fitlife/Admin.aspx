<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Admin.aspx.cs" Inherits="fitlife.Admin" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Admin - FitLife</title>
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
</nav>
        <div class="page-content">
            <h2 class="page-title">FITLIFE ADMIN | Upravljanje registrovanim korisnicima</h2>
            <asp:GridView ID="gvKorisnici" runat="server" AutoGenerateColumns="False"
                CssClass="grid-table" DataKeyNames="ID"
                OnRowEditing="gvKorisnici_RowEditing"
                OnRowUpdating="gvKorisnici_RowUpdating"
                OnRowDeleting="gvKorisnici_RowDeleting"
                OnRowCancelingEdit="gvKorisnici_RowCancelingEdit">
                <Columns>
                    <asp:TemplateField HeaderText="ID">
                        <ItemTemplate><%# Eval("ID") %></ItemTemplate>
                        <EditItemTemplate>
                            <asp:TextBox runat="server" Text='<%# Eval("ID") %>' ReadOnly="true" CssClass="grid-input" />
                        </EditItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Ime">
                        <ItemTemplate><%# Eval("Ime") %></ItemTemplate>
                        <EditItemTemplate><asp:TextBox runat="server" ID="txtIme" Text='<%# Eval("Ime") %>' CssClass="grid-input" /></EditItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Prezime">
                        <ItemTemplate><%# Eval("Prezime") %></ItemTemplate>
                        <EditItemTemplate><asp:TextBox runat="server" ID="txtPrezime" Text='<%# Eval("Prezime") %>' CssClass="grid-input" /></EditItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Korisničko ime">
                        <ItemTemplate><%# Eval("KorisnickoIme") %></ItemTemplate>
                        <EditItemTemplate><asp:TextBox runat="server" ID="txtKorisnickoIme" Text='<%# Eval("KorisnickoIme") %>' CssClass="grid-input" /></EditItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Lozinka">
                        <ItemTemplate><%# Eval("Lozinka") %></ItemTemplate>
                        <EditItemTemplate><asp:TextBox runat="server" ID="txtLozinka" Text='<%# Eval("Lozinka") %>' CssClass="grid-input" /></EditItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Pol">
                        <ItemTemplate><%# Eval("Pol") %></ItemTemplate>
                        <EditItemTemplate><asp:TextBox runat="server" ID="txtPol" Text='<%# Eval("Pol") %>' CssClass="grid-input" /></EditItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Godine">
                        <ItemTemplate><%# Eval("Godine") %></ItemTemplate>
                        <EditItemTemplate><asp:TextBox runat="server" ID="txtGodine" Text='<%# Eval("Godine") %>' CssClass="grid-input" /></EditItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Visina">
                        <ItemTemplate><%# Eval("Visina") %></ItemTemplate>
                        <EditItemTemplate><asp:TextBox runat="server" ID="txtVisina" Text='<%# Eval("Visina") %>' CssClass="grid-input" /></EditItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Težina">
                        <ItemTemplate><%# Eval("Tezina") %></ItemTemplate>
                        <EditItemTemplate><asp:TextBox runat="server" ID="txtTezina" Text='<%# Eval("Tezina") %>' CssClass="grid-input" /></EditItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Cilj">
                        <ItemTemplate><%# Eval("Cilj") %></ItemTemplate>
                        <EditItemTemplate><asp:TextBox runat="server" ID="txtCilj" Text='<%# Eval("Cilj") %>' CssClass="grid-input" /></EditItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Akcije">
                        <ItemTemplate>
                            <asp:LinkButton runat="server" CommandName="Edit" CssClass="btn-edit">Edit</asp:LinkButton>
                            <asp:LinkButton runat="server" CommandName="Delete" CssClass="btn-delete" OnClientClick="return confirm('Obrisati korisnika?')">Delete</asp:LinkButton>
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:LinkButton runat="server" CommandName="Update" CssClass="btn-edit">Update</asp:LinkButton>
                            <asp:LinkButton runat="server" CommandName="Cancel" CssClass="btn-delete">Cancel</asp:LinkButton>
                        </EditItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
        <br />
        <br />
        <br />
        <br />
        <br />
        <br />
        <br />
        <br />
        <br />
        <br />
        <br />
        <br />
        <br />
        <footer>© 2026 FitLife Studio | Tvoj fitness put počinje ovde</footer>
    </form>
</body>
</html>
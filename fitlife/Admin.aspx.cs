using System;

namespace fitlife
{
    public partial class Admin : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["KorisnickoIme"] == null || Session["KorisnickoIme"].ToString() != "admin")
            {
                Response.Redirect("Default.aspx");
                return;
            }

            if (Session["KorisnickoIme"] != null)
            {
                pnlGost.Visible = false;
                pnlUlogovan.Visible = true;
                lblKorisnik.Text = Session["KorisnickoIme"].ToString();
                pnlAdmin.Visible = true;
            }

            if (!IsPostBack)
                UcitajGrid();

            if (Session["KorisnickoIme"] != null)
            {
                pnlGost.Visible = false;
                pnlUlogovan.Visible = true;
                pnlPozdrav.Visible = true;
                lblKorisnik.Text = Session["KorisnickoIme"].ToString();

                if (Session["KorisnickoIme"].ToString() == "admin")
                    pnlAdmin.Visible = true;
            }
        }

        private void UcitajGrid()
        {
            gvKorisnici.DataSource = DataProvider.UcitajKorisnike();
            gvKorisnici.DataBind();
        }

        protected void gvKorisnici_RowEditing(object sender, System.Web.UI.WebControls.GridViewEditEventArgs e)
        {
            gvKorisnici.EditIndex = e.NewEditIndex;
            UcitajGrid();
        }

        protected void gvKorisnici_RowCancelingEdit(object sender, System.Web.UI.WebControls.GridViewCancelEditEventArgs e)
        {
            gvKorisnici.EditIndex = -1;
            UcitajGrid();
        }

        protected void gvKorisnici_RowUpdating(object sender, System.Web.UI.WebControls.GridViewUpdateEventArgs e)
        {
            int id = (int)gvKorisnici.DataKeys[e.RowIndex].Value;
            var row = gvKorisnici.Rows[e.RowIndex];

            var k = new Korisnik
            {
                ID = id,
                Ime = ((System.Web.UI.WebControls.TextBox)row.FindControl("txtIme")).Text,
                Prezime = ((System.Web.UI.WebControls.TextBox)row.FindControl("txtPrezime")).Text,
                KorisnickoIme = ((System.Web.UI.WebControls.TextBox)row.FindControl("txtKorisnickoIme")).Text,
                Lozinka = ((System.Web.UI.WebControls.TextBox)row.FindControl("txtLozinka")).Text,
                Pol = ((System.Web.UI.WebControls.TextBox)row.FindControl("txtPol")).Text,
                Godine = int.Parse(((System.Web.UI.WebControls.TextBox)row.FindControl("txtGodine")).Text),
                Visina = double.Parse(((System.Web.UI.WebControls.TextBox)row.FindControl("txtVisina")).Text),
                Tezina = double.Parse(((System.Web.UI.WebControls.TextBox)row.FindControl("txtTezina")).Text),
                Cilj = ((System.Web.UI.WebControls.TextBox)row.FindControl("txtCilj")).Text
            };

            DataProvider.UpdateKorisnik(k);
            gvKorisnici.EditIndex = -1;
            UcitajGrid();
        }

        protected void gvKorisnici_RowDeleting(object sender, System.Web.UI.WebControls.GridViewDeleteEventArgs e)
        {
            int id = (int)gvKorisnici.DataKeys[e.RowIndex].Value;
            DataProvider.ObrisiKorisnika(id);
            UcitajGrid();
        }
    }
}
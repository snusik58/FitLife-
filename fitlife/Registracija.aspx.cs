using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace fitlife
{
    public partial class Registracija : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) {

            if (Session["KorisnickoIme"] != null)
            {
                pnlGost.Visible = false;
                pnlUlogovan.Visible = true;
                lblKorisnik.Text = Session["KorisnickoIme"].ToString();

                if (Session["KorisnickoIme"].ToString() == "admin")
                    pnlAdmin.Visible = true;
            }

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

        protected void btnRegistruj_Click(object sender, EventArgs e)
        {
            try
            {
                // Provera da li korisničko ime već postoji
                var svi = DataProvider.UcitajKorisnike();
                foreach (var k in svi)
                {
                    if (k.KorisnickoIme == txtKorisnickoIme.Text.Trim())
                    {
                        lblPoruka.Text = "❌ Korisničko ime već postoji!";
                        lblPoruka.ForeColor = System.Drawing.Color.Red;
                        return;
                    }
                }

                var noviKorisnik = new Korisnik
                {
                    Ime = txtIme.Text.Trim(),
                    Prezime = txtPrezime.Text.Trim(),
                    KorisnickoIme = txtKorisnickoIme.Text.Trim(),
                    Lozinka = txtLozinka.Text.Trim(),
                    Pol = ddlPol.SelectedValue,
                    Godine = int.Parse(txtGodine.Text),
                    Visina = double.Parse(txtVisina.Text),
                    Tezina = double.Parse(txtTezina.Text),
                    Cilj = ddlCilj.SelectedValue
                };

                DataProvider.DodajKorisnika(noviKorisnik);
                lblPoruka.Text = "✅ Uspešno ste se registrovali! Preusmeravamo vas na Login...";
                lblPoruka.ForeColor = System.Drawing.Color.Green;

                // Redirect nakon 2 sekunde
                Response.AddHeader("Refresh", "2;url=Login.aspx");
            }
            catch
            {
                lblPoruka.Text = "❌ Greška! Proverite unos.";
                lblPoruka.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}
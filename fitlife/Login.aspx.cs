using System;

namespace fitlife
{
    public partial class Login : System.Web.UI.Page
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

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            var korisnik = DataProvider.Login(txtKorisnickoIme.Text.Trim(), txtLozinka.Text.Trim());

            if (korisnik != null)
            {
                Session["KorisnikID"] = korisnik.ID;
                Session["KorisnickoIme"] = korisnik.KorisnickoIme;
                Response.Redirect("Default.aspx");
            }
            else
            {
                lblPoruka.Text = "❌ Pogrešno korisničko ime ili lozinka!";
                lblPoruka.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}
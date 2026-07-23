using System;

namespace fitlife
{
    public partial class _Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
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
        protected void btnBMI_Click(object sender, EventArgs e)
        {
            try
            {
                double visina = double.Parse(txtVisina.Text) / 100;
                double tezina = double.Parse(txtTezina.Text);
                double bmi = tezina / (visina * visina);

                lblBMI.Text = bmi.ToString("F1");
                pnlRezultat.Visible = true;

                if (bmi < 18.5)
                {
                    lblKategorija.Text = "Pothranjen";
                    lblKategorija.ForeColor = System.Drawing.Color.Blue;
                }
                else if (bmi < 25)
                {
                    lblKategorija.Text = "Normalna težina ✅";
                    lblKategorija.ForeColor = System.Drawing.Color.Green;
                }
                else if (bmi < 30)
                {
                    lblKategorija.Text = "Prekomerna težina ⚠️";
                    lblKategorija.ForeColor = System.Drawing.Color.Orange;
                }
                else
                {
                    lblKategorija.Text = "Gojaznost ❌";
                    lblKategorija.ForeColor = System.Drawing.Color.Red;
                }
            }
            catch
            {
                pnlRezultat.Visible = false;
            }
        }
    }
}
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace fitlife
{
    public partial class Treninzi : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["KorisnickoIme"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            pnlGost.Visible = false;
            pnlUlogovan.Visible = true;
            pnlPozdrav.Visible = true;
            lblKorisnik.Text = Session["KorisnickoIme"].ToString();

            if (Session["KorisnickoIme"].ToString() == "admin")
                pnlAdmin.Visible = true;

            if (!IsPostBack)
            {
                ddlKategorija.Items.Clear();
                ddlKategorija.Items.Add(new System.Web.UI.WebControls.ListItem("Sve kategorije", ""));
                foreach (var k in DataProvider.UcitajKategorijetreninga())
                    ddlKategorija.Items.Add(new System.Web.UI.WebControls.ListItem(k, k));

                UcitajTreninge("", "");
            }
        }

        protected void btnPretrazi_Click(object sender, EventArgs e)
        {
            UcitajTreninge(txtPretraga.Text.Trim(), ddlKategorija.SelectedValue);
        }

        private void UcitajTreninge(string naziv, string kategorija)
        {
            rptTreninzi.DataSource = DataProvider.UcitajTreninge(naziv, kategorija);
            rptTreninzi.DataBind();
        }
    }
}
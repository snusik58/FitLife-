using System;

namespace fitlife
{
    public partial class Ishrana : System.Web.UI.Page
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
                ddlTip.Items.Clear();
                ddlTip.Items.Add(new System.Web.UI.WebControls.ListItem("Svi tipovi", ""));
                foreach (var t in DataProvider.UcitajTipoveIshrane())
                    ddlTip.Items.Add(new System.Web.UI.WebControls.ListItem(t, t));

                UcitajIshranu("", "");
            }
        }

        protected void btnPretrazi_Click(object sender, EventArgs e)
        {
            UcitajIshranu(txtPretraga.Text.Trim(), ddlTip.SelectedValue);
        }

        private void UcitajIshranu(string naziv, string tip)
        {
            rptIshrana.DataSource = DataProvider.UcitajIshranu(naziv, tip);
            rptIshrana.DataBind();
        }
    }
}
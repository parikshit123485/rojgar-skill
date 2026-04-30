using System;
using System.Web;
using System.Web.UI;

public partial class MasterPage : System.Web.UI.MasterPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            UpdateNav();
        }
    }
    private void UpdateNav()
    {
        // Sabse pehle sab reset (hide) karein
        phGuest.Visible = true;
        phUser.Visible = false;
        phSeekerLinks.Visible = false;
        phEmployerLinks.Visible = false;
        phGuestLinks.Visible = true;

        if (Session["SeekerID"] != null)
        {
            // ✅ SEEKER LOGGED IN
            phGuest.Visible = false;
            phUser.Visible = true;
            phGuestLinks.Visible = false;
            phSeekerLinks.Visible = true;

            // ?. operator ki jagah standard null check
            litUserName.Text = Session["UserName"] != null ? Session["UserName"].ToString() : "User";
        }
        else if (Session["EmployerID"] != null)
        {
            // ✅ EMPLOYER LOGGED IN
            phGuest.Visible = false;
            phUser.Visible = true;
            phGuestLinks.Visible = false;
            phEmployerLinks.Visible = true;

            // ?. operator ki jagah standard null check
            litUserName.Text = Session["CompanyName"] != null ? Session["CompanyName"].ToString() : "Employer";
        }
    }
    protected void btnLogout_Click(object sender, EventArgs e)
    {
        // Session poora khali karo
        Session.Clear();
        Session.Abandon();
        Session.RemoveAll();

        // Redirect to Home Page (Default.aspx)
        Response.Redirect("index.aspx");
    }
}
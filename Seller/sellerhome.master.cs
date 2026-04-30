using System;
using System.Web;
using System.Web.UI;

public partial class sellerhome : System.Web.UI.MasterPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // Security Check: Agar session nahi hai to login par bhejo
        if (Session["EmployerID"] == null)
        {
            Response.Redirect("login.aspx");
        }
        else
        {
            // Login banda ka naam dikhao
            if (Session["CompanyName"] != null)
            {
                lblCompanyName.Text = Session["CompanyName"].ToString();
            }
        }
    }

    protected void lnkLogout_Click(object sender, EventArgs e)
    {
        Session.Abandon(); // Session khatam
        Response.Redirect("login.aspx"); // Login page par wapas
    }
}
using System;
using System.Web;
using System.Web.UI;

public partial class admin_adminmaster : System.Web.UI.MasterPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // 1. Check if session exists
        if (Session["AdminID"] == null)
        {
            // If no session, go back to login
            Response.Redirect("adminlogin.aspx");
        }
        else
        {
            // 2. Display Admin Name in the Label
            if (Session["AdminName"] != null)
            {
                lblAdminName.Text = Session["AdminName"].ToString();
            }
        }
    }

    protected void btnLogout_Click(object sender, EventArgs e)
    {
        // Clear all session data
        Session.Clear();
        Session.Abandon();
        Session.RemoveAll();

        // Redirect to login page
        Response.Redirect("adminlogin.aspx");
    }
}
using System;
using System.Data.SqlClient;
using System.Configuration;

public partial class contact : System.Web.UI.Page
{
    // - Database connection string for Rojgar Skill project
    string connStr = ConfigurationManager.ConnectionStrings["job"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        // 1. Success Message check
        if (Request.QueryString["s"] == "1")
        {
            lblJD_Status.Text = "Signal Transmitted Successfully! Neural Link Active.";
            lblJD_Status.ForeColor = System.Drawing.Color.SpringGreen;

            // Note: Redirect hone par browser fresh GET request bhejta hai,
            // isliye baki saare textboxes (Email, Message) apne aap clear ho chuke hain.
        }
        // 2. Auto-fill logic (Sirf tab chalega jab success redirect NA ho)
        else if (!IsPostBack && Session["UserName"] != null)
        {
            txtJD_Name.Text = Session["UserName"].ToString();
        }
    }

    protected void btnJD_Submit_Click(object sender, EventArgs e)
    {
        try
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                // - Database Transmission logic
                string query = @"INSERT INTO tbl_JD_ContactQueries (JD_Name, JD_Email, JD_Subject, JD_Message) 
                                 VALUES (@name, @email, @sub, @msg)";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@name", txtJD_Name.Text.Trim());
                cmd.Parameters.AddWithValue("@email", txtJD_Email.Text.Trim());
                cmd.Parameters.AddWithValue("@sub", ddlJD_Subject.SelectedValue);
                cmd.Parameters.AddWithValue("@msg", txtJD_Message.Text.Trim());

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();

                // --- THE FIX ---
                // Page ko redirect karne se browser ki history clean ho jati hai 
                // aur saare fields reset ho jate hain.
                Response.Redirect("contact.aspx?s=1");
            }
        }
        catch (Exception ex)
        {
            lblJD_Status.Text = "Transmission Failed: " + ex.Message;
            lblJD_Status.ForeColor = System.Drawing.Color.OrangeRed;
        }
    }
}
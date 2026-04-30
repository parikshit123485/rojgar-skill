using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

public partial class login : System.Web.UI.Page
{
    // - jobdhundo connection string
    string connStr = ConfigurationManager.ConnectionStrings["job"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Pehle se logged in hai toh redirect karein
            if (Session["SeekerID"] != null) Response.Redirect("profile.aspx");
          
        }
    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        string email = txtEmail.Text.Trim();
        string pass = txtPassword.Text.Trim();

        using (SqlConnection con = new SqlConnection(connStr))
        {
            try
            {
                con.Open();

                // --- STEP 1: Check Job Seeker ---
                string query1 = "SELECT SeekerID, FullName FROM JobSeeker_Master WHERE Email=@Email AND Password=@Pass";
                using (SqlCommand cmd1 = new SqlCommand(query1, con))
                {
                    cmd1.Parameters.AddWithValue("@Email", email);
                    cmd1.Parameters.AddWithValue("@Pass", pass);
                    SqlDataReader rdr1 = cmd1.ExecuteReader();

                    if (rdr1.Read())
                    {
                        Session.Clear(); // Purana session saaf
                        Session["SeekerID"] = rdr1["SeekerID"].ToString();
                        Session["UserName"] = rdr1["FullName"].ToString();
                        rdr1.Close();
                        Response.Redirect("profile.aspx", false);
                        return;
                    }
                    rdr1.Close();
                }

                // --- STEP 2: Check Employer (Seller) ---
                string query2 = "SELECT EmployerID, CompanyName FROM Employer_Master WHERE Email=@Email AND Password=@Pass";
                using (SqlCommand cmd2 = new SqlCommand(query2, con))
                {
                    cmd2.Parameters.AddWithValue("@Email", email);
                    cmd2.Parameters.AddWithValue("@Pass", pass);
                    SqlDataReader rdr2 = cmd2.ExecuteReader();

                    if (rdr2.Read())
                    {
                        Session.Clear();
                        Session["EmployerID"] = rdr2["EmployerID"].ToString();
                        Session["CompanyName"] = rdr2["CompanyName"].ToString();
                        rdr2.Close();
                        Response.Redirect("Seller/Dashboard.aspx", false);
                        return;
                    }
                    rdr2.Close();
                }

                // --- STEP 3: Fail Case ---
                lblMsg.Text = "Invalid Email or Password.";
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error: " + ex.Message;
            }
        }
    }
}
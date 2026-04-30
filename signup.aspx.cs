using System;
using System.Data.SqlClient;
using System.Configuration;

public partial class signup : System.Web.UI.Page
{
    string connStr = ConfigurationManager.ConnectionStrings["job"].ConnectionString;

    protected void btnSignup_Click(object sender, EventArgs e)
    {
        string role = Request.Form["role"];
        string name = txtName.Text.Trim();
        string email = txtEmail.Text.Trim();
        string pass = txtPass.Text.Trim();

        // 1. Basic Validation
        if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(email) || string.IsNullOrEmpty(pass))
        {
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Please fill all fields.');", true);
            return;
        }

        // 2. Check Duplicate Email (Function Call)
        if (CheckEmailExists(email))
        {
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Email already registered! Please Login.');", true);
            return; // Yahi ruk jao, aage mat badho
        }

        // 3. Proceed to Registration
        using (SqlConnection con = new SqlConnection(connStr))
        {
            con.Open();

            if (role == "Candidate")
            {
                // Job Seeker Insert
                string query = "INSERT INTO JobSeeker_Master (FullName, Email, Password, CreatedDate) VALUES (@Name, @Email, @Pass, GETDATE())";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@Name", name);
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@Pass", pass);
                    cmd.ExecuteNonQuery();
                }

                Session["UserEmail"] = email;
                Response.Redirect("SetupProfile.aspx");
            }
            else
            {
                // Employer Insert
                string query = "INSERT INTO Employer_Master (CompanyName, Email, Password, CreatedDate) VALUES (@Name, @Email, @Pass, GETDATE())";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@Name", name);
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@Pass", pass);
                    cmd.ExecuteNonQuery();
                }

                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Account created! Please login.'); window.location='login.aspx';", true);
            }
        }
    }

    // --- Helper Function to Check Duplicates ---
    private bool CheckEmailExists(string email)
    {
        bool exists = false;
        using (SqlConnection con = new SqlConnection(connStr))
        {
            con.Open();

            // Check in Job Seeker Table
            string q1 = "SELECT COUNT(*) FROM JobSeeker_Master WHERE Email = @Email";
            using (SqlCommand cmd = new SqlCommand(q1, con))
            {
                cmd.Parameters.AddWithValue("@Email", email);
                int count = (int)cmd.ExecuteScalar();
                if (count > 0) return true; // Mil gaya, return true
            }

            // Check in Employer Table
            string q2 = "SELECT COUNT(*) FROM Employer_Master WHERE Email = @Email";
            using (SqlCommand cmd = new SqlCommand(q2, con))
            {
                cmd.Parameters.AddWithValue("@Email", email);
                int count = (int)cmd.ExecuteScalar();
                if (count > 0) return true; // Mil gaya
            }
        }
        return false; // Kahin nahi mila
    }
}
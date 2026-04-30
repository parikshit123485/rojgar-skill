using System;
using System.Data.SqlClient;
using System.Configuration;

public partial class sellersignup : System.Web.UI.Page
{
    string connStr = ConfigurationManager.ConnectionStrings["job"].ConnectionString;

    protected void btnSignup_Click(object sender, EventArgs e)
    {
        try
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "INSERT INTO Employer_Master (CompanyName, Email, Phone, Password) VALUES (@Comp, @Email, @Phone, @Pass)";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@Comp", txtCompany.Text);
                    cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                    cmd.Parameters.AddWithValue("@Phone", txtPhone.Text);
                    cmd.Parameters.AddWithValue("@Pass", txtPass.Text); // Real project me hash karna password
                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }
            Response.Redirect("login.aspx");
        }
        catch (Exception ex)
        {
            lblMsg.Text = "Error: " + ex.Message;
        }
    }
}
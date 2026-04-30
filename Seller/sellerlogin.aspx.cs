using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class sellerlogin : System.Web.UI.Page
{
    // - Database connection string for jobdhundo
    string connStr = ConfigurationManager.ConnectionStrings["job"].ConnectionString;

    protected void btnJD_Register_Click(object sender, EventArgs e)
    {
        try
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();

                // 1. Check if Email already exists
                string checkQuery = "SELECT COUNT(*) FROM Employer_Master WHERE Email = @Email";
                SqlCommand checkCmd = new SqlCommand(checkQuery, con);
                checkCmd.Parameters.AddWithValue("@Email", txtJD_Email.Text.Trim());

                int count = (int)checkCmd.ExecuteScalar();

                if (count > 0)
                {
                    lblJD_Msg.Text = "This email is already registered!";
                    lblJD_Msg.ForeColor = System.Drawing.Color.Red;
                }
                else
                {
                    // 2. Simple Insert into Employer_Master
                    string insertQuery = @"INSERT INTO Employer_Master (CompanyName, Email, Password, Phone) 
                                         VALUES (@Name, @Email, @Pass, @Phone)";

                    SqlCommand cmd = new SqlCommand(insertQuery, con);
                    cmd.Parameters.AddWithValue("@Name", txtJD_CompName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Email", txtJD_Email.Text.Trim());
                    cmd.Parameters.AddWithValue("@Pass", txtJD_Pass.Text.Trim());
                    cmd.Parameters.AddWithValue("@Phone", txtJD_Phone.Text.Trim());

                    cmd.ExecuteNonQuery();

                    // Success - Redirect to Login
                    Response.Write("<script>alert('Registration Successful! Please login.'); window.location='sellerlogin.aspx';</script>");
                }
            }
        }
        catch (Exception ex)
        {
            lblJD_Msg.Text = "Error: " + ex.Message;
            lblJD_Msg.ForeColor = System.Drawing.Color.Red;
        }
    }
}
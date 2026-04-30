using System;
using System.Data.SqlClient;
using System.Configuration;

public partial class admin_adminsignup : System.Web.UI.Page
{
    string connStr = ConfigurationManager.ConnectionStrings["job"].ConnectionString;

    protected void btnRegister_Click(object sender, EventArgs e)
    {
        try
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "INSERT INTO Admin_Master (FullName, Email, Password) VALUES (@Name, @Email, @Pass)";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@Name", txtName.Text);
                    cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                    cmd.Parameters.AddWithValue("@Pass", txtPass.Text);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }
            lblMsg.Text = "Admin Created! Redirecting...";
            lblMsg.ForeColor = System.Drawing.Color.LightGreen;
            Response.AddHeader("REFRESH", "2;URL=adminlogin.aspx");
        }
        catch (Exception ex)
        {
            lblMsg.Text = "Error: " + ex.Message;
            lblMsg.ForeColor = System.Drawing.Color.Red;
        }
    }
}
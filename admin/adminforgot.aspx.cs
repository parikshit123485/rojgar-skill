using System;
using System.Data.SqlClient;
using System.Configuration;

public partial class admin_adminforgot : System.Web.UI.Page
{
    string connStr = ConfigurationManager.ConnectionStrings["job"].ConnectionString;

    protected void btnReset_Click(object sender, EventArgs e)
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "UPDATE Admin_Master SET Password=@Pass WHERE Email=@Email";
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@Pass", txtNewPass.Text);
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                con.Open();
                int rows = cmd.ExecuteNonQuery();
                if (rows > 0)
                {
                    lblMsg.Text = "Password Updated!";
                    lblMsg.ForeColor = System.Drawing.Color.LightGreen;
                }
                else
                {
                    lblMsg.Text = "Email not found.";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                }
            }
        }
    }
}
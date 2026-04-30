using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class admin_adminlogin : System.Web.UI.Page
{
    string strcon = ConfigurationManager.ConnectionStrings["job"].ConnectionString;

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        using (SqlConnection con = new SqlConnection(strcon))
        {
            // Query to check if admin exists
            string query = "SELECT AdminID, FullName FROM Admin_Master WHERE Email=@email AND Password=@pass";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@email", txtEmail.Text.Trim());
            cmd.Parameters.AddWithValue("@pass", txtPass.Text.Trim());

            SqlDataAdapter sda = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            sda.Fill(dt);

            if (dt.Rows.Count > 0)
            {
                // Login Success: Session set karo
                Session["AdminID"] = dt.Rows[0]["AdminID"].ToString();
                Session["AdminName"] = dt.Rows[0]["FullName"].ToString();

                // Dashboard par bhej do
                Response.Redirect("admindashboard.aspx");
            }
            else
            {
                // Login Fail: Error dikhao (lblMsg aapke login page par hona chahiye)
                lblMsg.Text = "Invalid Email or Password!";
                lblMsg.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}
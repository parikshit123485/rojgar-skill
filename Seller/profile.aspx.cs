using System;
using System.Data.SqlClient;
using System.Configuration;

public partial class Seller_profile : System.Web.UI.Page
{
    string connStr = ConfigurationManager.ConnectionStrings["job"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        // 1. Security Check

        // 2. Load Data only on first visit
        if (!IsPostBack)
        {
            LoadProfileData();
        }
    }

    private void LoadProfileData()
    {
        int empId = Convert.ToInt32(Session["EmployerID"]);

        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "SELECT * FROM Employer_Master WHERE EmployerID = @ID";
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@ID", empId);
                con.Open();
                SqlDataReader rdr = cmd.ExecuteReader();

                if (rdr.Read())
                {
                    // Header Name
                    lblDisplayCompany.Text = rdr["CompanyName"].ToString();

                    // Form Fields
                    txtCompany.Text = rdr["CompanyName"].ToString();
                    txtEmail.Text = rdr["Email"].ToString();
                    txtPhone.Text = rdr["Phone"].ToString();
                    txtAddress.Text = rdr["Address"].ToString();
                    txtWebsite.Text = rdr["Website"].ToString();
                }
                con.Close();
            }
        }
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        int empId = Convert.ToInt32(Session["EmployerID"]);

        try
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"UPDATE Employer_Master 
                                 SET CompanyName = @Comp, Phone = @Phone, Website = @Web, Address = @Addr 
                                 WHERE EmployerID = @ID";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@Comp", txtCompany.Text.Trim());
                    cmd.Parameters.AddWithValue("@Phone", txtPhone.Text.Trim());
                    cmd.Parameters.AddWithValue("@Web", txtWebsite.Text.Trim());
                    cmd.Parameters.AddWithValue("@Addr", txtAddress.Text.Trim());
                    cmd.Parameters.AddWithValue("@ID", empId);

                    con.Open();
                    cmd.ExecuteNonQuery();
                    con.Close();
                }
            }

            // Update Session Name immediately so Header updates
            Session["CompanyName"] = txtCompany.Text.Trim();

            // Update Header Label locally
            lblDisplayCompany.Text = txtCompany.Text.Trim();

            // Show Success Message
            lblMsg.Visible = true;
            lblMsg.Text = "Profile updated successfully!";
            lblMsg.ForeColor = System.Drawing.Color.LightGreen;
            lblMsg.BackColor = System.Drawing.Color.FromArgb(50, 0, 255, 0); // Transparent Green
        }
        catch (Exception ex)
        {
            lblMsg.Visible = true;
            lblMsg.Text = "Error: " + ex.Message;
            lblMsg.ForeColor = System.Drawing.Color.Red;
        }
    }
}
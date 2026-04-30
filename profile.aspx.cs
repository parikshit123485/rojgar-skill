using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class profile : System.Web.UI.Page
{
    string connStr = ConfigurationManager.ConnectionStrings["job"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        // 1. Session Check
        if (Session["SeekerID"] == null)
        {
            Response.Redirect("login.aspx");
            return;
        }

        if (!IsPostBack)
        {
            LoadProfileData(Session["SeekerID"].ToString());
        }
    }

    private void LoadProfileData(string seekerId)
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            // Querying all dynamic columns from your new JobSeeker_Master table
            string query = "SELECT FullName, Email, Phone, City, JobCategory, ResumePath, ProfileScore, AboutMe, ExperienceDetails, EducationDetails, ProfileImg FROM JobSeeker_Master WHERE SeekerID = @ID";

            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@ID", seekerId);

            try
            {
                con.Open();
                SqlDataReader rdr = cmd.ExecuteReader();

                if (rdr.Read())
                {
                    // Basic Header Info
                    litFullName.Text = rdr["FullName"].ToString();
                    litEmail.Text = rdr["Email"].ToString();
                    litPhone.Text = rdr["Phone"] != DBNull.Value ? rdr["Phone"].ToString() : "Not Provided";
                    litCity.Text = rdr["City"] != DBNull.Value ? rdr["City"].ToString() : "Unknown";
                    litJobCategory.Text = rdr["JobCategory"] != DBNull.Value ? rdr["JobCategory"].ToString() : "Job Seeker";
                    litScore.Text = rdr["ProfileScore"].ToString();

                    // About Me Section
                    if (rdr["AboutMe"] != DBNull.Value && !string.IsNullOrEmpty(rdr["AboutMe"].ToString()))
                        litAbout.Text = rdr["AboutMe"].ToString();

                    // Education Section
                    if (rdr["EducationDetails"] != DBNull.Value && !string.IsNullOrEmpty(rdr["EducationDetails"].ToString()))
                        litEducation.Text = rdr["EducationDetails"].ToString();

                    // Experience Section
                    if (rdr["ExperienceDetails"] != DBNull.Value && !string.IsNullOrEmpty(rdr["ExperienceDetails"].ToString()))
                        litExperience.Text = rdr["ExperienceDetails"].ToString();

                    // --- 🖼️ Profile Image Logic ---
                    string dbImg = rdr["ProfileImg"].ToString();
                    if (!string.IsNullOrEmpty(dbImg))
                    {
                        imgProfile.ImageUrl = "~/" + dbImg;
                    }

                    // --- 📄 Resume Handling ---
                    if (rdr["ResumePath"] != DBNull.Value && !string.IsNullOrEmpty(rdr["ResumePath"].ToString()))
                    {
                        litResumeName.Text = "Professional_Resume.pdf";
                        lnkDownloadResume.NavigateUrl = "~/uploads/" + rdr["ResumePath"].ToString();
                        lnkDownloadResume.Visible = true;
                    }
                }
                con.Close();
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Error fetching profile: " + ex.Message.Replace("'", "") + "');</script>");
            }
        }
    }
}
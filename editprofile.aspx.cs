using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.IO;

public partial class editprofile : System.Web.UI.Page
{
    string connStr = ConfigurationManager.ConnectionStrings["job"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["SeekerID"] == null) Response.Redirect("Login.aspx");

        if (!IsPostBack)
        {
            BindUserData();
        }
    }

    void BindUserData()
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            SqlCommand cmd = new SqlCommand("SELECT * FROM JobSeeker_Master WHERE SeekerID=@ID", con);
            cmd.Parameters.AddWithValue("@ID", Session["SeekerID"]);
            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                txtFullName.Text = dr["FullName"].ToString();
                txtPhone.Text = dr["Phone"].ToString();
                txtCity.Text = dr["City"].ToString();
                txtCategory.Text = dr["JobCategory"].ToString();
                txtAbout.Text = dr["AboutMe"].ToString();
                txtEducation.Text = dr["EducationDetails"].ToString();
                txtExperience.Text = dr["ExperienceDetails"].ToString();
            }
        }
    }

    protected void btnUpdate_Click(object sender, EventArgs e)
    {
        try
        {
            int seekerId = Convert.ToInt32(Session["SeekerID"]);

            string profilePath = null;
            string resumePath = null;

            // -------------------------------
            // Ensure Folders Exist
            // -------------------------------
            string profileFolder = Server.MapPath("~/uploads/profiles/");
            string resumeFolder = Server.MapPath("~/uploads/resumes/");

            if (!Directory.Exists(profileFolder))
                Directory.CreateDirectory(profileFolder);

            if (!Directory.Exists(resumeFolder))
                Directory.CreateDirectory(resumeFolder);

            // -------------------------------
            // Upload Profile Image
            // -------------------------------
            if (fuProfile.HasFile)
            {
                string ext = Path.GetExtension(fuProfile.FileName).ToLower();

                if (ext == ".jpg" || ext == ".jpeg" || ext == ".png")
                {
                    string fileName = "profile_" + seekerId + ext;
                    string fullPath = Path.Combine(profileFolder, fileName);

                    fuProfile.SaveAs(fullPath);

                    profilePath = "uploads/profiles/" + fileName;
                }
                else
                {
                    lblMsg.Text = "Only JPG, JPEG, PNG allowed for profile image!";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                    return;
                }
            }

            // -------------------------------
            // Upload Resume PDF
            // -------------------------------
            if (fuResume.HasFile)
            {
                string ext = Path.GetExtension(fuResume.FileName).ToLower();

                if (ext == ".pdf")
                {
                    string fileName = "resume_" + seekerId + ext;
                    string fullPath = Path.Combine(resumeFolder, fileName);

                    fuResume.SaveAs(fullPath);

                    resumePath = "uploads/resumes/" + fileName;
                }
                else
                {
                    lblMsg.Text = "Only PDF allowed for resume!";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                    return;
                }
            }

            // -------------------------------
            // Profile Score
            // -------------------------------
            int score = 20;
            if (!string.IsNullOrEmpty(txtAbout.Text.Trim())) score += 20;
            if (!string.IsNullOrEmpty(txtEducation.Text.Trim())) score += 20;
            if (!string.IsNullOrEmpty(txtExperience.Text.Trim())) score += 20;
            if (!string.IsNullOrEmpty(resumePath)) score += 20;

            // -------------------------------
            // SQL Update
            // -------------------------------
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"UPDATE JobSeeker_Master SET 
                FullName=@Name,
                Phone=@Phone,
                City=@City,
                JobCategory=@Cat,
                AboutMe=@About,
                EducationDetails=@Edu,
                ExperienceDetails=@Exp,
                ProfileScore=@Score,
                IsProfileComplete=1";

                if (!string.IsNullOrEmpty(profilePath))
                    query += ", ProfileImg=@Img";

                if (!string.IsNullOrEmpty(resumePath))
                    query += ", ResumePath=@Resume";

                query += " WHERE SeekerID=@ID";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@Name", txtFullName.Text.Trim());
                cmd.Parameters.AddWithValue("@Phone", txtPhone.Text.Trim());
                cmd.Parameters.AddWithValue("@City", txtCity.Text.Trim());
                cmd.Parameters.AddWithValue("@Cat", txtCategory.Text.Trim());
                cmd.Parameters.AddWithValue("@About", txtAbout.Text.Trim());
                cmd.Parameters.AddWithValue("@Edu", txtEducation.Text.Trim());
                cmd.Parameters.AddWithValue("@Exp", txtExperience.Text.Trim());
                cmd.Parameters.AddWithValue("@Score", score);
                cmd.Parameters.AddWithValue("@ID", seekerId);

                if (!string.IsNullOrEmpty(profilePath))
                    cmd.Parameters.AddWithValue("@Img", profilePath);

                if (!string.IsNullOrEmpty(resumePath))
                    cmd.Parameters.AddWithValue("@Resume", resumePath);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            Response.Redirect("profile.aspx");
        }
        catch (Exception ex)
        {
            lblMsg.Text = "Error: " + ex.Message;
            lblMsg.ForeColor = System.Drawing.Color.Red;
        }
    }

}
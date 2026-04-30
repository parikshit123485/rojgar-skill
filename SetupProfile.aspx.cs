using System;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

public partial class SetupProfile : System.Web.UI.Page
{
    string connStr = ConfigurationManager.ConnectionStrings["job"].ConnectionString;

    // Track Score in ViewState because page refreshes on button click
    public int Score
    {
        get { return ViewState["Score"] != null ? (int)ViewState["Score"] : 10; } // Start with 10% just for signup
        set { ViewState["Score"] = value; }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            UpdateProgress(10); // Initial 10%
        }
    }

    // Step 1: Basic Info
    protected void btnStep1_Click(object sender, EventArgs e)
    {
        if (!string.IsNullOrEmpty(txtPhone.Text) && !string.IsNullOrEmpty(txtCity.Text))
        {
            Score += 30; // Phone+City = +30%
        }
        UpdateProgress(Score);
        mvSetup.ActiveViewIndex = 1; // Go to Step 2
    }

    // Step 2: Interests
    protected void btnStep2_Click(object sender, EventArgs e)
    {
        // Check if any checkbox is checked (Manual check for demo)
        if (chkDev.Checked || chkDesign.Checked || chkMarketing.Checked || chkSales.Checked || chkData.Checked || chkContent.Checked)
        {
            Score += 30; // Interests = +30%
        }
        UpdateProgress(Score);
        mvSetup.ActiveViewIndex = 2; // Go to Step 3
    }

    protected void btnSkip2_Click(object sender, EventArgs e)
    {
        mvSetup.ActiveViewIndex = 2; // Just skip, don't add score
    }

    // Step 3: Resume & Final Save
    protected void btnFinish_Click(object sender, EventArgs e)
    {
        string resumeName = "";
        if (fuResume.HasFile)
        {
            Score += 30; // Resume = +30% (Total reaches 100%)
            resumeName = "CV_" + DateTime.Now.Ticks + "_" + fuResume.FileName;
            // fuResume.SaveAs(Server.MapPath("~/Resumes/") + resumeName); // Folder create karna padega
        }

        SaveDataToDB(resumeName);
    }

    protected void btnSkip3_Click(object sender, EventArgs e)
    {
        SaveDataToDB(""); // Empty resume
    }

    private void UpdateProgress(int percent)
    {
        lblPercent.Text = percent.ToString();
        pnlProgress.Style["width"] = percent + "%";
    }

    private void SaveDataToDB(string resumeFile)
    {
        string email = Session["UserEmail"] != null ? Session["UserEmail"].ToString() : "";
        string interests = "";

        // Collect Interests
        if (chkDev.Checked) interests += "Development,";
        if (chkDesign.Checked) interests += "Design,";
        if (chkMarketing.Checked) interests += "Marketing,";

        using (SqlConnection con = new SqlConnection(connStr))
        {
            // Note: Use UPDATE because row was created at Signup
            string query = @"UPDATE JobSeeker_Master 
                             SET Phone=@Phone, City=@City, JobCategory=@Cat, ResumePath=@Res, ProfileScore=@Score, IsProfileComplete=1 
                             WHERE Email=@Email";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@Phone", txtPhone.Text);
                cmd.Parameters.AddWithValue("@City", txtCity.Text);
                cmd.Parameters.AddWithValue("@Cat", interests);
                cmd.Parameters.AddWithValue("@Res", resumeFile);
                cmd.Parameters.AddWithValue("@Score", Score);
                cmd.Parameters.AddWithValue("@Email", email);

                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        // Final Redirect to Dashboard
        Response.Redirect("index.aspx");
    }
}
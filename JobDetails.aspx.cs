using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class jobdetails : System.Web.UI.Page
{
    string connStr = ConfigurationManager.ConnectionStrings["job"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Request.QueryString["id"] != null)
            {
                int jobId;
                if (int.TryParse(Request.QueryString["id"], out jobId))
                {
                    FetchJobDetails(jobId);
                }
            }
            else
            {
                Response.Redirect("SearchJobs.aspx");
            }
        }
    }

    private void FetchJobDetails(int id)
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            // Note: Table name must match your DB
            string query = "SELECT * FROM JobPostings_Master WHERE JobID = @id AND Status = 'Active'";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@id", id);
            SqlDataAdapter sda = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            sda.Fill(dt);

            if (dt.Rows.Count > 0)
            {
                DataRow row = dt.Rows[0];
                lblJobTitle.Text = row["JobTitle"].ToString();
                lblBreadcrumbCurrent.Text = row["JobTitle"].ToString();
                lblCompanyName.Text = row["CompanyName"].ToString();
                lblLocation.Text = row["Location"].ToString();
                lblJobType.Text = row["JobType"].ToString();

                // Content with line breaks
                litDescription.Text = row["Description"].ToString().Replace("\n", "<br/>");
                litResponsibilities.Text = row["Responsibilities"].ToString().Replace("\n", "<br/>");
                litCompanyAbout.Text = row["CompanyAbout"].ToString().Replace("\n", "<br/>");

                lblPostedDate.Text = Convert.ToDateTime(row["PostedDate"]).ToString("dd MMM yyyy");
                lblCategory.Text = row["Category"].ToString();
                lblExperience.Text = row["Experience"].ToString();
                lblSalary.Text = "₹" + row["MinSalary"].ToString() + " - " + row["MaxSalary"].ToString() + " LPA";
                lblContactEmail.Text = row["ContactEmail"].ToString();

                // Skills Tags
                string skillsStr = row["Skills"].ToString();
                if (!string.IsNullOrEmpty(skillsStr))
                {
                    string[] skills = skillsStr.Split(',');
                    string tagsHtml = "";
                    foreach (string s in skills) { tagsHtml += "<span class='tag'>" + s.Trim() + "</span>"; }
                    litSkills.Text = tagsHtml;
                }
            }
            else
            {
                Response.Write("<script>alert('Job not found or is pending approval.'); window.location='SearchJobs.aspx';</script>");
            }
        }
    }

    // BUTTON CLICK EVENT
    protected void btnApplyTop_Click(object sender, EventArgs e)
    {
        if (Request.QueryString["id"] != null)
        {
            string jobId = Request.QueryString["id"];
            Response.Redirect("applyjob.aspx?id=" + jobId);
        }
    }
}
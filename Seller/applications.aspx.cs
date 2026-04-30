using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

public partial class Seller_applications : System.Web.UI.Page
{
    string connStr = ConfigurationManager.ConnectionStrings["job"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["EmployerID"] == null)
        {
            Response.Redirect("login.aspx");
        }

        if (!IsPostBack)
        {
            LoadJobDropdown();
            BindGrid();
            UpdateStats();
        }
    }

    // 1. Dropdown mein Employer ki Active Jobs bharna
    private void LoadJobDropdown()
    {
        int empId = Convert.ToInt32(Session["EmployerID"]);
        using (SqlConnection con = new SqlConnection(connStr))
        {
            // Sirf wahi jobs layein jo is employer ne post ki hain
            string query = "SELECT JobID, JobTitle FROM JobPostings_Master WHERE EmployerID = @EmpID";
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@EmpID", empId);
                con.Open();
                ddlJobs.DataSource = cmd.ExecuteReader();
                ddlJobs.DataTextField = "JobTitle";
                ddlJobs.DataValueField = "JobID";
                ddlJobs.DataBind();
            }
        }
        // Add "All Jobs" option at the top
        ddlJobs.Items.Insert(0, new ListItem("All Jobs", "0"));
    }

    // 2. GridView Load karna (With Filter Logic)
    private void BindGrid()
    {
        int empId = Convert.ToInt32(Session["EmployerID"]);
        int selectedJobId = Convert.ToInt32(ddlJobs.SelectedValue);

        using (SqlConnection con = new SqlConnection(connStr))
        {
            // QUERY EXPLANATION:
            // Hum Applications table (A) ko Jobs table (J) se JOIN kar rahe hain.
            // Condition: Sirf wahi applications dikhao jinki Job is Employer ne post ki hai.

            string query = @"SELECT A.ApplicationID, A.CandidateName, A.Email, A.Phone, A.Status, A.AppliedDate, A.ResumePath, J.JobTitle 
                             FROM JobApplications_Master A 
                             INNER JOIN JobPostings_Master J ON A.JobID = J.JobID 
                             WHERE J.EmployerID = @EmpID";

            // Agar dropdown mein koi specific job select ki hai, to query mein filter add karo
            if (selectedJobId > 0)
            {
                query += " AND A.JobID = @JobID";
            }

            query += " ORDER BY A.AppliedDate DESC";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@EmpID", empId);
                if (selectedJobId > 0)
                {
                    cmd.Parameters.AddWithValue("@JobID", selectedJobId);
                }

                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    sda.Fill(dt);
                    gvApp.DataSource = dt;
                    gvApp.DataBind();
                }
            }
        }
    }

    // 3. Stats Update karna (Top cards)
    private void UpdateStats()
    {
        int empId = Convert.ToInt32(Session["EmployerID"]);
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = @"SELECT 
                            SUM(CASE WHEN A.Status = 'Pending' THEN 1 ELSE 0 END) as Pending,
                            SUM(CASE WHEN A.Status = 'Shortlisted' THEN 1 ELSE 0 END) as Shortlisted,
                            SUM(CASE WHEN A.Status = 'Rejected' THEN 1 ELSE 0 END) as Rejected
                            FROM JobApplications_Master A 
                            INNER JOIN JobPostings_Master J ON A.JobID = J.JobID 
                            WHERE J.EmployerID = @EmpID";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@EmpID", empId);
                con.Open();
                SqlDataReader rdr = cmd.ExecuteReader();
                if (rdr.Read() && !rdr.IsDBNull(0))
                {
                    lblPending.Text = rdr["Pending"].ToString();
                    lblShortlisted.Text = rdr["Shortlisted"].ToString();
                    lblRejected.Text = rdr["Rejected"].ToString();
                }
                con.Close();
            }
        }
    }

    // 4. Dropdown Change Event
    protected void ddlJobs_SelectedIndexChanged(object sender, EventArgs e)
    {
        BindGrid(); // Re-load grid based on new selection
    }

    // 5. Button Click Events (Shortlist / Reject / Download)
    protected void gvApp_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        string currentStatus = "";

        if (e.CommandName == "Shortlist")
        {
            currentStatus = "Shortlisted";
            UpdateStatus(Convert.ToInt32(e.CommandArgument), currentStatus);
        }
        else if (e.CommandName == "Reject")
        {
            currentStatus = "Rejected";
            UpdateStatus(Convert.ToInt32(e.CommandArgument), currentStatus);
        }
        else if (e.CommandName == "DownloadResume")
        {
            // Resume logic: Asli file path database mein 'ResumePath' column mein hoga.
            // Abhi ke liye bas alert dikha rahe hain.
            string filePath = e.CommandArgument.ToString();
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Resume downloading logic here for: " + filePath + "');", true);
        }
    }

    private void UpdateStatus(int appId, string status)
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "UPDATE JobApplications_Master SET Status = @Status WHERE ApplicationID = @ID";
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@Status", status);
                cmd.Parameters.AddWithValue("@ID", appId);
                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }
        }

        lblMsg.Text = "Status Updated to " + status;
        BindGrid();   // Refresh List
        UpdateStats(); // Refresh Count Cards
    }
}
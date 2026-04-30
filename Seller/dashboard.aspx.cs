using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;
using System.Collections.Generic;

public partial class Seller_dashboard : System.Web.UI.Page
{
    string connStr = ConfigurationManager.ConnectionStrings["job"].ConnectionString;

    // Public variables jo frontend par Javascript access karega
    public string ChartLabels = "";
    public string ChartData = "";

    protected void Page_Load(object sender, EventArgs e)
    {
        // 🛑 SECURITY GATE: Agar Seeker login hai toh Seller area allowed nahi hai
        if (Session["SeekerID"] != null)
        {
            Response.Redirect("../profile.aspx");
            return;
        }

        // Agar Employer login nahi hai toh login pe bhej do
        if (Session["EmployerID"] == null)
        {
            Response.Redirect("../login.aspx");
            return;
        }

        if (!IsPostBack)
        {
            LoadStats();
        }
    }

    // --- 📊 1. Load Number Counters ---
    private void LoadStats()
    {
        int empId = Convert.ToInt32(Session["EmployerID"]);
        using (SqlConnection con = new SqlConnection(connStr))
        {
            con.Open();
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.Parameters.AddWithValue("@ID", empId);

            // Total Jobs
            cmd.CommandText = "SELECT COUNT(*) FROM JobPostings_Master WHERE EmployerID = @ID";
            lblTotalJobs.Text = cmd.ExecuteScalar().ToString();

            // Active Jobs
            cmd.CommandText = "SELECT COUNT(*) FROM JobPostings_Master WHERE EmployerID = @ID AND Status='Active'";
            lblActiveJobs.Text = cmd.ExecuteScalar().ToString();

            // Total Applications
            cmd.CommandText = @"SELECT COUNT(*) FROM JobApplications_Master A 
                                JOIN JobPostings_Master J ON A.JobID = J.JobID 
                                WHERE J.EmployerID = @ID";
            lblApplications.Text = cmd.ExecuteScalar().ToString();

            // Pending Applications
            cmd.CommandText = @"SELECT COUNT(*) FROM JobApplications_Master A 
                                JOIN JobPostings_Master J ON A.JobID = J.JobID 
                                WHERE J.EmployerID = @ID AND A.Status='Pending'";
            lblPending.Text = cmd.ExecuteScalar().ToString();
        }
    }

    // --- 👥 2. Load Recent 5 Applicants ---
    private void LoadRecentApplicants()
    {
        int empId = Convert.ToInt32(Session["EmployerID"]);
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = @"SELECT TOP 5 A.CandidateName, A.AppliedDate, J.JobTitle 
                             FROM JobApplications_Master A 
                             INNER JOIN JobPostings_Master J ON A.JobID = J.JobID 
                             WHERE J.EmployerID = @ID 
                             ORDER BY A.AppliedDate DESC";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@ID", empId);
                SqlDataAdapter sda = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                sda.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    rptRecent.DataSource = dt;
                    rptRecent.DataBind();
                }
                else
                {
                    lblNoActivity.Visible = true;
                }
            }
        }
    }

    // --- 📈 3. Prepare Data for Chart.js ---
    private void LoadChartData()
    {
        int empId = Convert.ToInt32(Session["EmployerID"]);
        List<string> labels = new List<string>();
        List<string> data = new List<string>();

        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = @"SELECT J.JobTitle, COUNT(A.ApplicationID) as AppCount 
                             FROM JobPostings_Master J 
                             LEFT JOIN JobApplications_Master A ON J.JobID = A.JobID 
                             WHERE J.EmployerID = @ID 
                             GROUP BY J.JobTitle";

            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@ID", empId);
            con.Open();
            SqlDataReader rdr = cmd.ExecuteReader();

            while (rdr.Read())
            {
                labels.Add("'" + rdr["JobTitle"].ToString() + "'");
                data.Add(rdr["AppCount"].ToString());
            }
        }

        ChartLabels = labels.Count > 0 ? String.Join(",", labels) : "'No Jobs'";
        ChartData = data.Count > 0 ? String.Join(",", data) : "0";
    }
}
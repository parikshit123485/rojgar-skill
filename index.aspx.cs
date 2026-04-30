using System; // <--- Ye line missing thi, isliye error aa raha tha
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.Services;

public partial class index : System.Web.UI.Page
{
    // Connection string aapke Web.config se "job" naam se honi chahiye
    static string connStr = ConfigurationManager.ConnectionStrings["job"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindPopularCategories();
            BindFeaturedJobs();
            BindStatistics();
        }
    }

    // --- 🔍 1. SEARCH SUGGESTIONS WEBMETHOD ---
    // Is method ko static hona aur [WebMethod] hona zaroori hai
    [WebMethod]
    public static List<string> GetSearchSuggestions(string prefix)
    {
        List<string> suggestions = new List<string>();
        using (SqlConnection con = new SqlConnection(connStr))
        {
            // Distinct JobTitles jo 'Active' hain aur user ke likhe hue prefix se shuru hote hain
            string query = "SELECT DISTINCT TOP 8 JobTitle FROM JobPostings_Master WHERE JobTitle LIKE @prefix + '%' AND Status = 'Active'";
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@prefix", prefix);
                con.Open();
                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    while (sdr.Read())
                    {
                        suggestions.Add(sdr["JobTitle"].ToString());
                    }
                }
            }
        }
        return suggestions;
    }

    // --- 📋 2. BIND POPULAR CATEGORIES ---
    private void BindPopularCategories()
    {
        try
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT CategoryName, CategoryIcon FROM Category_Master ORDER BY CategoryID ASC";
                SqlDataAdapter sda = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                sda.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    rptCategories.DataSource = dt;
                    rptCategories.DataBind();
                }
            }
        }
        catch (Exception) { /* Log error here */ }
    }

    // --- 🔥 3. BIND FEATURED JOBS ---
    private void BindFeaturedJobs()
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "SELECT TOP 6 JobID, JobTitle, JobType, Location, MinSalary, MaxSalary, CompanyName FROM JobPostings_Master WHERE Status = 'Active' ORDER BY PostedDate DESC";
            SqlDataAdapter sda = new SqlDataAdapter(query, con);
            DataTable dt = new DataTable();
            sda.Fill(dt);

            if (dt.Rows.Count > 0)
            {
                rptFeaturedJobs.DataSource = dt;
                rptFeaturedJobs.DataBind();
            }
        }
    }

    // --- 🔘 4. MANUAL SEARCH BUTTON CLICK ---
    protected void btnSearch_Click(object sender, EventArgs e)
    {
        string keyword = txtKeyword.Text.Trim();
        string experience = ddlExperience.SelectedValue;

        // User ko SearchJobs.aspx page par redirect karein QueryString ke saath
        Response.Redirect("searchjobs.aspx?key=" + Server.UrlEncode(keyword) + "&exp=" + Server.UrlEncode(experience));
    }

    // --- 📊 5. BIND STATISTICS ---
    private void BindStatistics()
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = @"
                SELECT 
                    (SELECT COUNT(*) FROM JobPostings_Master WHERE Status = 'Active') AS ActiveJobs,
                    (SELECT COUNT(*) FROM Employer_Master) AS TotalCompanies,
                    (SELECT COUNT(*) FROM JobPostings_Master WHERE CAST(PostedDate AS DATE) = CAST(GETDATE() AS DATE)) AS NewToday";

            SqlCommand cmd = new SqlCommand(query, con);
            try
            {
                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    lblActiveJobs.Text = dr["ActiveJobs"].ToString();
                    lblCompanies.Text = dr["TotalCompanies"].ToString();
                    lblNewDaily.Text = dr["NewToday"].ToString();
                }
            }
            catch { }
        }
    }

    // Job Card logos ke liye random background color
    public string GetRandomColor()
    {
        string[] colors = { "#4285F4", "#1DB954", "#E1306C", "#F4B400", "#A855F7" };
        Random r = new Random();
        return colors[r.Next(colors.Length)];
    }
}
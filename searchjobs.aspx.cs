using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Text;

public partial class searchjobs : System.Web.UI.Page
{
    string connStr = ConfigurationManager.ConnectionStrings["job"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        // ✅ REFRESH DETECT (browser refresh/back) -> clean reload
        if (!IsPostBack)
        {
            // Agar refresh/back hua aur URL me querystring thi
            // to clean page reload karwa do (ALL JOBS)
            if (Request.QueryString["reset"] == "1")
            {
                // reset request: textbox clear, filters reset, all jobs bind
                txtQuickSearch.Text = "";
                chkFullTime.Checked = false;
                chkPartTime.Checked = false;
                chkFreelance.Checked = false;
                hfSalary.Value = "0";

                BindMainFeed("all", "");
                return;
            }

            // 1. URL se Parameters read karein
            string keyword = Request.QueryString["key"];
            string experience = Request.QueryString["exp"];
            string category = Request.QueryString["cat"];

            // 2. Set textbox
            if (!string.IsNullOrEmpty(category))
            {
                txtQuickSearch.Text = category;
            }
            else if (!string.IsNullOrEmpty(keyword))
            {
                txtQuickSearch.Text = keyword;
            }

            // 3. Bind data
            if (!string.IsNullOrEmpty(category) || !string.IsNullOrEmpty(keyword) || !string.IsNullOrEmpty(experience))
            {
                BindMainFeed("filter", category);
            }
            else
            {
                BindMainFeed("all", "");
            }
        }
    }

    protected void btnApplyFilters_Click(object sender, EventArgs e)
    {
        BindMainFeed("filter", "");
    }

    private void BindMainFeed(string mode, string urlCategory)
    {
        try
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                StringBuilder sql = new StringBuilder(
                    "SELECT * FROM JobPostings_Master WHERE Status='Active'"
                );

                SqlCommand cmd = new SqlCommand();
                cmd.Connection = con;

                // ================= FILTER & SEARCH LOGIC =================
                if (mode == "filter" || !string.IsNullOrWhiteSpace(txtQuickSearch.Text) || !string.IsNullOrEmpty(urlCategory))
                {
                    // ---------- 1. CATEGORY FILTER ----------
                    if (!string.IsNullOrEmpty(urlCategory))
                    {
                        sql.Append(" AND Category = @urlCat");
                        cmd.Parameters.AddWithValue("@urlCat", urlCategory);
                    }

                    // ---------- 2. JOB TYPE FILTERS ----------
                    List<string> jobTypes = new List<string>();
                    if (chkFullTime.Checked) jobTypes.Add("Full Time");
                    if (chkPartTime.Checked)
                    {
                        jobTypes.Add("Part Time");
                        jobTypes.Add("Part-Time");
                        jobTypes.Add("Remote");
                        jobTypes.Add("Work From Home");
                        jobTypes.Add("WFH");
                    }
                    if (chkFreelance.Checked) jobTypes.Add("Freelance");

                    if (jobTypes.Count > 0)
                    {
                        sql.Append(" AND (");
                        for (int i = 0; i < jobTypes.Count; i++)
                        {
                            string paramName = "@jt" + i;
                            sql.Append("JobType = " + paramName);
                            if (i < jobTypes.Count - 1) sql.Append(" OR ");
                            cmd.Parameters.AddWithValue(paramName, jobTypes[i]);
                        }
                        sql.Append(")");
                    }

                    // ---------- 3. SALARY FILTER ----------
                    int sal;
                    if (int.TryParse(hfSalary.Value, out sal) && sal > 0)
                    {
                        sql.Append(" AND TRY_CAST(MaxSalary AS INT) >= @sal");
                        cmd.Parameters.AddWithValue("@sal", sal);
                    }

                    // ---------- 4. KEYWORD SEARCH ----------
                    if (!string.IsNullOrWhiteSpace(txtQuickSearch.Text) && string.IsNullOrEmpty(urlCategory))
                    {
                        sql.Append(" AND (JobTitle LIKE @k OR CompanyName LIKE @k OR Skills LIKE @k OR Location LIKE @k OR Category LIKE @k)");
                        cmd.Parameters.AddWithValue("@k", "%" + txtQuickSearch.Text.Trim() + "%");
                    }
                }

                sql.Append(" ORDER BY PostedDate DESC");
                cmd.CommandText = sql.ToString();

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptSearchJobs.DataSource = dt;
                rptSearchJobs.DataBind();

                if (dt.Rows.Count == 0 && mode == "filter")
                {
                    string script = "alert('Is category ya filter ke liye koi job nahi mili.');";
                    ClientScript.RegisterStartupScript(this.GetType(), "nodata", script, true);
                }
            }
        }
        catch (Exception ex)
        {
            Response.Write("<div style='background:white;color:red;padding:10px;position:fixed;top:0;z-index:9999;'>Error: " + ex.Message + "</div>");
        }
    }
}

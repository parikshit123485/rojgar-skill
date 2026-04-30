using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class skilllab : System.Web.UI.Page
{
    // - Database connection string for jobdhundo
    string connStr = ConfigurationManager.ConnectionStrings["job"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindApprovedResources();
        }
    }

    private void BindApprovedResources()
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            // - Fetching only Approved items for Skill Lab
            string query = "SELECT * FROM tbl_JD_SkillStore WHERE JD_ApprovalStatus = 'Approved' ORDER BY JD_PostedDate DESC";

            SqlDataAdapter da = new SqlDataAdapter(query, con);
            DataTable dt = new DataTable();
            da.Fill(dt);

            if (dt.Rows.Count > 0)
            {
                rptJD_Skills.DataSource = dt;
                rptJD_Skills.DataBind();
                phEmpty.Visible = false;
            }
            else
            {
                phEmpty.Visible = true; // Show empty state if nothing approved
            }
        }
    }
}
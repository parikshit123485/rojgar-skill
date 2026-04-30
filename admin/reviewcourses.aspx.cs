using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

public partial class reviewcourses : System.Web.UI.Page
{
    string connStr = ConfigurationManager.ConnectionStrings["job"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindJD_ReviewGrid();
        }
    }

    // Main Data Binding Logic with Filter
    private void BindJD_ReviewGrid()
    {
        string filterStatus = ddlJD_StatusFilter.SelectedValue;
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "SELECT * FROM tbl_JD_SkillStore";

            // Apply filtering logic based on dropdown selection
            if (filterStatus != "All")
            {
                query += " WHERE JD_ApprovalStatus = @status";
            }
            query += " ORDER BY JD_PostedDate DESC";

            SqlCommand cmd = new SqlCommand(query, con);
            if (filterStatus != "All")
            {
                cmd.Parameters.AddWithValue("@status", filterStatus);
            }

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            gvJD_Review.DataSource = dt;
            gvJD_Review.DataBind();
        }
    }

    protected void ddlJD_StatusFilter_SelectedIndexChanged(object sender, EventArgs e)
    {
        BindJD_ReviewGrid();
    }

    protected void gvJD_Review_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        string itemId = e.CommandArgument.ToString();
        string newStatus = "";

        if (e.CommandName == "Approve") newStatus = "Approved";
        else if (e.CommandName == "Reject") newStatus = "Rejected";

        if (!string.IsNullOrEmpty(newStatus))
        {
            UpdateJD_ItemStatus(itemId, newStatus);
            BindJD_ReviewGrid(); // Refresh grid after action
        }
    }

    private void UpdateJD_ItemStatus(string id, string status)
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            // Admin approving/rejecting seller resources for JoBDhundo
            SqlCommand cmd = new SqlCommand("UPDATE tbl_JD_SkillStore SET JD_ApprovalStatus=@status WHERE SkillItemID=@id", con);
            cmd.Parameters.AddWithValue("@status", status);
            cmd.Parameters.AddWithValue("@id", id);
            con.Open();
            cmd.ExecuteNonQuery();
        }
    }

    // Dynamic CSS class for status badges
    protected string GetStatusClass(object status)
    {
        string s = status.ToString().ToLower();
        if (s == "pending") return "badge-pending";
        if (s == "approved") return "badge-approved";
        return "badge-rejected";
    }
}
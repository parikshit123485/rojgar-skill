using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

public partial class admin_adminmanagejobs : System.Web.UI.Page
{
    string strcon = ConfigurationManager.ConnectionStrings["job"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["AdminID"] == null) { Response.Redirect("adminlogin.aspx"); }
        if (!IsPostBack) { BindJobs(); }
    }

    // Common function for Search, Date and Dropdown filters
    protected void FilterChanged(object sender, EventArgs e)
    {
        BindJobs();
    }

    protected void BindJobs()
    {
        using (SqlConnection con = new SqlConnection(strcon))
        {
            string query = "SELECT JobID, JobTitle, Category, PostedDate, Status FROM JobPostings_Master WHERE 1=1";

            if (!string.IsNullOrEmpty(txtSearchTitle.Text))
                query += " AND JobTitle LIKE @title";

            if (!string.IsNullOrEmpty(txtSearchDate.Text))
                query += " AND CAST(PostedDate AS DATE) = @date";

            if (ddlStatusFilter.SelectedValue != "All")
                query += " AND Status = @status";

            query += " ORDER BY PostedDate DESC";

            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@title", "%" + txtSearchTitle.Text.Trim() + "%");
            cmd.Parameters.AddWithValue("@date", txtSearchDate.Text);
            cmd.Parameters.AddWithValue("@status", ddlStatusFilter.SelectedValue);

            SqlDataAdapter sda = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            sda.Fill(dt);
            gvAllJobs.DataSource = dt;
            gvAllJobs.DataBind();
        }
    }

    protected void gvAllJobs_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "ToggleStatus")
        {
            string[] args = e.CommandArgument.ToString().Split('|');
            int id = Convert.ToInt32(args[0]);
            string currentStatus = args[1];
            string newStatus = (currentStatus == "Pending") ? "Active" : "Pending";

            using (SqlConnection con = new SqlConnection(strcon))
            {
                string query = "UPDATE JobPostings_Master SET Status = @status WHERE JobID = @id";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@status", newStatus);
                cmd.Parameters.AddWithValue("@id", id);
                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
                BindJobs(); // Refresh grid data
            }
        }
    }
}
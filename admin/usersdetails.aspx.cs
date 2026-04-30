using System;
using System.Collections.Generic;
using System.Text;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

public partial class usersdetails : System.Web.UI.Page
{
    // Connection string fetching
    string connStr = ConfigurationManager.ConnectionStrings["job"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindApplications();
        }
    }

    protected void btnApplyFilter_Click(object sender, EventArgs e)
    {
        BindApplications();
    }

    protected void btnReset_Click(object sender, EventArgs e)
    {
        txtSearchName.Text = "";
        ddlStatus.SelectedIndex = 0;
        txtDateFrom.Text = "";
        txtDateTo.Text = "";
        BindApplications();
    }

    private void BindApplications()
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            // Dynamic query with LEFT JOIN
            StringBuilder query = new StringBuilder(@"
                SELECT A.FullName, A.Email, A.Phone, A.ResumePath, A.AppliedDate, A.Status, 
                ISNULL(J.JobTitle, 'Job ID: ' + CAST(A.JobID AS VARCHAR)) as JobTitle 
                FROM ApplicationMaster A 
                LEFT JOIN JobMaster J ON A.JobID = J.JobID 
                WHERE 1=1");

            if (!string.IsNullOrEmpty(txtSearchName.Text.Trim()))
                query.Append(" AND (A.FullName LIKE @search OR A.Email LIKE @search)");

            if (!string.IsNullOrEmpty(ddlStatus.SelectedValue))
                query.Append(" AND A.Status = @status");

            if (!string.IsNullOrEmpty(txtDateFrom.Text) && !string.IsNullOrEmpty(txtDateTo.Text))
                query.Append(" AND CAST(A.AppliedDate AS DATE) BETWEEN @from AND @to");

            query.Append(" ORDER BY A.AppliedDate DESC");

            SqlCommand cmd = new SqlCommand(query.ToString(), con);

            if (query.ToString().Contains("@search"))
                cmd.Parameters.AddWithValue("@search", "%" + txtSearchName.Text.Trim() + "%");

            if (query.ToString().Contains("@status"))
                cmd.Parameters.AddWithValue("@status", ddlStatus.SelectedValue);

            if (query.ToString().Contains("@from"))
            {
                cmd.Parameters.AddWithValue("@from", txtDateFrom.Text);
                cmd.Parameters.AddWithValue("@to", txtDateTo.Text);
            }

            SqlDataAdapter sda = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();

            try
            {
                con.Open();
                sda.Fill(dt);
                gvApplications.DataSource = dt;
                gvApplications.DataBind();
            }
            catch (Exception ex)
            {
                Response.Write("<div style='color:red;'>Admin Error: " + ex.Message + "</div>");
            }
        }
    }

    // --- ERROR FIX: Ye function add kiya gaya hai ---
    public string GetRandomColor()
    {
        string[] colors = { "#6c5ce7", "#00cec9", "#0984e3", "#e84393", "#6ab04c", "#f39c12", "#fdcb6e" };
        return colors[new Random().Next(colors.Length)];
    }
}
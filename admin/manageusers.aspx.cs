using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

public partial class Admin_manageusers : System.Web.UI.Page
{
    string connStr = ConfigurationManager.ConnectionStrings["job"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        // Security: Master Page check karega, par double safety ke liye
        if (Session["AdminID"] == null)
        {
            Response.Redirect("AdminLogin.aspx");
        }

        if (!IsPostBack)
        {
            BindGrid();
        }
    }

    private void BindGrid()
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            // Sabhi users ka data fetch karo
            string query = "SELECT SeekerID, FullName, Email, Phone, City, JobCategory, ProfileScore FROM JobSeeker_Master ORDER BY CreatedDate DESC";
            
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    sda.Fill(dt);
                    
                    gvUsers.DataSource = dt;
                    gvUsers.DataBind();

                    // Total count update karo
                    lblCount.Text = dt.Rows.Count.ToString();
                }
            }
        }
    }

    // GridView ke andar Delete button ka logic
    protected void gvUsers_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        int id = Convert.ToInt32(gvUsers.DataKeys[e.RowIndex].Value);

        using (SqlConnection con = new SqlConnection(connStr))
        {
            // Note: Pehle JobApplications delete karni padengi (Foreign Key ki wajah se)
            // Phir User delete hoga.
            string query = "DELETE FROM JobApplications_Master WHERE SeekerID = @ID; DELETE FROM JobSeeker_Master WHERE SeekerID = @ID";
            
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@ID", id);
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        lblMsg.Visible = true;
        lblMsg.Text = "User Deleted Successfully!";
        lblMsg.ForeColor = System.Drawing.Color.LightGreen;
        
        BindGrid(); // Refresh list
    }

    // Categories ko sundar dikhane ke liye helper function
    // HTML me <%# FormatCategories(...) %> use kiya hai
    public string FormatCategories(object catData)
    {
        if (catData == null || string.IsNullOrEmpty(catData.ToString()))
        {
            return "<span style='color:#666;'>No interests selected</span>";
        }

        string raw = catData.ToString();
        string[] cats = raw.Split(',');

        string html = "";
        foreach (string c in cats)
        {
            if (!string.IsNullOrWhiteSpace(c))
            {
                // PURANA STYLE (String.Format ya Concatenation) use karein
                // html += string.Format("<span class='cat-badge'>{0}</span>", c);
                // YA PHIR:
                html += "<span class='cat-badge'>" + c + "</span>";
            }
        }
        return html;
    }
}
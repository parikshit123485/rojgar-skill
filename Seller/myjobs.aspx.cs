using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

// Class ka naam "Seller_myjobs" hai jo .aspx ke Inherits se match karega
public partial class Seller_myjobs : System.Web.UI.Page
{
    string connStr = ConfigurationManager.ConnectionStrings["job"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindGrid();
        }
    }

    private void BindGrid()
    {
        int employerId = 1; // Jab login ban jaye to Session["EmployerID"] use karein

        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "SELECT * FROM JobPostings_Master WHERE EmployerID = @EmpID ORDER BY PostedDate DESC";
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@EmpID", employerId);
                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    sda.Fill(dt);
                    gvJobs.DataSource = dt;
                    gvJobs.DataBind();
                }
            }
        }
    }

    protected void gvJobs_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "EditJob")
        {
            string id = e.CommandArgument.ToString();
            // Naye lowercase page par redirect
            Response.Redirect("editjob.aspx?id=" + id);
        }
    }

    protected void gvJobs_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        int jobId = Convert.ToInt32(gvJobs.DataKeys[e.RowIndex].Value);

        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "DELETE FROM JobPostings_Master WHERE JobID = @ID";
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@ID", jobId);
                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }
        }

        lblMsg.Visible = true;
        lblMsg.Text = "Job deleted successfully!";
        lblMsg.BackColor = System.Drawing.Color.IndianRed;
        lblMsg.ForeColor = System.Drawing.Color.White;

        BindGrid();
    }
}
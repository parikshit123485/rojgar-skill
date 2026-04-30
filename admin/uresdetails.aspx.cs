using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class uresdetails : System.Web.UI.Page
{
    // - Database connection string
    string connStr = ConfigurationManager.ConnectionStrings["job"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindNeuralInbox();
        }
    }

    private void BindNeuralInbox()
    {
        try
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                // - Fetching queries from the specific contact table
                string query = "SELECT * FROM tbl_JD_ContactQueries ORDER BY JD_PostedDate DESC";
                SqlDataAdapter sda = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                sda.Fill(dt);

                rptInquiries.DataSource = dt;
                rptInquiries.DataBind();
            }
        }
        catch (Exception ex)
        {
            // Error handling (Bhilwara style: Silent but effective)
            Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
        }
    }
}
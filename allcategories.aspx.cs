using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class allcategories : System.Web.UI.Page
{
    string connStr = ConfigurationManager.ConnectionStrings["job"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindAllCategories();
        }
    }

    private void BindAllCategories()
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            // - Fetching all categories for the dedicated page
            string query = "SELECT CategoryName, CategoryIcon FROM Category_Master ORDER BY CategoryName ASC";
            SqlDataAdapter sda = new SqlDataAdapter(query, con);
            DataTable dt = new DataTable();

            try
            {
                sda.Fill(dt);
                rptAllCategories.DataSource = dt;
                rptAllCategories.DataBind();
            }
            catch (Exception ex)
            {
                // Log error
            }
        }
    }
}
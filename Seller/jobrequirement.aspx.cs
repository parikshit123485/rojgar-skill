using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class jobrequirement : System.Web.UI.Page
{
    string connStr = ConfigurationManager.ConnectionStrings["job"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Default load: Saara data dikhayega
            BindSellerData("", "");
        }
    }

    protected void btnFilter_Click(object sender, EventArgs e)
    {
        BindSellerData(txtFromDate.Text, txtToDate.Text);
    }

    private void BindSellerData(string from, string to)
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            // 1. LEFT JOIN use kiya hai taaki application hamesha dikhe
            // 2. ISNULL filter use kiya hai JobTitle ke liye
            string query = @"SELECT A.FullName, A.Email, A.ResumePath, A.AppliedDate, 
                            ISNULL(J.JobTitle, 'Job ID: ' + CAST(A.JobID AS VARCHAR)) as JobTitle 
                            FROM ApplicationMaster A 
                            LEFT JOIN JobMaster J ON A.JobID = J.JobID 
                            WHERE 1=1";

            // Date Filter Logic: CAST use kiya hai taaki sirf DATE compare ho, TIME nahi
            if (!string.IsNullOrEmpty(from) && !string.IsNullOrEmpty(to))
            {
                query += " AND CAST(A.AppliedDate AS DATE) >= @from AND CAST(A.AppliedDate AS DATE) <= @to";
            }

            query += " ORDER BY A.AppliedDate DESC";

            SqlCommand cmd = new SqlCommand(query, con);

            if (!string.IsNullOrEmpty(from))
            {
                cmd.Parameters.AddWithValue("@from", from);
                cmd.Parameters.AddWithValue("@to", to);
            }

            SqlDataAdapter sda = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();

            try
            {
                con.Open();
                sda.Fill(dt);

                gvSellerApps.DataSource = dt;
                gvSellerApps.DataBind();

                // Debugging: Agar data fir bhi nahi dikha toh alert aayega
                if (dt.Rows.Count == 0 && !string.IsNullOrEmpty(from))
                {
                    Response.Write("<script>alert('Bhai, is date range ke liye SQL mein 0 rows mili hain!');</script>");
                }
            }
            catch (Exception ex)
            {
                // Asli Error screen par dikhega
                Response.Write("<div style='color:red; background:white; padding:10px;'>SQL Error: " + ex.Message + "</div>");
            }
        }
    }
}
using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

// Class ka naam match hona zaroori hai
public partial class Seller_editjob : System.Web.UI.Page
{
    string connStr = ConfigurationManager.ConnectionStrings["job"].ConnectionString;
    int jobId = 0;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.QueryString["id"] != null)
        {
            jobId = Convert.ToInt32(Request.QueryString["id"]);
        }
        else
        {
            // Lowercase redirect
            Response.Redirect("myjobs.aspx");
        }

        if (!IsPostBack)
        {
            LoadJobData();
        }
    }

    private void LoadJobData()
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "SELECT * FROM JobPostings_Master WHERE JobID = @ID";
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@ID", jobId);
                con.Open();
                SqlDataReader rdr = cmd.ExecuteReader();

                if (rdr.Read())
                {
                    txtTitle.Text = rdr["JobTitle"].ToString();
                    txtLocation.Text = rdr["Location"].ToString();
                    txtMinSal.Text = rdr["MinSalary"].ToString();
                    txtMaxSal.Text = rdr["MaxSalary"].ToString();
                    txtDesc.Text = rdr["Description"].ToString();

                    if (rdr["Deadline"] != DBNull.Value)
                    {
                        txtDeadline.Text = Convert.ToDateTime(rdr["Deadline"]).ToString("yyyy-MM-dd");
                    }

                    string currentStatus = rdr["Status"].ToString();
                    if (ddlStatus.Items.FindByValue(currentStatus) != null)
                    {
                        ddlStatus.SelectedValue = currentStatus;
                    }
                }
                con.Close();
            }
        }
    }

    protected void btnUpdate_Click(object sender, EventArgs e)
    {
        try
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"UPDATE JobPostings_Master 
                                 SET JobTitle=@Title, Location=@Loc, MinSalary=@Min, 
                                     MaxSalary=@Max, Description=@Desc, Deadline=@Dead, Status=@Status 
                                 WHERE JobID=@ID";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@Title", txtTitle.Text);
                    cmd.Parameters.AddWithValue("@Loc", txtLocation.Text);
                    cmd.Parameters.AddWithValue("@Min", txtMinSal.Text);
                    cmd.Parameters.AddWithValue("@Max", txtMaxSal.Text);
                    cmd.Parameters.AddWithValue("@Desc", txtDesc.Text);
                    cmd.Parameters.AddWithValue("@Status", ddlStatus.SelectedValue);
                    cmd.Parameters.AddWithValue("@ID", jobId);

                    if (string.IsNullOrEmpty(txtDeadline.Text))
                        cmd.Parameters.AddWithValue("@Dead", DBNull.Value);
                    else
                        cmd.Parameters.AddWithValue("@Dead", txtDeadline.Text);

                    con.Open();
                    cmd.ExecuteNonQuery();
                    con.Close();
                }
            }

            // Update ke baad wapas myjobs.aspx par bhejo
            Response.Redirect("myjobs.aspx");
        }
        catch (Exception ex)
        {
            Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
        }
    }
}
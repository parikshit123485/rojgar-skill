using System;
using System.Data.SqlClient;
using System.Configuration;
using System.IO;
using System.Drawing;

public partial class applyjob : System.Web.UI.Page
{
    string connStr = ConfigurationManager.ConnectionStrings["job"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Request.QueryString["id"] != null)
            {
                int jobId;
                if (int.TryParse(Request.QueryString["id"], out jobId))
                {
                    LoadJobSummary(jobId);
                }
                else
                {
                    ShowMsg("Invalid Job ID!", Color.Red);
                }
            }
            else
            {
                ShowMsg("No Job ID found in URL. Please go back to Search page.", Color.Red);
            }
        }
    }

    private void LoadJobSummary(int id)
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "SELECT JobTitle, EmployerID FROM JobPostings_Master WHERE JobID = @id";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@id", id);

            try
            {
                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    lblJobTitle.Text = dr["JobTitle"].ToString();
                    lblCompany.Text = "Employer ID: " + dr["EmployerID"].ToString();
                }
                else
                {
                    ShowMsg("Job not found in database!", Color.Red);
                }
            }
            catch (Exception ex)
            {
                ShowMsg("DB Error: " + ex.Message, Color.Red);
            }
        }
    }



    protected void btnApply_Click(object sender, EventArgs e)
    {
        try
        {
            // ✅ validators check
            if (!Page.IsValid)
            {
                ShowMsg("⚠️ Please fill all fields correctly.", Color.OrangeRed);
                return;
            }

            // ✅ extra server-side phone safety
            if (txtPhone.Text.Trim().Length != 10)
            {
                ShowMsg("⚠️ Phone number must be exactly 10 digits.", Color.OrangeRed);
                return;
            }

            // ✅ resume check
            if (!fuResume.HasFile)
            {
                ShowMsg("⚠️ Please select a resume PDF.", Color.OrangeRed);
                return;
            }

            string ext = Path.GetExtension(fuResume.FileName).ToLower();
            if (ext != ".pdf")
            {
                ShowMsg("⚠️ Only PDF files are allowed!", Color.OrangeRed);
                return;
            }

            // JobID check
            if (Request.QueryString["id"] == null)
            {
                ShowMsg("Invalid JobID. Please try again.", Color.Red);
                return;
            }

            // Save resume
            string fileName = "Resume_" + Guid.NewGuid().ToString().Substring(0, 5) + "_" + DateTime.Now.Ticks + ext;
            string folderPath = Server.MapPath("~/Uploads/Resumes/");
            string savePath = "Uploads/Resumes/" + fileName;

            if (!Directory.Exists(folderPath))
            {
                Directory.CreateDirectory(folderPath);
            }

            fuResume.SaveAs(Path.Combine(folderPath, fileName));

            // Insert into ApplicationMaster
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string sql = @"INSERT INTO ApplicationMaster
                               (JobID, FullName, Email, Phone, ResumePath, AppliedDate, Status)
                               VALUES (@jid, @name, @email, @phone, @path, GETDATE(), 'New')";

                SqlCommand cmd = new SqlCommand(sql, con);
                cmd.Parameters.AddWithValue("@jid", Request.QueryString["id"]);
                cmd.Parameters.AddWithValue("@name", txtFullName.Text.Trim());
                cmd.Parameters.AddWithValue("@email", txtEmail.Text.Trim());
                cmd.Parameters.AddWithValue("@phone", txtPhone.Text.Trim());
                cmd.Parameters.AddWithValue("@path", savePath);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            // ✅ clear form
            ClearForm();

            // ✅ redirect to index page
            Response.Redirect("index.aspx?applied=1", false);
            Context.ApplicationInstance.CompleteRequest();
        }
        catch (Exception ex)
        {
            ShowMsg("System Error: " + ex.Message, Color.Red);
        }
    }

    private void ClearForm()
    {
        txtFullName.Text = "";
        txtEmail.Text = "";
        txtPhone.Text = "";
    }

    private void ShowMsg(string msg, Color color)
    {
        lblStatus.Text = msg;
        lblStatus.ForeColor = color;
        lblStatus.Style["display"] = "block";
    }
}

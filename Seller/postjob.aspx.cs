using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

public partial class Seller_postjob : System.Web.UI.Page
{
    string connStr = ConfigurationManager.ConnectionStrings["job"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["EmployerID"] == null)
        {
            Response.Redirect("../Login.aspx");
        }

        if (!IsPostBack)
        {
            txtDeadline.Text = DateTime.Now.AddDays(30).ToString("yyyy-MM-dd");
            BindCategories();
        }
    }

    private void BindCategories()
    {
        try
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT CategoryName FROM Category_Master ORDER BY CategoryName ASC";
                SqlCommand cmd = new SqlCommand(query, con);
                con.Open();
                SqlDataReader rdr = cmd.ExecuteReader();

                if (rdr.HasRows)
                {
                    ddlCategory.DataSource = rdr;
                    ddlCategory.DataTextField = "CategoryName";
                    ddlCategory.DataValueField = "CategoryName";
                    ddlCategory.DataBind();
                }
                else
                {
                    lblMsg.Text = "Warning: Category_Master table is empty!";
                    lblMsg.ForeColor = System.Drawing.Color.Orange;
                }
            }
        }
        catch (Exception ex)
        {
            lblMsg.Text = "Error Loading Categories: " + ex.Message;
            lblMsg.ForeColor = System.Drawing.Color.Red;
        }
        ddlCategory.Items.Insert(0, new ListItem("-- Select Category --", ""));
    }

    protected void btnPublish_Click(object sender, EventArgs e)
    {
        if (ddlCategory.SelectedIndex == 0)
        {
            lblMsg.Text = "Please select a valid category!";
            lblMsg.ForeColor = System.Drawing.Color.Yellow;
            return;
        }

        try
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                // Updated Query with 4 new columns
                string query = @"INSERT INTO JobPostings_Master 
                               (EmployerID, JobTitle, Category, JobType, MinSalary, MaxSalary, Location, 
                                Experience, Skills, Description, Responsibilities, CompanyAbout, CompanyName, ContactEmail, 
                                Deadline, PostedDate, Status) 
                               VALUES 
                               (@EmpID, @Title, @Cat, @Type, @Min, @Max, @Loc, 
                                @Exp, @Skills, @Desc, @Res, @About, @Comp, @Email, 
                                @Dead, GETDATE(), 'Active')";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@EmpID", Session["EmployerID"]);
                cmd.Parameters.AddWithValue("@Title", txtTitle.Text.Trim());
                cmd.Parameters.AddWithValue("@Cat", ddlCategory.SelectedValue);
                cmd.Parameters.AddWithValue("@Type", ddlType.SelectedValue);
                cmd.Parameters.AddWithValue("@Min", txtMinSal.Text.Trim());
                cmd.Parameters.AddWithValue("@Max", txtMaxSal.Text.Trim());
                cmd.Parameters.AddWithValue("@Loc", txtLocation.Text.Trim());
                cmd.Parameters.AddWithValue("@Exp", ddlExperience.SelectedValue);
                cmd.Parameters.AddWithValue("@Skills", txtSkills.Text.Trim());
                cmd.Parameters.AddWithValue("@Desc", txtDescription.Text.Trim());
                // Naye Parameters
                cmd.Parameters.AddWithValue("@Res", txtResponsibilities.Text.Trim());
                cmd.Parameters.AddWithValue("@About", txtCompanyAbout.Text.Trim());
                cmd.Parameters.AddWithValue("@Comp", txtCompanyName.Text.Trim());
                cmd.Parameters.AddWithValue("@Email", txtContactEmail.Text.Trim());

                cmd.Parameters.AddWithValue("@Dead", txtDeadline.Text);

                con.Open();
                cmd.ExecuteNonQuery();

                lblMsg.Text = "Job Published Successfully!";
                lblMsg.ForeColor = System.Drawing.Color.LightGreen;
                ClearForm();
            }
        }
        catch (Exception ex)
        {
            lblMsg.Text = "Database Error: " + ex.Message;
            lblMsg.ForeColor = System.Drawing.Color.Red;
        }
    }

    private void ClearForm()
    {
        txtTitle.Text = "";
        txtSkills.Text = "";
        txtDescription.Text = "";
        txtResponsibilities.Text = "";
        txtCompanyAbout.Text = "";
        txtCompanyName.Text = "";
        txtContactEmail.Text = "";
        txtMinSal.Text = "";
        txtMaxSal.Text = "";
        txtLocation.Text = "";
        ddlCategory.SelectedIndex = 0;
    }
}
using System;
using System.Data.SqlClient;
using System.Configuration;
using System.IO;

public partial class postskillItem : System.Web.UI.Page
{
    // - jobdhundo connection string
    string connStr = ConfigurationManager.ConnectionStrings["job"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        // Session Check for Employer
        if (Session["EmployerID"] == null) Response.Redirect("~/Login.aspx");
    }

    protected void btnJD_Post_Click(object sender, EventArgs e)
    {
        try
        {
            string thumbPath = "";
            string filePath = "";

            // Create folders if not exists
            string thumbDir = Server.MapPath("~/uploads/skill_thumbs/");
            string fileDir = Server.MapPath("~/uploads/skill_files/");
            if (!Directory.Exists(thumbDir)) Directory.CreateDirectory(thumbDir);
            if (!Directory.Exists(fileDir)) Directory.CreateDirectory(fileDir);

            // Handle Image Upload
            if (fuJD_Thumb.HasFile)
            {
                string tName = "T_" + Guid.NewGuid().ToString().Substring(0, 5) + Path.GetExtension(fuJD_Thumb.FileName);
                thumbPath = "uploads/skill_thumbs/" + tName;
                fuJD_Thumb.SaveAs(Server.MapPath("~/" + thumbPath));
            }

            // Handle Resource Upload
            if (fuJD_File.HasFile)
            {
                string fName = "F_" + Guid.NewGuid().ToString().Substring(0, 5) + Path.GetExtension(fuJD_File.FileName);
                filePath = "uploads/skill_files/" + fName;
                fuJD_File.SaveAs(Server.MapPath("~/" + filePath));
            }

            using (SqlConnection con = new SqlConnection(connStr))
            {
                // - Inserting into unique SkillStore table
                string query = @"INSERT INTO tbl_JD_SkillStore 
                                (JD_EmployerID, JD_ItemTitle, JD_Category, JD_Price, JD_ThumbPath, JD_FilePath, JD_SellerName, JD_ApprovalStatus) 
                                VALUES (@eid, @title, @cat, @price, @tpath, @fpath, @sname, 'Pending')";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@eid", Session["EmployerID"]);
                cmd.Parameters.AddWithValue("@title", txtJD_Title.Text.Trim());
                cmd.Parameters.AddWithValue("@cat", ddlJD_Category.SelectedValue);
                cmd.Parameters.AddWithValue("@price", string.IsNullOrEmpty(txtJD_Price.Text) ? "0" : txtJD_Price.Text.Trim());
                cmd.Parameters.AddWithValue("@tpath", thumbPath);
                cmd.Parameters.AddWithValue("@fpath", filePath);
                cmd.Parameters.AddWithValue("@sname", Session["CompanyName"]);

                con.Open();
                cmd.ExecuteNonQuery();

                lblJD_Msg.Text = "Success! Admin will review your resource soon.";
                lblJD_Msg.ForeColor = System.Drawing.Color.SpringGreen;

                txtJD_Title.Text = "";
                txtJD_Price.Text = "";
            }
        }
        catch (Exception ex)
        {
            lblJD_Msg.Text = "Error: " + ex.Message;
            lblJD_Msg.ForeColor = System.Drawing.Color.OrangeRed;
        }
    }
}
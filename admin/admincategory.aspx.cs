using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

public partial class admin_admincategory : System.Web.UI.Page
{
    string strcon = ConfigurationManager.ConnectionStrings["job"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindCategories();
        }
    }

    protected void btnAddCategory_Click(object sender, EventArgs e)
    {
        if (txtCatName.Text != "" && txtCatIcon.Text != "")
        {
            try
            {
                using (SqlConnection con = new SqlConnection(strcon))
                {
                    string query = "INSERT INTO Category_Master (CategoryName, CategoryIcon) VALUES (@name, @icon)";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@name", txtCatName.Text.Trim());
                    cmd.Parameters.AddWithValue("@icon", txtCatIcon.Text.Trim());
                    con.Open();
                    cmd.ExecuteNonQuery();
                    con.Close();

                    lblMsg.Text = "Category successfully add ho gayi!";
                    txtCatName.Text = "";
                    txtCatIcon.Text = "";
                    BindCategories();
                }
            }
            catch (Exception ex)
            {
                lblMsg.ForeColor = System.Drawing.Color.Red;
                lblMsg.Text = "Error: " + ex.Message;
            }
        }
    }

    private void BindCategories()
    {
        using (SqlConnection con = new SqlConnection(strcon))
        {
            SqlDataAdapter sda = new SqlDataAdapter("SELECT * FROM Category_Master ORDER BY CategoryID DESC", con);
            DataTable dt = new DataTable();
            sda.Fill(dt);
            gvCategories.DataSource = dt;
            gvCategories.DataBind();
        }
    }

    protected void gvCategories_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        int id = Convert.ToInt32(gvCategories.DataKeys[e.RowIndex].Value);
        using (SqlConnection con = new SqlConnection(strcon))
        {
            SqlCommand cmd = new SqlCommand("DELETE FROM Category_Master WHERE CategoryID=@id", con);
            cmd.Parameters.AddWithValue("@id", id);
            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();
            BindCategories();
        }
    }
}
using System;
using System.Data.SqlClient;
using System.Configuration;
using System.Net;
using System.Net.Mail;

public partial class forgot : System.Web.UI.Page
{
    string connStr = ConfigurationManager.ConnectionStrings["job"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            btnReset.Enabled = false;
        }
    }

    // ==========================
    // 1) SEND OTP
    // ==========================
    protected void btnSendOTP_Click(object sender, EventArgs e)
    {
        lblMsg.ForeColor = System.Drawing.Color.Red;

        if (string.IsNullOrWhiteSpace(txtEmail.Text))
        {
            lblMsg.Text = "Please enter email first.";
            return;
        }

        // Check email exists in DB
        if (!IsEmailExist(txtEmail.Text.Trim()))
        {
            lblMsg.Text = "Email not found.";
            return;
        }

        // Generate 6 digit OTP
        Random rnd = new Random();
        string otp = rnd.Next(100000, 999999).ToString();

        // Save in Session
        Session["OTP"] = otp;
        Session["OTP_EMAIL"] = txtEmail.Text.Trim();
        Session["OTP_TIME"] = DateTime.Now;

        try
        {
            SendOtpEmail(txtEmail.Text.Trim(), otp);

            lblMsg.ForeColor = System.Drawing.Color.LightGreen;
            lblMsg.Text = "OTP sent successfully to your email.";
        }
        catch (Exception ex)
        {
            lblMsg.Text = "OTP sending failed: " + ex.Message;
        }
    }

    // ==========================
    // 2) VERIFY OTP
    // ==========================
    protected void btnVerifyOTP_Click(object sender, EventArgs e)
    {
        lblMsg.ForeColor = System.Drawing.Color.Red;

        if (Session["OTP"] == null)
        {
            lblMsg.Text = "OTP expired. Please resend OTP.";
            return;
        }

        // Expire OTP after 5 minutes
        DateTime otpTime = Convert.ToDateTime(Session["OTP_TIME"]);
        if ((DateTime.Now - otpTime).TotalMinutes > 5)
        {
            Session["OTP"] = null;
            lblMsg.Text = "OTP expired. Please resend OTP.";
            return;
        }

        string savedOtp = Session["OTP"].ToString();
        string userOtp = txtOTP.Text.Trim();

        if (savedOtp == userOtp)
        {
            lblMsg.ForeColor = System.Drawing.Color.LightGreen;
            lblMsg.Text = "OTP verified! Now you can update password.";

            btnReset.Enabled = true;
        }
        else
        {
            lblMsg.Text = "Invalid OTP.";
            btnReset.Enabled = false;
        }
    }

    // ==========================
    // 3) RESET PASSWORD (your code)
    // ==========================
    protected void btnReset_Click(object sender, EventArgs e)
    {
        lblMsg.ForeColor = System.Drawing.Color.Red;

        if (Session["OTP"] == null)
        {
            lblMsg.Text = "Please verify OTP first.";
            btnReset.Enabled = false;
            return;
        }

        if (string.IsNullOrWhiteSpace(txtNewPass.Text))
        {
            lblMsg.Text = "Please enter new password.";
            return;
        }

        // Extra safety: same email?
        if (Session["OTP_EMAIL"] == null || Session["OTP_EMAIL"].ToString() != txtEmail.Text.Trim())
        {
            lblMsg.Text = "Email mismatch. Please resend OTP.";
            return;
        }

        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "UPDATE JobSeeker_Master SET Password = @Pass WHERE Email = @Email";
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@Pass", txtNewPass.Text.Trim()); // Production: Hash karo
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());

                con.Open();
                int rows = cmd.ExecuteNonQuery();

                if (rows > 0)
                {
                    lblMsg.Text = "Password Reset Successful!";
                    lblMsg.ForeColor = System.Drawing.Color.LightGreen;

                    // Clear session
                    Session["OTP"] = null;
                    Session["OTP_EMAIL"] = null;
                    Session["OTP_TIME"] = null;

                    btnReset.Enabled = false;
                }
                else
                {
                    lblMsg.Text = "Email not found.";
                }
            }
        }
    }

    // ==========================
    // Check Email Exist
    // ==========================
    bool IsEmailExist(string email)
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "SELECT COUNT(*) FROM JobSeeker_Master WHERE Email=@Email";
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@Email", email);
                con.Open();
                int count = Convert.ToInt32(cmd.ExecuteScalar());
                return count > 0;
            }
        }
    }
    protected void txtEmail_TextChanged(object sender, EventArgs e)
    {
        btnSendOTP_Click(sender, e);
    }

    // ==========================
    // Send OTP via Gmail SMTP
    // ==========================
    void SendOtpEmail(string toEmail, string otp)
    {
        string fromEmail = "mrparikshitmathur@gmail.com";

        // IMPORTANT: App password me spaces ho sakte hain
        // Example: "abcd efgh ijkl mnop"
        // Isliye replace spaces
        string fromPass = "sweubzeqwrkuxgsd".Replace(" ", "");

        MailMessage mail = new MailMessage();
        mail.From = new MailAddress(fromEmail, "Rojgarskill");
        mail.To.Add(toEmail);
        mail.Subject = "Your OTP for Password Reset";
        mail.Body = "Your OTP is: " + otp + "\n\nOTP valid for 5 minutes.\n\nJoBDhundo Team";
        mail.IsBodyHtml = false;

        SmtpClient smtp = new SmtpClient();
        smtp.Host = "smtp.gmail.com";
        smtp.Port = 587;
        smtp.EnableSsl = true;
        smtp.UseDefaultCredentials = false;
        smtp.Credentials = new NetworkCredential(fromEmail, fromPass);
        smtp.DeliveryMethod = SmtpDeliveryMethod.Network;
        smtp.Timeout = 20000;

        smtp.Send(mail);
    }

}

<%@ Page Language="C#" AutoEventWireup="true" CodeFile="forgot.aspx.cs" Inherits="forgot" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Reset Password - JoBDhundo</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        :root { --bg-dark: #0a0a15; --neon-purple: #A855F7; --neon-blue: #60A5FA; --brand-gradient: linear-gradient(135deg, #8B5CF6 0%, #C084FC 100%); }
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Outfit', sans-serif; }
        body { background-color: var(--bg-dark); color: white; min-height: 100vh; display: flex; align-items: center; justify-content: center; background-image: radial-gradient(circle at 10% 20%, rgba(139, 92, 246, 0.15), transparent 40%), radial-gradient(circle at 90% 80%, rgba(96, 165, 250, 0.1), transparent 40%); }
        .shape { position: absolute; border-radius: 50%; filter: blur(60px); z-index: -1; }
        .shape-1 { width: 300px; height: 300px; background: rgba(168, 85, 247, 0.2); top: -50px; left: -50px; }
        .login-card { width: 100%; max-width: 400px; background: rgba(20, 20, 35, 0.6); backdrop-filter: blur(25px); border: 1px solid rgba(255, 255, 255, 0.1); border-radius: 24px; padding: 40px; text-align: center; position: relative; overflow: hidden; box-shadow: 0 25px 50px rgba(0,0,0,0.5); }
        .login-card::before { content: ''; position: absolute; top: 0; left: 0; width: 100%; height: 4px; background: linear-gradient(90deg, var(--neon-purple), var(--neon-blue)); }
        .logo-text { font-size: 1.8rem; font-weight: 800; color: white; margin-bottom: 10px; }
        .logo-text span { background: var(--brand-gradient); -webkit-background-clip: text; -webkit-text-fill-color: transparent; }
        .form-control { width: 100%; padding: 12px 15px 12px 45px; background: rgba(10, 10, 20, 0.6); border: 1px solid rgba(255,255,255,0.1); border-radius: 12px; color: white; margin-bottom: 20px; outline: none; transition: 0.3s; }
        .form-control:focus { border-color: var(--neon-purple); box-shadow: 0 0 15px rgba(168, 85, 247, 0.2); }
        .btn-submit { width: 100%; padding: 12px; background: var(--brand-gradient); border: none; border-radius: 50px; color: white; font-weight: 700; cursor: pointer; transition: 0.3s; margin-top: 10px; }
        .btn-submit:hover { transform: translateY(-3px); box-shadow: 0 10px 30px rgba(139, 92, 246, 0.6); }
        .input-wrapper { position: relative; text-align:left; }
        .input-icon { position: absolute; left: 15px; top: 22px; transform: translateY(-50%); color: #666; }
        .links { margin-top: 20px; font-size: 0.9rem; color: #888; }
        .links a { color: var(--neon-blue); text-decoration: none; }
    </style>
</head>

<body>
    <div class="shape shape-1"></div>

    <form id="form1" runat="server">
        <div class="login-card">
            <div class="logo-text">JoB<span>Dhundo</span></div>
            <h3 style="margin-bottom: 10px;">Reset Password</h3>
            <p style="color:#aaa; font-size:0.9rem; margin-bottom:30px;">
                Enter your email to reset your password.
            </p>

            <asp:Label ID="lblMsg" runat="server" ForeColor="#ff4444"
                style="display:block; margin-bottom:15px;"></asp:Label>

            <!-- Email -->
            <div class="input-wrapper">
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"
                    placeholder="Registered Email" TextMode="Email"></asp:TextBox>
                <i class="fas fa-envelope input-icon"></i>
            </div>

            <!-- OTP -->
            <div class="input-wrapper">
                <asp:TextBox ID="txtOTP" runat="server" CssClass="form-control"
                    placeholder="Enter OTP" MaxLength="6"></asp:TextBox>
                <i class="fas fa-key input-icon"></i>
            </div>

            <div style="display:flex; gap:10px; margin-bottom:15px;">
                <asp:Button ID="btnSendOTP" runat="server" Text="Send OTP"
                    CssClass="btn-submit" style="flex:1; padding:12px;"
                    OnClick="btnSendOTP_Click" />

                <asp:Button ID="btnVerifyOTP" runat="server" Text="Verify OTP"
                    CssClass="btn-submit" style="flex:1; padding:12px; background:#444;"
                    OnClick="btnVerifyOTP_Click" />
            </div>

            <!-- New Password -->
            <div class="input-wrapper">
                <asp:TextBox ID="txtNewPass" runat="server" CssClass="form-control"
                    placeholder="New Password" TextMode="Password"></asp:TextBox>
                <i class="fas fa-lock input-icon"></i>
            </div>

            <asp:Button ID="btnReset" runat="server" Text="Update Password"
                CssClass="btn-submit" Enabled="false"
                OnClick="btnReset_Click" />

            <div class="links">
                <a href="login.aspx">Back to Login</a>
            </div>
        </div>
    </form>
</body>
</html>

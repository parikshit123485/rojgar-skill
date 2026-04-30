<%@ Page Language="C#" AutoEventWireup="true" CodeFile="adminlogin.aspx.cs" Inherits="admin_adminlogin" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Admin Login</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { margin: 0; padding: 0; background-color: #0a0a15; color: #F1F5F9; font-family: 'Outfit', sans-serif; display: flex; justify-content: center; align-items: center; height: 100vh; overflow: hidden; position: relative; }
        body::before { content: ''; position: absolute; width: 300px; height: 300px; background: radial-gradient(circle, rgba(168, 85, 247, 0.4) 0%, transparent 70%); top: -50px; left: -50px; border-radius: 50%; animation: float 6s ease-in-out infinite; }
        .login-card { background: rgba(20, 20, 35, 0.7); backdrop-filter: blur(15px); border: 1px solid rgba(255, 255, 255, 0.05); padding: 40px; border-radius: 20px; width: 380px; box-shadow: 0 0 40px rgba(0,0,0,0.5); z-index: 10; }
        .logo { font-size: 1.8rem; font-weight: 800; text-align: center; margin-bottom: 10px; color: white; }
        .logo span { background: linear-gradient(135deg, #8B5CF6 0%, #C084FC 100%); -webkit-background-clip: text; -webkit-text-fill-color: transparent; }
        .form-control { width: 100%; padding: 12px 15px 12px 45px; background: rgba(15, 16, 32, 0.8); border: 1px solid rgba(255,255,255,0.1); border-radius: 10px; color: white; margin-bottom: 20px; box-sizing: border-box; }
        .btn-neon { width: 100%; padding: 12px; background: linear-gradient(135deg, #8B5CF6 0%, #C084FC 100%); border: none; border-radius: 30px; color: white; font-weight: bold; cursor: pointer; transition: 0.3s; }
        .btn-neon:hover { transform: translateY(-2px); box-shadow: 0 6px 20px rgba(139, 92, 246, 0.6); }
        .input-icon { position: absolute; left: 15px; margin-top: 14px; color: #666; }
        .form-group { position: relative; }
        .links { text-align: center; margin-top: 20px; display: flex; justify-content: space-between; font-size: 0.9rem; }
        .links a { color: #94A3B8; text-decoration: none; } .links a:hover { color: #A855F7; }
        @keyframes float { 0%, 100% { transform: translate(0, 0); } 50% { transform: translate(20px, 20px); } }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-card">
            <div class="logo">JoB<span>Dhundo</span></div>
            <p style="text-align:center; color:#888; margin-bottom:30px;">Admin Control Panel</p>
            <asp:Label ID="lblMsg" runat="server" ForeColor="#ef4444" style="display:block; text-align:center; margin-bottom:10px;"></asp:Label>
            
            <div class="form-group">
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Admin Email"></asp:TextBox>
                <i class="fas fa-envelope input-icon"></i>
            </div>
            <div class="form-group">
                <asp:TextBox ID="txtPass" runat="server" CssClass="form-control" TextMode="Password" placeholder="Password"></asp:TextBox>
                <i class="fas fa-lock input-icon"></i>
            </div>
            
            <asp:Button ID="btnLogin" runat="server" Text="Login Dashboard" CssClass="btn-neon" OnClick="btnLogin_Click" />
            
            <div class="links">
                <a href="adminforgot.aspx">Forgot Password?</a>
                <a href="adminsignup.aspx">Create Admin</a>
            </div>
        </div>
    </form>
</body>
</html>
<%@ Page Language="C#" AutoEventWireup="true" CodeFile="adminsignup.aspx.cs" Inherits="admin_adminsignup" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Create Admin</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { margin: 0; padding: 0; background-color: #0a0a15; color: #F1F5F9; font-family: 'Outfit', sans-serif; display: flex; justify-content: center; align-items: center; height: 100vh; }
        .login-card { background: rgba(20, 20, 35, 0.7); backdrop-filter: blur(15px); border: 1px solid rgba(255, 255, 255, 0.05); padding: 40px; border-radius: 20px; width: 380px; box-shadow: 0 0 40px rgba(0,0,0,0.5); }
        .form-control { width: 100%; padding: 12px 15px 12px 45px; background: rgba(15, 16, 32, 0.8); border: 1px solid rgba(255,255,255,0.1); border-radius: 10px; color: white; margin-bottom: 20px; box-sizing: border-box; }
        .btn-neon { width: 100%; padding: 12px; background: linear-gradient(135deg, #8B5CF6 0%, #C084FC 100%); border: none; border-radius: 30px; color: white; font-weight: bold; cursor: pointer; }
        .input-icon { position: absolute; left: 15px; margin-top: 14px; color: #666; }
        .form-group { position: relative; }
        .logo { font-size: 1.8rem; font-weight: 800; text-align: center; margin-bottom: 10px; color: white; }
        .logo span { color: #A855F7; }
        .links { text-align: center; margin-top: 20px; } .links a { color: #A855F7; text-decoration: none; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-card">
            <div class="logo">JoB<span>Dhundo</span></div>
            <p style="text-align:center; color:#888; margin-bottom:20px;">Add New Admin</p>
            <asp:Label ID="lblMsg" runat="server" style="display:block; text-align:center; margin-bottom:10px;"></asp:Label>

            <div class="form-group">
                <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Full Name"></asp:TextBox>
                <i class="fas fa-user input-icon"></i>
            </div>
            <div class="form-group">
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Email Address"></asp:TextBox>
                <i class="fas fa-envelope input-icon"></i>
            </div>
            <div class="form-group">
                <asp:TextBox ID="txtPass" runat="server" CssClass="form-control" TextMode="Password" placeholder="Password"></asp:TextBox>
                <i class="fas fa-lock input-icon"></i>
            </div>

            <asp:Button ID="btnRegister" runat="server" Text="Create Account" CssClass="btn-neon" OnClick="btnRegister_Click" />
            <div class="links"><a href="adminlogin.aspx">Back to Login</a></div>
        </div>
    </form>
</body>
</html>
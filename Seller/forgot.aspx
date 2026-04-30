<%@ Page Language="C#" AutoEventWireup="true" CodeFile="forgot.aspx.cs" Inherits="Seller_forgot" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Reset Password</title>
    <style>
        body { background: #0a0a15; color: white; font-family: sans-serif; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }
        .auth-card { background: rgba(20, 20, 35, 0.8); border: 1px solid rgba(255,255,255,0.1); padding: 40px; border-radius: 16px; width: 350px; box-shadow: 0 0 20px rgba(168, 85, 247, 0.2); }
        .form-control { width: 100%; padding: 12px; margin-bottom: 20px; background: #0f1020; border: 1px solid #444; color: white; border-radius: 8px; box-sizing: border-box; }
        .btn-neon { width: 100%; background: linear-gradient(135deg, #8B5CF6 0%, #C084FC 100%); color: white; padding: 12px; border: none; border-radius: 30px; font-weight: bold; cursor: pointer; transition: 0.3s; }
        .links { text-align: center; margin-top: 20px; }
        .links a { color: #A855F7; text-decoration: none; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="auth-card">
            <h2 style="text-align:center;">Reset Password</h2>
            <p style="text-align:center; color:#888; margin-bottom:20px;">Enter email and new password</p>

            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Registered Email"></asp:TextBox>
            <asp:TextBox ID="txtNewPass" runat="server" CssClass="form-control" TextMode="Password" placeholder="New Password"></asp:TextBox>

            <asp:Button ID="btnReset" runat="server" Text="Update Password" CssClass="btn-neon" OnClick="btnReset_Click" />
            <asp:Label ID="lblMsg" runat="server" style="display:block; margin-top:10px; text-align:center;"></asp:Label>

            <div class="links">
                <a href="login.aspx">Back to Login</a>
            </div>
        </div>
    </form>
</body>
</html>
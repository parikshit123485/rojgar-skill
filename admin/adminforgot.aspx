<%@ Page Language="C#" AutoEventWireup="true" CodeFile="adminforgot.aspx.cs" Inherits="admin_adminforgot" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Reset Password</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        body { background-color: #0a0a15; color: white; font-family: 'Outfit', sans-serif; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }
        .login-card { background: rgba(20, 20, 35, 0.7); padding: 40px; border-radius: 20px; width: 350px; border: 1px solid rgba(255,255,255,0.1); }
        .form-control { width: 100%; padding: 12px; background: rgba(15, 16, 32, 0.8); border: 1px solid #444; color: white; border-radius: 10px; margin-bottom: 20px; box-sizing: border-box; }
        .btn-neon { width: 100%; padding: 12px; background: linear-gradient(135deg, #8B5CF6 0%, #C084FC 100%); border: none; border-radius: 30px; color: white; font-weight: bold; cursor: pointer; }
        .links { text-align: center; margin-top: 20px; } .links a { color: #A855F7; text-decoration: none; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-card">
            <h2 style="text-align:center;">Reset Password</h2>
            <asp:Label ID="lblMsg" runat="server" style="display:block; text-align:center; margin-bottom:10px;"></asp:Label>
            
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Enter Registered Email"></asp:TextBox>
            <asp:TextBox ID="txtNewPass" runat="server" CssClass="form-control" TextMode="Password" placeholder="New Password"></asp:TextBox>
            
            <asp:Button ID="btnReset" runat="server" Text="Update Password" CssClass="btn-neon" OnClick="btnReset_Click" />
            <div class="links"><a href="adminlogin.aspx">Back to Login</a></div>
        </div>
    </form>
</body>
</html>
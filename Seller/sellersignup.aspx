<%@ Page Language="C#" AutoEventWireup="true" CodeFile="sellersignup.aspx.cs" Inherits="sellersignup" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Sign Up - Employer</title>
    <style>
        body { background: #0a0a15; color: white; font-family: sans-serif; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }
        .auth-card { background: rgba(20, 20, 35, 0.8); border: 1px solid rgba(255,255,255,0.1); padding: 40px; border-radius: 16px; width: 400px; box-shadow: 0 0 20px rgba(168, 85, 247, 0.2); }
        .form-control { width: 100%; padding: 12px; margin-bottom: 15px; background: #0f1020; border: 1px solid #444; color: white; border-radius: 8px; box-sizing: border-box; }
        .btn-neon { width: 100%; background: linear-gradient(135deg, #8B5CF6 0%, #C084FC 100%); color: white; padding: 12px; border: none; border-radius: 30px; font-weight: bold; cursor: pointer; transition: 0.3s; }
        .btn-neon:hover { transform: scale(1.02); }
        .links { text-align: center; margin-top: 15px; font-size: 0.9rem; }
        .links a { color: #A855F7; text-decoration: none; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="auth-card">
            <h2 style="text-align:center; margin-bottom:20px;">Create Account</h2>
            
            <asp:TextBox ID="txtCompany" runat="server" CssClass="form-control" placeholder="Company Name"></asp:TextBox>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Email Address"></asp:TextBox>
            <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="Phone Number"></asp:TextBox>
            <asp:TextBox ID="txtPass" runat="server" CssClass="form-control" TextMode="Password" placeholder="Password"></asp:TextBox>

            <asp:Button ID="btnSignup" runat="server" Text="Sign Up" CssClass="btn-neon" OnClick="btnSignup_Click" />
            <asp:Label ID="lblMsg" runat="server" ForeColor="Red" style="display:block; margin-top:10px; text-align:center;"></asp:Label>

            <div class="links">
                Already have an account? <a href="login.aspx">Login here</a>
            </div>
        </div>
    </form>
</body>
</html>
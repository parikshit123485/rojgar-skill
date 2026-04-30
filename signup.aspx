<%@ Page Language="C#" AutoEventWireup="true" CodeFile="signup.aspx.cs" Inherits="signup" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Sign Up - JoBDhundo</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        :root { --bg-dark: #0a0a15; --neon-purple: #A855F7; --neon-blue: #60A5FA; --brand-gradient: linear-gradient(135deg, #8B5CF6 0%, #C084FC 100%); --text-muted: #94A3B8; }
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Outfit', sans-serif; }
        
        body {
            background-color: var(--bg-dark); color: white; min-height: 100vh;
            display: flex; align-items: center; justify-content: center;
            background-image: radial-gradient(circle at 80% 10%, rgba(139, 92, 246, 0.15), transparent 40%), radial-gradient(circle at 20% 90%, rgba(96, 165, 250, 0.1), transparent 40%);
            background-attachment: fixed; position: relative; padding: 20px;
        }

        .shape { position: absolute; border-radius: 50%; filter: blur(70px); z-index: -1; }
        .shape-1 { width: 350px; height: 350px; background: rgba(168, 85, 247, 0.15); top: -100px; right: -50px; }
        .shape-2 { width: 300px; height: 300px; background: rgba(96, 165, 250, 0.15); bottom: -50px; left: -50px; }

        .signup-card {
            width: 100%; max-width: 450px; background: rgba(20, 20, 35, 0.6); backdrop-filter: blur(25px);
            border: 1px solid rgba(255, 255, 255, 0.1); border-radius: 24px; padding: 40px;
            box-shadow: 0 25px 50px rgba(0,0,0,0.5); text-align: center; position: relative; overflow: hidden;
        }
        .signup-card::before { content: ''; position: absolute; top: 0; left: 0; width: 100%; height: 4px; background: linear-gradient(90deg, var(--neon-purple), var(--neon-blue)); }

        .logo-text { font-size: 1.8rem; font-weight: 800; color: white; letter-spacing: -1px; }
        .logo-text span { background: var(--brand-gradient); -webkit-background-clip: text; -webkit-text-fill-color: transparent; }
        .sub-text { color: var(--text-muted); font-size: 0.95rem; margin-bottom: 25px; }

        /* Role Selector */
        .role-selector { display: flex; background: rgba(255,255,255,0.05); padding: 5px; border-radius: 12px; margin-bottom: 25px; border: 1px solid rgba(255,255,255,0.1); }
        .role-input { display: none; }
        .role-label { flex: 1; padding: 10px; text-align: center; cursor: pointer; border-radius: 8px; font-size: 0.9rem; font-weight: 600; color: #aaa; transition: 0.3s; }
        .role-input:checked + .role-label { background: var(--neon-purple); color: white; box-shadow: 0 2px 10px rgba(168, 85, 247, 0.3); }

        .input-group { margin-bottom: 18px; text-align: left; }
        .label { display: block; font-size: 0.85rem; color: #ccc; margin-bottom: 6px; font-weight: 500; }
        .input-wrapper { position: relative; }
        .input-icon { position: absolute; left: 15px; top: 50%; transform: translateY(-50%); color: #666; transition: 0.3s; }
        .form-control { width: 100%; padding: 12px 15px 12px 45px; background: rgba(10, 10, 20, 0.6); border: 1px solid rgba(255,255,255,0.1); border-radius: 10px; color: white; font-size: 0.95rem; outline: none; transition: 0.3s; }
        .form-control:focus { border-color: var(--neon-blue); box-shadow: 0 0 15px rgba(96, 165, 250, 0.2); background: rgba(10, 10, 20, 0.9); }
        .form-control:focus + .input-icon { color: var(--neon-blue); }

        .btn-submit { width: 100%; padding: 14px; margin-top: 10px; background: var(--brand-gradient); border: none; border-radius: 50px; color: white; font-weight: 700; font-size: 1rem; cursor: pointer; transition: 0.3s; box-shadow: 0 5px 20px rgba(139, 92, 246, 0.4); }
        .btn-submit:hover { transform: translateY(-3px); box-shadow: 0 10px 30px rgba(139, 92, 246, 0.6); }

        .footer-link { margin-top: 25px; display: block; font-size: 0.9rem; color: #888; }
        .footer-link a { color: var(--neon-blue); text-decoration: none; font-weight: 600; }
        .back-home { position: absolute; top: 30px; left: 30px; color: #aaa; text-decoration: none; font-size: 0.9rem; display: flex; align-items: center; gap: 8px; transition: 0.3s; }
        .back-home:hover { color: white; transform: translateX(-5px); }
    </style>
</head>
<body>
    <div class="shape shape-1"></div>
    <div class="shape shape-2"></div>

    <a href="index.aspx" class="back-home"><i class="fas fa-arrow-left"></i> Home</a>

    <form id="form1" runat="server">
        <div class="signup-card">
            <div class="logo-area">
                <div class="logo-text">JoB<span>Dhundo</span></div>
            </div>
            <p class="sub-text">Create an account to start your journey.</p>

            <div class="role-selector">
                <input type="radio" id="roleCandidate" name="role" value="Candidate" class="role-input" checked="checked" />
                <label for="roleCandidate" class="role-label">Job Seeker</label>
                
                <input type="radio" id="roleEmployer" name="role" value="Employer" class="role-input" />
                <label for="roleEmployer" class="role-label">Employer</label>
            </div>

            <div class="input-group">
                <label class="label">Full Name / Company Name</label>
                <div class="input-wrapper">
                    <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="John Doe"></asp:TextBox>
                    <i class="fas fa-user input-icon"></i>
                </div>
            </div>

            <div class="input-group">
                <label class="label">Email Address</label>
                <div class="input-wrapper">
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="name@example.com" TextMode="Email"></asp:TextBox>
                    <i class="fas fa-envelope input-icon"></i>
                </div>
            </div>

            <div class="input-group">
                <label class="label">Password</label>
                <div class="input-wrapper">
                    <asp:TextBox ID="txtPass" runat="server" CssClass="form-control" placeholder="Create password" TextMode="Password"></asp:TextBox>
                    <i class="fas fa-lock input-icon"></i>
                </div>
            </div>

            <asp:Button ID="btnSignup" runat="server" Text="Create Account" CssClass="btn-submit" OnClick="btnSignup_Click" />

            <span class="footer-link">
                Already have an account? <a href="login.aspx">Log In</a>
            </span>
        </div>
    </form>
</body>
</html>
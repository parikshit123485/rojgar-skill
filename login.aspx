<%@ Page Language="C#" AutoEventWireup="true" CodeFile="login.aspx.cs" Inherits="login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Login - JoBDhundo</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root { 
            --bg-dark: #0a0a15; 
            --neon-purple: #A855F7; 
            --neon-blue: #60A5FA; 
            --brand-gradient: linear-gradient(135deg, #8B5CF6 0%, #C084FC 100%); 
            --text-muted: #94A3B8; 
        }

        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Outfit', sans-serif; }

        html, body {
            width: 100%;
            height: 100%;
            /* Scroll prevent karne ke liye zaroori */
            overflow-x: hidden; 
            background-color: var(--bg-dark);
        }

        /* Full Screen Wrapper taaki shapes bahar na nikle */
        .page-wrapper {
            position: relative;
            width: 100%;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
            overflow: hidden; /* Ye side scroll rokega */
            background-image: radial-gradient(circle at 10% 20%, rgba(139, 92, 246, 0.15), transparent 40%), 
                              radial-gradient(circle at 90% 80%, rgba(96, 165, 250, 0.1), transparent 40%);
        }

        .shape { position: absolute; border-radius: 50%; filter: blur(80px); z-index: 0; pointer-events: none; }
        .shape-1 { width: 400px; height: 400px; background: rgba(168, 85, 247, 0.15); top: -100px; left: -100px; }
        .shape-2 { width: 350px; height: 350px; background: rgba(96, 165, 250, 0.15); bottom: -50px; right: -100px; }

        .login-card { 
            width: 100%; 
            max-width: 420px; 
            background: rgba(20, 20, 35, 0.6); 
            backdrop-filter: blur(25px); 
            border: 1px solid rgba(255, 255, 255, 0.1); 
            border-radius: 28px; 
            padding: 40px; 
            box-shadow: 0 25px 50px rgba(0,0,0,0.6); 
            text-align: center; 
            position: relative; 
            z-index: 10;
        }

        .login-card::before { 
            content: ''; position: absolute; top: 0; left: 0; width: 100%; height: 4px; 
            background: linear-gradient(90deg, var(--neon-purple), var(--neon-blue)); 
            border-radius: 28px 28px 0 0;
        }

        .logo-text { font-size: 2.2rem; font-weight: 800; color: white; letter-spacing: -1px; margin-bottom: 5px; }
        .logo-text span { background: var(--brand-gradient); -webkit-background-clip: text; -webkit-text-fill-color: transparent; }
        
        .welcome-text { color: var(--text-muted); font-size: 0.95rem; margin-bottom: 35px; }

        .input-group { margin-bottom: 22px; text-align: left; }
        .label { display: block; font-size: 0.85rem; color: #94A3B8; margin-bottom: 8px; font-weight: 500; text-transform: uppercase; letter-spacing: 0.5px; }
        
        .input-wrapper { position: relative; }
        .input-icon { position: absolute; left: 18px; top: 50%; transform: translateY(-50%); color: #4b5563; transition: 0.3s; font-size: 1.1rem; }
        
        .form-control { 
            width: 100%; padding: 14px 15px 14px 50px; 
            background: rgba(10, 10, 20, 0.7); 
            border: 1px solid rgba(255,255,255,0.1); 
            border-radius: 14px; color: white; font-size: 1rem; 
            outline: none; transition: all 0.3s ease; 
        }

        .form-control:focus { 
            border-color: var(--neon-purple); 
            box-shadow: 0 0 20px rgba(139, 92, 246, 0.2); 
            background: rgba(10, 10, 20, 0.9); 
        }
        .form-control:focus + .input-icon { color: var(--neon-purple); }

        .btn-submit { 
            width: 100%; padding: 16px; margin-top: 15px; 
            background: var(--brand-gradient); border: none; 
            border-radius: 50px; color: white; font-weight: 800; 
            font-size: 1.05rem; cursor: pointer; transition: 0.4s; 
            box-shadow: 0 10px 25px rgba(139, 92, 246, 0.4); 
            text-transform: uppercase; letter-spacing: 1px;
        }

        .btn-submit:hover { transform: translateY(-3px); box-shadow: 0 15px 35px rgba(139, 92, 246, 0.6); }

        .options { display: flex; justify-content: space-between; align-items: center; font-size: 0.85rem; margin: 15px 0 25px; color: #94A3B8; }
        .options a { color: var(--neon-blue); text-decoration: none; font-weight: 500; }
        .options a:hover { text-decoration: underline; }

        .footer-link { margin-top: 30px; display: block; font-size: 0.9rem; color: #64748B; }
        .footer-link a { color: var(--neon-purple); text-decoration: none; font-weight: 700; }
        .footer-link a:hover { text-decoration: underline; }

        .back-home { position: fixed; top: 30px; left: 30px; color: #94A3B8; text-decoration: none; font-size: 0.9rem; display: flex; align-items: center; gap: 8px; transition: 0.3s; z-index: 100; }
        .back-home:hover { color: white; transform: translateX(-5px); }

        /* Responsive */
        @media (max-width: 480px) {
            .login-card { padding: 30px 20px; }
            .back-home { top: 15px; left: 15px; }
        }
    </style>
</head>
<body>
    <div class="page-wrapper">
        <div class="shape shape-1"></div>
        <div class="shape shape-2"></div>

        <a href="index.aspx" class="back-home"><i class="fas fa-arrow-left"></i> Back to Home</a>

        <form id="form1" runat="server">
            <div class="login-card">
                <div class="logo-area">
                    <div class="logo-text">JoB<span>Dhundo</span></div>
                </div>
                <p class="welcome-text">Login to access your dashboard.</p>

                <asp:Label ID="lblMsg" runat="server" style="display:block; margin-bottom:15px; font-size:0.9rem; font-weight:600;"></asp:Label>

                <div class="input-group">
                    <label class="label">Email Address</label>
                    <div class="input-wrapper">
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="name@domain.com" TextMode="Email"></asp:TextBox>
                        <i class="fas fa-envelope input-icon"></i>
                    </div>
                </div>

                <div class="input-group">
                    <label class="label">Password</label>
                    <div class="input-wrapper">
                        <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" placeholder="••••••••" TextMode="Password"></asp:TextBox>
                        <i class="fas fa-lock input-icon"></i>
                    </div>
                </div>

                <div class="options">
                    <label style="cursor:pointer; display:flex; align-items:center; gap:8px;">
                        <asp:CheckBox ID="chkRemember" runat="server" /> Remember me
                    </label>
                    <a href="forgot.aspx">Forgot Password?</a>
                </div>

                <asp:Button ID="btnLogin" runat="server" Text="Log In" CssClass="btn-submit" OnClick="btnLogin_Click" />

                <span class="footer-link">
                    New to JoBDhundo? <a href="signup.aspx">Create Account</a>
                </span>
            </div>
        </form>
    </div>
</body>
</html>
<%@ Page Title="Page Not Found" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="error404.aspx.cs" Inherits="error404" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        /* --- Layout --- */
        .error-container {
            min-height: 70vh; /* Takes up most of the screen */
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            text-align: center;
            padding: 40px 20px;
            position: relative;
            overflow: hidden;
        }

        /* --- Background Glow --- */
        .glow-bg {
            position: absolute;
            width: 600px; height: 600px;
            background: radial-gradient(circle, rgba(168, 85, 247, 0.15) 0%, transparent 70%);
            top: 50%; left: 50%;
            transform: translate(-50%, -50%);
            z-index: -1;
        }

        /* --- 404 Text Styling --- */
        .error-code {
            font-size: 10rem;
            font-weight: 800;
            line-height: 1;
            margin: 0;
            color: transparent;
            -webkit-text-stroke: 2px rgba(255,255,255,0.2);
            position: relative;
        }

        /* Neon Overlay on Text */
        .error-code::before {
            content: '404';
            position: absolute; left: 0; top: 0; width: 100%; height: 100%;
            color: white;
            text-shadow: 
                0 0 10px var(--neon-purple),
                0 0 20px var(--neon-purple),
                0 0 40px var(--neon-blue);
            mask-image: linear-gradient(to bottom, black 50%, transparent 50%);
            -webkit-mask-image: linear-gradient(to bottom, black 50%, transparent 50%);
            opacity: 0.8;
        }

        .error-icon {
            font-size: 5rem;
            color: var(--neon-blue);
            margin-bottom: 20px;
            animation: float 3s ease-in-out infinite;
        }

        .error-msg {
            font-size: 2rem;
            font-weight: 700;
            color: white;
            margin-bottom: 10px;
        }
        .error-desc {
            color: var(--text-muted);
            font-size: 1.1rem;
            max-width: 500px;
            margin: 0 auto 30px;
        }

        /* --- Action Buttons --- */
        .btn-home {
            background: var(--brand-gradient);
            color: white;
            padding: 12px 35px;
            border-radius: 50px;
            text-decoration: none;
            font-weight: bold;
            font-size: 1rem;
            box-shadow: 0 5px 20px rgba(139, 92, 246, 0.4);
            transition: 0.3s;
            display: inline-block;
        }
        .btn-home:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 30px rgba(139, 92, 246, 0.6);
        }

        /* --- Search Bar Container --- */
        .search-wrapper {
            margin-top: 30px;
            background: rgba(255,255,255,0.05);
            border: 1px solid rgba(255,255,255,0.1);
            padding: 8px 8px 8px 20px;
            border-radius: 50px;
            display: flex;
            align-items: center;
            width: 100%;
            max-width: 400px;
            margin: 30px auto 0;
        }
        
        .search-input {
            background: transparent; border: none; color: white; width: 100%; outline: none; font-size: 1rem;
        }
        .btn-search-icon {
            width: 40px; height: 40px; border-radius: 50%;
            background: var(--neon-purple); border: none; color: white;
            cursor: pointer; display: flex; align-items: center; justify-content: center;
        }

        /* Animation */
        @keyframes float {
            0% { transform: translateY(0px) rotate(0deg); }
            50% { transform: translateY(-20px) rotate(5deg); }
            100% { transform: translateY(0px) rotate(0deg); }
        }

        /* Responsive */
        @media (max-width: 600px) {
            .error-code { font-size: 6rem; }
            .error-msg { font-size: 1.5rem; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    
    <div class="error-container">
        
        <div class="glow-bg"></div>

        <div class="error-icon">
            <i class="fas fa-user-astronaut"></i>
        </div>

        <h1 class="error-code">404</h1>
        
        <h2 class="error-msg">Lost in Space?</h2>
        <p class="error-desc">
            The page you are looking for doesn't exist or has been moved. 
            Maybe try searching for a job instead?
        </p>

        <a href="Default.aspx" class="btn-home">Back to Home</a>

        <div class="search-wrapper">
            <asp:TextBox ID="txtSearch" runat="server" CssClass="search-input" placeholder="Search for jobs..."></asp:TextBox>
            <button class="btn-search-icon"><i class="fas fa-search"></i></button>
        </div>

    </div>

</asp:Content>
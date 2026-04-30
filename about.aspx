<%@ Page Title="About Us" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="about.aspx.cs" Inherits="about" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        /* --- Breadcrumbs (Purple Highlight) --- */
        .breadcrumb-nav { margin-bottom: 30px; font-size: 14px; color: #aaa; }
        .breadcrumb-list { list-style: none; padding: 0; margin: 0; display: flex; align-items: center; }
        .breadcrumb-item { display: inline-flex; align-items: center; }
        
        .breadcrumb-item a { text-decoration: none; color: #ccc; transition: color 0.2s; font-weight: 500; }
        .breadcrumb-item a:hover { color: white; text-decoration: underline; }
        
        .breadcrumb-separator { margin: 0 10px; color: #666; font-size: 12px; }
        
        /* Purple Active State */
        .breadcrumb-item.active span { color: var(--neon-purple); font-weight: 700; text-shadow: 0 0 10px rgba(168, 85, 247, 0.4); }
        /* ------------------------------- */

        /* --- Layout --- */
        .about-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }

        /* --- Hero Section --- */
        .about-hero {
            text-align: center;
            padding: 60px 20px;
            background: radial-gradient(circle at center, rgba(168, 85, 247, 0.15), transparent 70%);
            margin-bottom: 50px;
        }

        .hero-badge {
            background: rgba(255,255,255,0.1);
            color: var(--neon-purple);
            border: 1px solid var(--neon-purple);
            padding: 5px 15px;
            border-radius: 20px;
            font-size: 0.85rem;
            display: inline-block;
            margin-bottom: 15px;
        }

        .hero-title {
            font-size: 3.5rem;
            font-weight: 800;
            color: white;
            margin-bottom: 20px;
            line-height: 1.2;
        }
        .hero-title span {
            background: var(--brand-gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .hero-desc {
            font-size: 1.1rem;
            color: var(--text-muted);
            max-width: 700px;
            margin: 0 auto;
            line-height: 1.6;
        }

        /* --- Stats Strip --- */
        .stats-strip {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            background: var(--glass-bg);
            border: 1px solid var(--glass-border);
            border-radius: 20px;
            padding: 30px;
            margin-bottom: 60px;
            text-align: center;
        }
        .stat-num { font-size: 2.5rem; font-weight: bold; color: white; display: block; }
        .stat-label { color: var(--text-muted); font-size: 0.9rem; letter-spacing: 1px; text-transform: uppercase; }

        /* --- Story Section (Split) --- */
        .story-section {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 50px;
            align-items: center;
            margin-bottom: 80px;
        }
        
        .story-img {
            width: 100%;
            border-radius: 20px;
            border: 1px solid var(--glass-border);
            box-shadow: 0 20px 40px rgba(0,0,0,0.5);
        }

        .story-content h2 { font-size: 2.2rem; color: white; margin-bottom: 20px; }
        .story-content p { color: #ccc; line-height: 1.7; margin-bottom: 15px; font-size: 1rem; }

        /* --- Values Grid --- */
        .values-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 25px;
            margin-bottom: 80px;
        }

        .value-card {
            background: rgba(255,255,255,0.02);
            border: 1px solid var(--glass-border);
            padding: 30px;
            border-radius: 16px;
            transition: 0.3s;
        }
        .value-card:hover { background: var(--glass-bg); border-color: var(--neon-purple); transform: translateY(-5px); }

        .value-icon {
            font-size: 2rem; color: var(--neon-purple); margin-bottom: 20px;
            background: rgba(168, 85, 247, 0.1); width: 60px; height: 60px;
            display: flex; align-items: center; justify-content: center;
            border-radius: 12px;
        }
        .value-title { font-size: 1.2rem; color: white; margin-bottom: 10px; font-weight: 600; }
        .value-desc { color: #888; line-height: 1.5; font-size: 0.9rem; }

        /* --- Team Section --- */
        .team-section { text-align: center; margin-bottom: 60px; }
        .team-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 30px;
            margin-top: 40px;
        }

        .team-card {
            background: var(--glass-bg);
            border: 1px solid var(--glass-border);
            border-radius: 16px;
            padding: 25px;
            transition: 0.3s;
        }
        .team-card:hover { border-color: var(--neon-blue); }

        .team-img {
            width: 100px; height: 100px; border-radius: 50%; object-fit: cover;
            border: 3px solid var(--neon-purple); margin-bottom: 15px;
        }
        .team-name { font-size: 1.1rem; color: white; margin: 0; font-weight: bold; }
        .team-role { color: var(--neon-blue); font-size: 0.85rem; margin-bottom: 15px; display: block; }
        .team-social a { color: #888; margin: 0 5px; transition: 0.3s; }
        .team-social a:hover { color: white; }

        /* Responsive */
        @media (max-width: 900px) {
            .story-section { grid-template-columns: 1fr; }
            .hero-title { font-size: 2.5rem; }
            .stats-strip { grid-template-columns: 1fr 1fr; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    
    <div class="about-container">
        
        <nav class="breadcrumb-nav">
            <ul class="breadcrumb-list">
                <li class="breadcrumb-item">
                    <a href="Default.aspx">Home</a>
                </li>
                <li class="breadcrumb-item">
                    <span class="breadcrumb-separator"><i class="fa fa-angle-right"></i></span>
                </li>
                <li class="breadcrumb-item active">
                    <span>About Us</span>
                </li>
            </ul>
        </nav>

        <div class="about-hero">
            <span class="hero-badge">Our Mission</span>
            <h1 class="hero-title">Revolutionizing the <br>way you <span>Find Work</span></h1>
            <p class="hero-desc">
                JoBDhundo isn't just a job portal; it's a career launchpad designed for the Gen-Z workforce. 
                We connect talent with opportunity using AI-driven matching and a skill-first approach.
            </p>
        </div>

        <div class="stats-strip">
            <div>
                <span class="stat-num">10k+</span>
                <span class="stat-label">Active Users</span>
            </div>
            <div>
                <span class="stat-num">500+</span>
                <span class="stat-label">Companies</span>
            </div>
            <div>
                <span class="stat-num">15k+</span>
                <span class="stat-label">Jobs Posted</span>
            </div>
            <div>
                <span class="stat-num">4.8</span>
                <span class="stat-label">App Rating</span>
            </div>
        </div>

        <div class="story-section">
            <div class="story-content">
                <h2>Why we started <span style="color:var(--neon-purple);">JoBDhundo</span>?</h2>
                <p>
                    The traditional hiring process is broken. Resumes get lost in black holes, and talented individuals 
                    are often overlooked because of keyword filters. We wanted to change that.
                </p>
                <p>
                    Founded in 2026, our goal was simple: <strong>Kill the boring resume.</strong> We focus on skills, 
                    projects, and real-world potential. Whether you are a self-taught developer or a design prodigy, 
                    JobDhundo gives you the stage you deserve.
                </p>
                <p>
                    We are building a future where hiring is transparent, fast, and fair.
                </p>
            </div>
            <div class="story-visual">
                <img src="https://images.unsplash.com/photo-1522202176988-66273c2fd55f?ixlib=rb-1.2.1&auto=format&fit=crop&w=1351&q=80" alt="Our Team" class="story-img" />
            </div>
        </div>

        <div class="team-section">
            <h2 style="font-size:2.5rem; color:white; margin-bottom:10px;">Our Core Values</h2>
            <p style="color:#888;">What drives us every single day.</p>
        </div>

        <div class="values-grid">
            <div class="value-card">
                <div class="value-icon"><i class="fas fa-bolt"></i></div>
                <h3 class="value-title">Speed First</h3>
                <p class="value-desc">No more waiting weeks for a reply. Our AI speeds up the screening process so you get hired faster.</p>
            </div>
            <div class="value-card">
                <div class="value-icon"><i class="fas fa-user-shield"></i></div>
                <h3 class="value-title">Privacy Focused</h3>
                <p class="value-desc">Your data is yours. We never sell your personal information to third-party advertisers.</p>
            </div>
            <div class="value-card">
                <div class="value-icon"><i class="fas fa-rocket"></i></div>
                <h3 class="value-title">Innovation</h3>
                <p class="value-desc">We are constantly evolving. From Video Resumes to AI Interviews, we bring the future to you.</p>
            </div>
        </div>

        <div class="team-section">
            <h2 style="font-size:2.5rem; color:white; margin-bottom:10px;">Meet The Makers</h2>
            <p style="color:#888;">The brains behind the code.</p>

            <div class="team-grid">
                <div class="team-card">
                    <img src="https://i.pravatar.cc/150?img=68" class="team-img" />
                    <h4 class="team-name">Arjun Mehta</h4>
                    <span class="team-role">Founder & CEO</span>
                    <div class="team-social">
                        <a href="#"><i class="fab fa-linkedin"></i></a>
                        <a href="#"><i class="fab fa-twitter"></i></a>
                    </div>
                </div>

                <div class="team-card">
                    <img src="https://i.pravatar.cc/150?img=44" class="team-img" />
                    <h4 class="team-name">Priya Singh</h4>
                    <span class="team-role">Head of Product</span>
                    <div class="team-social">
                        <a href="#"><i class="fab fa-linkedin"></i></a>
                        <a href="#"><i class="fab fa-twitter"></i></a>
                    </div>
                </div>

                <div class="team-card">
                    <img src="https://i.pravatar.cc/150?img=12" class="team-img" />
                    <h4 class="team-name">Rohan Das</h4>
                    <span class="team-role">Lead Developer</span>
                    <div class="team-social">
                        <a href="#"><i class="fab fa-linkedin"></i></a>
                        <a href="#"><i class="fab fa-github"></i></a>
                    </div>
                </div>

                <div class="team-card">
                    <img src="https://i.pravatar.cc/150?img=32" class="team-img" />
                    <h4 class="team-name">Sara Ali</h4>
                    <span class="team-role">UI/UX Designer</span>
                    <div class="team-social">
                        <a href="#"><i class="fab fa-linkedin"></i></a>
                        <a href="#"><i class="fab fa-dribbble"></i></a>
                    </div>
                </div>
            </div>
        </div>

    </div>

</asp:Content>
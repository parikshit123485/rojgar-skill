<%@ Page Title="My Dashboard" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="dashboard.aspx.cs" Inherits="dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        /* --- Breadcrumbs Styles (Added) --- */
        .breadcrumb-nav { margin-bottom: 20px; font-size: 14px; color: #aaa; }
        .breadcrumb-list { list-style: none; padding: 0; margin: 0; display: flex; align-items: center; }
        .breadcrumb-item { display: inline-flex; align-items: center; }
        
        /* Purple Links */
        .breadcrumb-item a { text-decoration: none; color: var(--neon-purple); transition: color 0.2s; font-weight: 600; }
        .breadcrumb-item a:hover { color: #d8b4fe; text-decoration: underline; }
        
        .breadcrumb-separator { margin: 0 10px; color: #666; font-size: 12px; }
        .breadcrumb-item.active { color: #ccc; cursor: default; font-weight: 500; }
        /* ------------------------------- */

        /* --- Dashboard Layout --- */
        .dash-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }

        .welcome-header {
            margin-bottom: 30px;
            display: flex;
            justify-content: space-between;
            align-items: end;
        }

        .welcome-text h2 { font-size: 2rem; color: white; margin-bottom: 5px; }
        .welcome-text p { color: var(--text-muted); }

        /* --- Stats Grid --- */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .stat-card {
            background: var(--glass-bg);
            border: 1px solid var(--glass-border);
            padding: 25px;
            border-radius: 16px;
            display: flex;
            align-items: center;
            gap: 20px;
            transition: 0.3s;
            position: relative;
            overflow: hidden;
        }

        .stat-card:hover { transform: translateY(-5px); border-color: var(--neon-purple); }

        .stat-icon {
            width: 60px; height: 60px;
            border-radius: 50%;
            display: flex; align-items: center; justify-content: center;
            font-size: 1.5rem;
            background: rgba(255,255,255,0.05);
        }

        .stat-info h3 { font-size: 2rem; color: white; line-height: 1; margin-bottom: 5px; }
        .stat-info p { color: var(--text-muted); font-size: 0.9rem; margin: 0; }

        /* --- Split Layout (Table & Sidebar) --- */
        .dash-split {
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 25px;
        }

        /* Common Card Style */
        .dash-card {
            background: #0f1020;
            border: 1px solid var(--glass-border);
            border-radius: 16px;
            padding: 25px;
            margin-bottom: 25px;
        }
        .card-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
        .card-header h4 { color: white; font-size: 1.2rem; }
        .card-header a { color: var(--neon-blue); font-size: 0.9rem; text-decoration: none; }

        /* --- Application Table --- */
        .app-table { width: 100%; border-collapse: collapse; }
        .app-table th { text-align: left; color: var(--text-muted); font-weight: 500; padding-bottom: 15px; font-size: 0.9rem; }
        .app-table td { padding: 15px 0; border-bottom: 1px solid rgba(255,255,255,0.05); color: white; vertical-align: middle; }
        .app-table tr:last-child td { border-bottom: none; }
        
        .company-flex { display: flex; align-items: center; gap: 12px; }
        .company-img { width: 40px; height: 40px; border-radius: 8px; background: #222; display: flex; align-items: center; justify-content: center; font-weight: bold; color: white; }

        /* Status Badges */
        .status-badge { padding: 5px 12px; border-radius: 20px; font-size: 0.8rem; font-weight: 600; }
        .status-pending { background: rgba(255, 193, 7, 0.15); color: #FFC107; border: 1px solid rgba(255, 193, 7, 0.3); }
        .status-interview { background: rgba(96, 165, 250, 0.15); color: #60A5FA; border: 1px solid rgba(96, 165, 250, 0.3); }
        .status-rejected { background: rgba(239, 68, 68, 0.15); color: #EF4444; border: 1px solid rgba(239, 68, 68, 0.3); }
        .status-offer { background: rgba(74, 222, 128, 0.15); color: #4ade80; border: 1px solid rgba(74, 222, 128, 0.3); }

        /* --- Profile Completion Widget --- */
        .profile-widget { text-align: center; padding: 30px; }
        .progress-circle {
            width: 120px; height: 120px;
            border-radius: 50%;
            background: conic-gradient(var(--neon-purple) 85%, rgba(255,255,255,0.1) 0);
            margin: 0 auto 20px;
            display: flex; align-items: center; justify-content: center;
            position: relative;
        }
        .progress-circle::before {
            content: '85%';
            width: 100px; height: 100px;
            background: #0f1020;
            border-radius: 50%;
            display: flex; align-items: center; justify-content: center;
            font-size: 1.5rem; font-weight: bold; color: white;
            position: absolute;
        }
        .btn-complete { width: 100%; padding: 10px; background: rgba(255,255,255,0.1); border: 1px solid var(--glass-border); color: white; border-radius: 8px; cursor: pointer; margin-top: 15px; transition:0.3s; }
        .btn-complete:hover { background: var(--neon-purple); border-color: var(--neon-purple); }

        /* --- Interview List --- */
        .interview-item {
            display: flex; gap: 15px; margin-bottom: 20px;
            background: rgba(255,255,255,0.02); padding: 12px; border-radius: 10px;
        }
        .date-box {
            background: rgba(168, 85, 247, 0.1);
            color: var(--neon-purple);
            padding: 5px 12px;
            border-radius: 8px;
            text-align: center;
            display: flex; flex-direction: column; justify-content: center;
            min-width: 60px;
        }
        .date-day { font-size: 1.2rem; font-weight: bold; display: block; }
        .date-month { font-size: 0.8rem; text-transform: uppercase; }

        /* Responsive */
        @media (max-width: 900px) {
            .dash-split { grid-template-columns: 1fr; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    
    <div class="dash-container">
        
        <nav class="breadcrumb-nav">
            <ul class="breadcrumb-list">
                <li class="breadcrumb-item">
                    <a href="Default.aspx">Home</a>
                </li>
                <li class="breadcrumb-item">
                    <span class="breadcrumb-separator"><i class="fa fa-angle-right"></i></span>
                </li>
                <li class="breadcrumb-item">
                    <a href="#">Candidates</a>
                </li>
                <li class="breadcrumb-item">
                    <span class="breadcrumb-separator"><i class="fa fa-angle-right"></i></span>
                </li>
                <li class="breadcrumb-item active">
                    <span>Dashboard</span>
                </li>
            </ul>
        </nav>

        <div class="welcome-header">
            <div class="welcome-text">
                <h2>Welcome back, <span style="background:var(--brand-gradient); -webkit-background-clip:text; -webkit-text-fill-color:transparent;">Rahul</span>! 👋</h2>
                <p>You have <strong>2 interviews</strong> scheduled this week. Good luck!</p>
            </div>
            <a href="SearchJobs.aspx" class="btn-signup" style="background:var(--neon-purple); border:none; color:white; padding:12px 30px;">Find New Jobs</a>
        </div>

        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon" style="color:#60A5FA; background:rgba(96, 165, 250, 0.1);">
                    <i class="fas fa-paper-plane"></i>
                </div>
                <div class="stat-info">
                    <h3>42</h3>
                    <p>Total Applied</p>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-icon" style="color:#F472B6; background:rgba(244, 114, 182, 0.1);">
                    <i class="fas fa-heart"></i>
                </div>
                <div class="stat-info">
                    <h3>15</h3>
                    <p>Saved Jobs</p>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-icon" style="color:#A855F7; background:rgba(168, 85, 247, 0.1);">
                    <i class="fas fa-video"></i>
                </div>
                <div class="stat-info">
                    <h3>08</h3>
                    <p>Interviews</p>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-icon" style="color:#4ADE80; background:rgba(74, 222, 128, 0.1);">
                    <i class="fas fa-eye"></i>
                </div>
                <div class="stat-info">
                    <h3>128</h3>
                    <p>Profile Views</p>
                </div>
            </div>
        </div>

        <div class="dash-split">
            
            <div class="left-col">
                <div class="dash-card">
                    <div class="card-header">
                        <h4>Recent Applications</h4>
                        <a href="#">View All</a>
                    </div>
                    
                    <table class="app-table">
                        <thead>
                            <tr>
                                <th>Company</th>
                                <th>Role</th>
                                <th>Date Applied</th>
                                <th>Status</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>
                                    <div class="company-flex">
                                        <div class="company-img" style="background:#0078D4;">M</div>
                                        <span>Microsoft</span>
                                    </div>
                                </td>
                                <td>SDE - II</td>
                                <td>24 Jan 2026</td>
                                <td><span class="status-badge status-interview">Interview</span></td>
                                <td><i class="fas fa-ellipsis-h" style="color:#666; cursor:pointer;"></i></td>
                            </tr>
                            
                            <tr>
                                <td>
                                    <div class="company-flex">
                                        <div class="company-img" style="background:#CB202D;">Z</div>
                                        <span>Zomato</span>
                                    </div>
                                </td>
                                <td>Product Manager</td>
                                <td>22 Jan 2026</td>
                                <td><span class="status-badge status-pending">In Review</span></td>
                                <td><i class="fas fa-ellipsis-h" style="color:#666; cursor:pointer;"></i></td>
                            </tr>

                            <tr>
                                <td>
                                    <div class="company-flex">
                                        <div class="company-img" style="background:#111;">C</div>
                                        <span>CRED</span>
                                    </div>
                                </td>
                                <td>Frontend Dev</td>
                                <td>18 Jan 2026</td>
                                <td><span class="status-badge status-rejected">Rejected</span></td>
                                <td><i class="fas fa-ellipsis-h" style="color:#666; cursor:pointer;"></i></td>
                            </tr>

                            <tr>
                                <td>
                                    <div class="company-flex">
                                        <div class="company-img" style="background:#0F9D58;">G</div>
                                        <span>Google</span>
                                    </div>
                                </td>
                                <td>Cloud Engineer</td>
                                <td>15 Jan 2026</td>
                                <td><span class="status-badge status-offer">Offer Rec.</span></td>
                                <td><i class="fas fa-ellipsis-h" style="color:#666; cursor:pointer;"></i></td>
                            </tr>
                        </tbody>
                    </table>
                </div>

                <div class="dash-card">
                    <div class="card-header">
                        <h4>Recommended For You</h4>
                        <a href="SearchJobs.aspx">Explore</a>
                    </div>
                    <p style="color:#888; font-size:0.9rem;">Based on your skills: <strong>React, C#, AWS</strong></p>
                    
                    <div style="display:grid; grid-template-columns:1fr 1fr; gap:15px; margin-top:15px;">
                        <div style="background:rgba(255,255,255,0.03); padding:15px; border-radius:10px; border:1px solid rgba(255,255,255,0.05);">
                            <div style="display:flex; justify-content:space-between; margin-bottom:10px;">
                                <span style="font-weight:bold; color:white;">Senior React Dev</span>
                                <span style="color:#4ade80;">₹20LPA</span>
                            </div>
                            <div style="font-size:0.8rem; color:#888;">Uber • Bangalore</div>
                        </div>
                        <div style="background:rgba(255,255,255,0.03); padding:15px; border-radius:10px; border:1px solid rgba(255,255,255,0.05);">
                            <div style="display:flex; justify-content:space-between; margin-bottom:10px;">
                                <span style="font-weight:bold; color:white;">.NET Architect</span>
                                <span style="color:#4ade80;">₹35LPA</span>
                            </div>
                            <div style="font-size:0.8rem; color:#888;">Infosys • Pune</div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="right-col">
                
                <div class="dash-card profile-widget">
                    <h4 style="color:white; margin-bottom:20px;">Profile Strength</h4>
                    <div class="progress-circle"></div>
                    <p style="color:#aaa; font-size:0.9rem;">Your profile is looking great! Add a <strong>Video Resume</strong> to reach 100%.</p>
                    <button class="btn-complete">Update Profile</button>
                </div>

                <div class="dash-card">
                    <div class="card-header">
                        <h4>Upcoming</h4>
                        <i class="far fa-calendar-alt" style="color:#888;"></i>
                    </div>

                    <div class="interview-item">
                        <div class="date-box">
                            <span class="date-day">27</span>
                            <span class="date-month">Jan</span>
                        </div>
                        <div>
                            <h5 style="color:white; margin:0 0 5px 0;">Microsoft</h5>
                            <p style="color:#888; font-size:0.8rem; margin:0;">Technical Round • 2:00 PM</p>
                            <a href="#" style="font-size:0.7rem; color:var(--neon-blue);">Join Link</a>
                        </div>
                    </div>

                    <div class="interview-item">
                        <div class="date-box" style="background:rgba(96, 165, 250, 0.1); color:#60A5FA;">
                            <span class="date-day">30</span>
                            <span class="date-month">Jan</span>
                        </div>
                        <div>
                            <h5 style="color:white; margin:0 0 5px 0;">Google</h5>
                            <p style="color:#888; font-size:0.8rem; margin:0;">HR Discussion • 11:00 AM</p>
                            <a href="#" style="font-size:0.7rem; color:var(--neon-blue);">View Details</a>
                        </div>
                    </div>

                </div>

                <div class="dash-card" style="background:linear-gradient(135deg, rgba(168, 85, 247, 0.1), transparent);">
                    <div style="display:flex; gap:15px; align-items:center;">
                        <i class="fas fa-file-pdf" style="font-size:2rem; color:#f87171;"></i>
                        <div>
                            <h5 style="color:white; margin:0;">parikshit_CV_Final.pdf</h5>
                            <p style="font-size:0.7rem; color:#aaa; margin:0;">Last updated: 2 days ago</p>
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </div>

</asp:Content>
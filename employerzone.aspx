<%@ Page Title="Hiring Zone" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="employerzone.aspx.cs" Inherits="employerzone" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        /* --- Breadcrumbs (Purple Highlight) --- */
        .breadcrumb-nav { margin-bottom: 25px; font-size: 14px; color: #aaa; }
        .breadcrumb-list { list-style: none; padding: 0; margin: 0; display: flex; align-items: center; }
        .breadcrumb-item { display: inline-flex; align-items: center; }
        
        .breadcrumb-item a { text-decoration: none; color: #ccc; transition: color 0.2s; font-weight: 500; }
        .breadcrumb-item a:hover { color: white; text-decoration: underline; }
        
        .breadcrumb-separator { margin: 0 10px; color: #666; font-size: 12px; }
        
        /* Active Purple */
        .breadcrumb-item.active span { color: var(--neon-purple); font-weight: 700; text-shadow: 0 0 10px rgba(168, 85, 247, 0.4); }
        /* ------------------------------- */

        /* --- Layout --- */
        .emp-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }

        .zone-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-end;
            margin-bottom: 30px;
            border-bottom: 1px solid rgba(255,255,255,0.05);
            padding-bottom: 20px;
        }
        .header-title h2 { font-size: 2rem; color: white; margin: 0 0 5px 0; }
        .header-title p { color: var(--text-muted); }

        .btn-post-new {
            background: var(--neon-purple);
            color: white;
            padding: 10px 25px;
            border-radius: 50px;
            text-decoration: none;
            font-weight: bold;
            display: flex; align-items: center; gap: 8px;
            box-shadow: 0 5px 15px rgba(168, 85, 247, 0.4);
            transition: 0.3s;
        }
        .btn-post-new:hover { background: #9333ea; transform: translateY(-3px); }

        /* --- Stats Grid --- */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .stat-card {
            background: var(--glass-bg);
            border: 1px solid var(--glass-border);
            border-radius: 16px;
            padding: 20px;
            display: flex; align-items: center; gap: 15px;
            transition: 0.3s;
        }
        .stat-card:hover { border-color: var(--neon-purple); transform: translateY(-5px); }
        
        .stat-icon {
            width: 50px; height: 50px; border-radius: 12px;
            display: flex; align-items: center; justify-content: center; font-size: 1.5rem;
        }
        .stat-text h3 { font-size: 1.8rem; color: white; margin: 0; line-height: 1; }
        .stat-text p { font-size: 0.9rem; color: #888; margin: 5px 0 0 0; }

        /* --- Main Content Grid --- */
        .zone-grid {
            display: grid;
            grid-template-columns: 2.5fr 1fr;
            gap: 25px;
        }

        /* --- Card Styles --- */
        .zone-card {
            background: #0f1020;
            border: 1px solid var(--glass-border);
            border-radius: 16px;
            padding: 25px;
            margin-bottom: 25px;
        }
        .card-header {
            display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px;
        }
        .card-title { color: white; font-size: 1.2rem; margin: 0; }
        .view-link { color: var(--neon-blue); font-size: 0.9rem; text-decoration: none; }

        /* --- Jobs Table --- */
        .jobs-table { width: 100%; border-collapse: collapse; }
        .jobs-table th { text-align: left; color: #888; font-size: 0.85rem; padding-bottom: 15px; border-bottom: 1px solid rgba(255,255,255,0.05); }
        .jobs-table td { padding: 15px 0; color: white; border-bottom: 1px solid rgba(255,255,255,0.05); vertical-align: middle; }
        .jobs-table tr:last-child td { border-bottom: none; }

        .job-title-cell h5 { margin: 0; font-size: 1rem; color: white; }
        .job-title-cell span { font-size: 0.8rem; color: #666; }
        
        .applicant-badge {
            background: rgba(255,255,255,0.1); padding: 5px 12px; border-radius: 20px; font-size: 0.85rem;
            display: inline-flex; align-items: center; gap: 5px;
        }
        .status-active { color: var(--neon-green); font-size: 0.8rem; font-weight: bold; }
        .status-closed { color: #ef4444; font-size: 0.8rem; font-weight: bold; }

        .action-btn { background: transparent; border: none; color: #888; cursor: pointer; transition: 0.2s; }
        .action-btn:hover { color: white; }

        /* --- Recent Candidates List --- */
        .candidate-item {
            display: flex; align-items: center; gap: 15px;
            padding: 15px 0; border-bottom: 1px dashed rgba(255,255,255,0.1);
        }
        .candidate-item:last-child { border-bottom: none; }
        
        .cand-img { width: 40px; height: 40px; border-radius: 50%; object-fit: cover; background: #333; }
        .cand-info h5 { margin: 0; color: white; font-size: 0.95rem; }
        .cand-info p { margin: 3px 0 0 0; color: #888; font-size: 0.8rem; }
        .cand-actions { margin-left: auto; display: flex; gap: 10px; }
        
        .btn-icon-sm {
            width: 30px; height: 30px; border-radius: 50%; border: 1px solid var(--glass-border);
            display: flex; align-items: center; justify-content: center; color: #ccc; cursor: pointer; transition: 0.3s;
        }
        .btn-icon-sm:hover { border-color: var(--neon-purple); color: var(--neon-purple); background: rgba(168, 85, 247, 0.1); }

        /* --- Sidebar Widgets --- */
        .upgrade-card {
            background: linear-gradient(135deg, rgba(96, 165, 250, 0.1), transparent);
            border: 1px solid rgba(96, 165, 250, 0.3);
            border-radius: 12px; padding: 20px; text-align: center;
        }

        /* Responsive */
        @media (max-width: 900px) {
            .zone-grid { grid-template-columns: 1fr; }
            .zone-header { flex-direction: column; align-items: flex-start; gap: 15px; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    
    <div class="emp-container">
        
        <nav class="breadcrumb-nav">
            <ul class="breadcrumb-list">
                <li class="breadcrumb-item">
                    <a href="Default.aspx">Home</a>
                </li>
                <li class="breadcrumb-item">
                    <span class="breadcrumb-separator"><i class="fa fa-angle-right"></i></span>
                </li>
                <li class="breadcrumb-item">
                    <a href="#">Employers</a>
                </li>
                <li class="breadcrumb-item">
                    <span class="breadcrumb-separator"><i class="fa fa-angle-right"></i></span>
                </li>
                <li class="breadcrumb-item active">
                    <span>Hiring Zone</span>
                </li>
            </ul>
        </nav>

        <div class="zone-header">
            <div class="header-title">
                <h2>Hiring <span style="color:var(--neon-purple);">Dashboard</span></h2>
                <p>Manage your job postings and track candidate applications.</p>
            </div>
            <a href="PostJob.aspx" class="btn-post-new"><i class="fas fa-plus"></i> Post New Job</a>
        </div>

        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon" style="background:rgba(96, 165, 250, 0.1); color:#60A5FA;">
                    <i class="fas fa-briefcase"></i>
                </div>
                <div class="stat-text">
                    <h3>05</h3>
                    <p>Active Jobs</p>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon" style="background:rgba(168, 85, 247, 0.1); color:#A855F7;">
                    <i class="fas fa-users"></i>
                </div>
                <div class="stat-text">
                    <h3>142</h3>
                    <p>Total Applicants</p>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon" style="background:rgba(74, 222, 128, 0.1); color:#4ade80;">
                    <i class="fas fa-check-circle"></i>
                </div>
                <div class="stat-text">
                    <h3>18</h3>
                    <p>Shortlisted</p>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon" style="background:rgba(255, 193, 7, 0.1); color:#FFC107;">
                    <i class="fas fa-eye"></i>
                </div>
                <div class="stat-text">
                    <h3>2.1k</h3>
                    <p>Job Views</p>
                </div>
            </div>
        </div>

        <div class="zone-grid">
            
            <div class="main-content">
                
                <div class="zone-card">
                    <div class="card-header">
                        <h3 class="card-title">Recent Job Postings</h3>
                        <a href="#" class="view-link">View All</a>
                    </div>
                    
                    <table class="jobs-table">
                        <thead>
                            <tr>
                                <th>JOB TITLE</th>
                                <th>POSTED ON</th>
                                <th>APPLICANTS</th>
                                <th>STATUS</th>
                                <th>ACTION</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td class="job-title-cell">
                                    <h5>Senior React Developer</h5>
                                    <span>Bangalore • Full Time</span>
                                </td>
                                <td>24 Jan 2026</td>
                                <td>
                                    <div class="applicant-badge">
                                        <i class="fas fa-user"></i> 45
                                    </div>
                                </td>
                                <td><span class="status-active">Active</span></td>
                                <td>
                                    <button class="action-btn" title="Edit"><i class="fas fa-pen"></i></button>
                                    <button class="action-btn" title="Close"><i class="fas fa-times"></i></button>
                                </td>
                            </tr>

                            <tr>
                                <td class="job-title-cell">
                                    <h5>UX/UI Designer</h5>
                                    <span>Remote • Contract</span>
                                </td>
                                <td>20 Jan 2026</td>
                                <td>
                                    <div class="applicant-badge">
                                        <i class="fas fa-user"></i> 82
                                    </div>
                                </td>
                                <td><span class="status-active">Active</span></td>
                                <td>
                                    <button class="action-btn"><i class="fas fa-pen"></i></button>
                                    <button class="action-btn"><i class="fas fa-times"></i></button>
                                </td>
                            </tr>

                            <tr>
                                <td class="job-title-cell">
                                    <h5>Marketing Intern</h5>
                                    <span>Mumbai • Internship</span>
                                </td>
                                <td>10 Jan 2026</td>
                                <td>
                                    <div class="applicant-badge">
                                        <i class="fas fa-user"></i> 120
                                    </div>
                                </td>
                                <td><span class="status-closed">Closed</span></td>
                                <td>
                                    <button class="action-btn"><i class="fas fa-redo"></i></button>
                                    <button class="action-btn"><i class="fas fa-trash"></i></button>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>

                <div class="zone-card">
                    <div class="card-header">
                        <h3 class="card-title">Recent Applicants</h3>
                        <a href="#" class="view-link">Browse All</a>
                    </div>
                    
                    <div class="candidate-item">
                        <img src="https://i.pravatar.cc/100?img=3" alt="User" class="cand-img">
                        <div class="cand-info">
                            <h5>Amit Verma</h5>
                            <p>Applied for <strong>Senior React Developer</strong> • 2h ago</p>
                        </div>
                        <div class="cand-actions">
                            <div class="btn-icon-sm" title="View Profile"><i class="fas fa-eye"></i></div>
                            <div class="btn-icon-sm" title="Shortlist"><i class="fas fa-check"></i></div>
                        </div>
                    </div>

                    <div class="candidate-item">
                        <img src="https://i.pravatar.cc/100?img=5" alt="User" class="cand-img">
                        <div class="cand-info">
                            <h5>Sneha Kapoor</h5>
                            <p>Applied for <strong>UX/UI Designer</strong> • 5h ago</p>
                        </div>
                        <div class="cand-actions">
                            <div class="btn-icon-sm"><i class="fas fa-eye"></i></div>
                            <div class="btn-icon-sm"><i class="fas fa-check"></i></div>
                        </div>
                    </div>

                    <div class="candidate-item">
                        <img src="https://i.pravatar.cc/100?img=8" alt="User" class="cand-img">
                        <div class="cand-info">
                            <h5>Rohan Das</h5>
                            <p>Applied for <strong>Senior React Developer</strong> • 1d ago</p>
                        </div>
                        <div class="cand-actions">
                            <div class="btn-icon-sm"><i class="fas fa-eye"></i></div>
                            <div class="btn-icon-sm"><i class="fas fa-check"></i></div>
                        </div>
                    </div>

                </div>

            </div>

            <div class="sidebar">
                
                <div class="zone-card upgrade-card">
                    <h4 style="color:white; margin-bottom:10px;">Upgrade to Premium</h4>
                    <p style="color:#aaa; font-size:0.9rem; margin-bottom:20px;">Unlock unlimited job posts and AI candidate matching.</p>
                    <button style="width:100%; padding:10px; background:#3B82F6; color:white; border:none; border-radius:30px; font-weight:bold; cursor:pointer;">Upgrade Now</button>
                </div>

                <div class="zone-card">
                    <h4 style="color:white; margin-bottom:15px; font-size:1.1rem;">Talent Pipeline</h4>
                    <p style="color:#888; font-size:0.85rem;">Candidates you saved for later.</p>
                    
                    <div style="margin-top:15px; display:flex; gap:10px;">
                        <img src="https://i.pravatar.cc/100?img=12" style="width:35px; height:35px; border-radius:50%; border:2px solid #333;" title="John">
                        <img src="https://i.pravatar.cc/100?img=32" style="width:35px; height:35px; border-radius:50%; border:2px solid #333;" title="Sarah">
                        <img src="https://i.pravatar.cc/100?img=41" style="width:35px; height:35px; border-radius:50%; border:2px solid #333;" title="Mike">
                        <div style="width:35px; height:35px; border-radius:50%; background:#222; color:white; display:flex; align-items:center; justify-content:center; font-size:0.8rem;">+5</div>
                    </div>
                    <a href="#" style="display:block; margin-top:15px; color:var(--neon-purple); font-size:0.9rem; text-decoration:none;">View Pipeline <i class="fas fa-arrow-right"></i></a>
                </div>

            </div>

        </div>
    </div>

</asp:Content>
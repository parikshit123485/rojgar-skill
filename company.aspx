<%@ Page Title="Company Profile" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="company.aspx.cs" Inherits="company" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        /* --- Breadcrumbs (Purple Highlight) --- */
        .breadcrumb-nav { margin-bottom: 25px; font-size: 14px; color: #aaa; }
        .breadcrumb-list { list-style: none; padding: 0; margin: 0; display: flex; align-items: center; }
        .breadcrumb-item { display: inline-flex; align-items: center; }
        
        .breadcrumb-item a { text-decoration: none; color: #ccc; transition: color 0.2s; font-weight: 500; }
        .breadcrumb-item a:hover { color: white; text-decoration: underline; }
        
        .breadcrumb-separator { margin: 0 10px; color: #666; font-size: 12px; }
        
        /* Purple Active State */
        .breadcrumb-item.active span { color: var(--neon-purple); font-weight: 700; text-shadow: 0 0 10px rgba(168, 85, 247, 0.4); }
        /* ------------------------------- */

        /* --- Layout --- */
        .company-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }

        /* --- Header Section --- */
        .company-header-card {
            background: var(--glass-bg);
            border: 1px solid var(--glass-border);
            border-radius: 20px;
            overflow: hidden;
            margin-bottom: 30px;
        }

        .company-banner {
            height: 250px;
            width: 100%;
            background-image: url('https://images.unsplash.com/photo-1497366216548-37526070297c?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80');
            background-size: cover;
            background-position: center;
            position: relative;
        }
        .banner-overlay {
            position: absolute; top: 0; left: 0; width: 100%; height: 100%;
            background: linear-gradient(to bottom, transparent, rgba(10,10,21, 0.9));
        }

        .header-content {
            padding: 20px 30px 30px;
            position: relative;
            display: flex;
            justify-content: space-between;
            align-items: flex-end;
            flex-wrap: wrap;
        }

        .logo-box {
            width: 120px; height: 120px;
            background: white;
            border-radius: 15px;
            position: absolute;
            top: -60px; left: 30px;
            display: flex; align-items: center; justify-content: center;
            font-size: 2.5rem; font-weight: bold; color: #333;
            box-shadow: 0 10px 30px rgba(0,0,0,0.5);
        }

        .text-content {
            margin-left: 140px; /* Space for logo */
            margin-top: 10px;
            flex: 1;
        }
        .comp-name { font-size: 2.2rem; color: white; margin: 0; font-weight: 700; display: flex; align-items: center; gap: 10px; }
        .comp-tagline { color: var(--text-muted); font-size: 1.1rem; margin-top: 5px; }

        .header-actions {
            display: flex; gap: 15px; margin-top: 20px;
        }
        .btn-follow {
            background: var(--neon-purple); color: white; border: none;
            padding: 10px 25px; border-radius: 30px; font-weight: bold; cursor: pointer; transition: 0.3s;
        }
        .btn-follow:hover { background: #9333ea; box-shadow: 0 0 15px rgba(168, 85, 247, 0.4); }

        .btn-website {
            background: transparent; color: white; border: 1px solid rgba(255,255,255,0.2);
            padding: 10px 20px; border-radius: 30px; font-weight: 500; cursor: pointer; text-decoration: none;
        }
        .btn-website:hover { border-color: white; }

        /* --- Grid Layout --- */
        .comp-grid {
            display: grid;
            grid-template-columns: 2.2fr 1fr;
            gap: 30px;
        }

        /* --- Common Card --- */
        .content-card {
            background: #0f1020;
            border: 1px solid var(--glass-border);
            border-radius: 16px;
            padding: 25px;
            margin-bottom: 25px;
        }
        .section-head { font-size: 1.3rem; color: white; margin-bottom: 20px; border-bottom: 1px solid rgba(255,255,255,0.05); padding-bottom: 15px; }
        
        .about-txt { color: #ccc; line-height: 1.7; font-size: 0.95rem; margin-bottom: 20px; }

        /* --- Gallery Grid --- */
        .gallery-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 10px;
            margin-top: 20px;
        }
        .gallery-img {
            width: 100%; height: 100px; object-fit: cover; border-radius: 8px; cursor: pointer; transition: 0.3s;
        }
        .gallery-img:hover { transform: scale(1.05); }

        /* --- Active Jobs List --- */
        .job-item {
            display: flex; justify-content: space-between; align-items: center;
            background: rgba(255,255,255,0.02);
            padding: 20px; border-radius: 12px; margin-bottom: 15px;
            transition: 0.3s; border: 1px solid transparent;
        }
        .job-item:hover { border-color: var(--neon-blue); background: rgba(255,255,255,0.05); }
        
        .job-main h4 { margin: 0 0 5px 0; font-size: 1.1rem; color: white; }
        .job-meta { font-size: 0.85rem; color: #888; display: flex; gap: 15px; }
        .job-meta span i { color: var(--neon-purple); margin-right: 5px; }

        .btn-apply-sm {
            padding: 8px 20px; border: 1px solid var(--neon-blue); color: var(--neon-blue);
            border-radius: 20px; text-decoration: none; font-size: 0.85rem; transition: 0.3s;
        }
        .btn-apply-sm:hover { background: var(--neon-blue); color: white; }

        /* --- Sidebar Widgets --- */
        .info-list { list-style: none; padding: 0; }
        .info-list li {
            margin-bottom: 15px; color: #ccc; font-size: 0.9rem; display: flex; justify-content: space-between;
            border-bottom: 1px dashed rgba(255,255,255,0.1); padding-bottom: 8px;
        }
        .info-list li span:first-child { color: #888; }
        
        .tech-tags { display: flex; flex-wrap: wrap; gap: 8px; }
        .tech-tag {
            background: rgba(255,255,255,0.05); color: #ccc; padding: 5px 12px; border-radius: 5px; font-size: 0.85rem;
        }

        /* Responsive */
        @media (max-width: 900px) {
            .comp-grid { grid-template-columns: 1fr; }
            .header-content { flex-direction: column; align-items: center; text-align: center; padding-top: 70px; }
            .logo-box { left: 50%; transform: translateX(-50%); top: -60px; }
            .text-content { margin-left: 0; margin-top: 10px; }
            .comp-name { justify-content: center; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    
    <div class="company-container">
        
        <nav class="breadcrumb-nav">
            <ul class="breadcrumb-list">
                <li class="breadcrumb-item">
                    <a href="Default.aspx">Home</a>
                </li>
                <li class="breadcrumb-item">
                    <span class="breadcrumb-separator"><i class="fa fa-angle-right"></i></span>
                </li>
                <li class="breadcrumb-item">
                    <a href="SearchJobs.aspx">Employers</a>
                </li>
                <li class="breadcrumb-item">
                    <span class="breadcrumb-separator"><i class="fa fa-angle-right"></i></span>
                </li>
                <li class="breadcrumb-item active">
                    <span>Company Profile</span>
                </li>
            </ul>
        </nav>

        <div class="company-header-card">
            <div class="company-banner">
                <div class="banner-overlay"></div>
            </div>
            
            <div class="header-content">
                <div class="logo-box">
                    <img src="https://upload.wikimedia.org/wikipedia/commons/4/44/Microsoft_logo.svg" alt="Logo" style="width:80%;" />
                </div>

                <div class="text-content">
                    <h1 class="comp-name">Microsoft <i class="fas fa-check-circle" style="color:var(--neon-blue); font-size:1.5rem;" title="Verified"></i></h1>
                    <p class="comp-tagline">Empowering every person and every organization on the planet to achieve more.</p>
                </div>

                <div class="header-actions">
                    <button class="btn-follow"><i class="fas fa-plus"></i> Follow</button>
                    <a href="#" class="btn-website">Visit Website <i class="fas fa-external-link-alt"></i></a>
                </div>
            </div>
        </div>

        <div class="comp-grid">
            
            <div class="main-col">
                
                <div class="content-card">
                    <h3 class="section-head">About Us</h3>
                    <p class="about-txt">
                        Microsoft Corporation is an American multinational technology corporation which produces computer software, consumer electronics, personal computers, and related services. 
                    </p>
                    <p class="about-txt">
                        We believe technology can and should be a force for good. We are committed to creating a sustainable future, advancing diversity and inclusion, and building trust through privacy and security.
                    </p>

                    <h4 style="color:white; margin-top:20px; font-size:1rem;">Life at Microsoft</h4>
                    <div class="gallery-grid">
                        <img src="https://images.unsplash.com/photo-1522071820081-009f0129c71c?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60" class="gallery-img">
                        <img src="https://images.unsplash.com/photo-1531482615713-2afd69097998?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60" class="gallery-img">
                        <img src="https://images.unsplash.com/photo-1521737604893-d14cc237f11d?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60" class="gallery-img">
                    </div>
                </div>

                <div class="content-card">
                    <h3 class="section-head">Open Positions (3)</h3>
                    
                    <div class="job-item">
                        <div class="job-main">
                            <h4>Senior Software Engineer (.NET)</h4>
                            <div class="job-meta">
                                <span><i class="fas fa-map-marker-alt"></i> Bangalore</span>
                                <span><i class="fas fa-briefcase"></i> Full Time</span>
                                <span><i class="fas fa-rupee-sign"></i> 25L - 40L</span>
                            </div>
                        </div>
                        <a href="JobDetails.aspx" class="btn-apply-sm">View Details</a>
                    </div>

                    <div class="job-item">
                        <div class="job-main">
                            <h4>Azure Cloud Architect</h4>
                            <div class="job-meta">
                                <span><i class="fas fa-map-marker-alt"></i> Hyderabad</span>
                                <span><i class="fas fa-briefcase"></i> Full Time</span>
                                <span><i class="fas fa-rupee-sign"></i> 35L - 50L</span>
                            </div>
                        </div>
                        <a href="JobDetails.aspx" class="btn-apply-sm">View Details</a>
                    </div>

                    <div class="job-item">
                        <div class="job-main">
                            <h4>Product Manager</h4>
                            <div class="job-meta">
                                <span><i class="fas fa-map-marker-alt"></i> Remote</span>
                                <span><i class="fas fa-briefcase"></i> Contract</span>
                                <span><i class="fas fa-rupee-sign"></i> Disclosed</span>
                            </div>
                        </div>
                        <a href="JobDetails.aspx" class="btn-apply-sm">View Details</a>
                    </div>

                </div>

            </div>

            <div class="side-col">
                
                <div class="content-card">
                    <h3 class="section-head">Company Info</h3>
                    <ul class="info-list">
                        <li><span>Industry</span> <span>Technology</span></li>
                        <li><span>Size</span> <span>10,000+</span></li>
                        <li><span>Founded</span> <span>1975</span></li>
                        <li><span>HQ</span> <span>Redmond, USA</span></li>
                    </ul>
                </div>

                <div class="content-card">
                    <h3 class="section-head">Tech Stack</h3>
                    <div class="tech-tags">
                        <span class="tech-tag">Azure</span>
                        <span class="tech-tag">.NET Core</span>
                        <span class="tech-tag">C#</span>
                        <span class="tech-tag">React</span>
                        <span class="tech-tag">TypeScript</span>
                        <span class="tech-tag">AI/ML</span>
                        <span class="tech-tag">SQL Server</span>
                    </div>
                </div>

                <div class="content-card">
                    <h3 class="section-head">Contact</h3>
                    <p style="color:#aaa; font-size:0.9rem; margin-bottom:10px;">
                        <i class="fas fa-envelope" style="color:var(--neon-purple); margin-right:8px;"></i> careers@microsoft.com
                    </p>
                    <div style="display:flex; gap:10px; margin-top:15px;">
                        <a href="#" style="color:#aaa; font-size:1.2rem;"><i class="fab fa-linkedin"></i></a>
                        <a href="#" style="color:#aaa; font-size:1.2rem;"><i class="fab fa-twitter"></i></a>
                        <a href="#" style="color:#aaa; font-size:1.2rem;"><i class="fab fa-facebook"></i></a>
                    </div>
                </div>

            </div>

        </div>
    </div>

</asp:Content>
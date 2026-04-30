<%@ Page Title="Saved Jobs" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="saved.aspx.cs" Inherits="saved" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        /* --- Breadcrumbs (Purple Highlight) --- */
        .breadcrumb-nav { margin-bottom: 20px; font-size: 14px; color: #aaa; }
        .breadcrumb-list { list-style: none; padding: 0; margin: 0; display: flex; align-items: center; }
        .breadcrumb-item { display: inline-flex; align-items: center; }
        
        .breadcrumb-item a { text-decoration: none; color: #ccc; transition: color 0.2s; font-weight: 500; }
        .breadcrumb-item a:hover { color: white; text-decoration: underline; }
        
        .breadcrumb-separator { margin: 0 10px; color: #666; font-size: 12px; }
        
        /* Active Page in Purple */
        .breadcrumb-item.active span { color: var(--neon-purple); font-weight: 700; text-shadow: 0 0 10px rgba(168, 85, 247, 0.4); }
        /* ------------------------------- */

        /* --- Page Layout --- */
        .saved-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }

        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            border-bottom: 1px solid rgba(255,255,255,0.05);
            padding-bottom: 20px;
        }

        .header-title h2 { font-size: 2rem; color: white; margin: 0; }
        .header-title p { color: var(--text-muted); margin-top: 5px; }

        .btn-clear {
            background: rgba(239, 68, 68, 0.1);
            color: #ef4444;
            border: 1px solid rgba(239, 68, 68, 0.3);
            padding: 8px 20px;
            border-radius: 30px;
            cursor: pointer;
            transition: 0.3s;
            font-size: 0.9rem;
            text-decoration: none;
            display: flex; align-items: center; gap: 8px;
        }
        .btn-clear:hover { background: #ef4444; color: white; }

        /* --- Saved Job Grid --- */
        .saved-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 25px;
        }

        .saved-card {
            background: var(--glass-bg);
            border: 1px solid var(--glass-border);
            border-radius: 16px;
            padding: 25px;
            position: relative;
            transition: 0.4s;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .saved-card:hover {
            transform: translateY(-5px);
            border-color: var(--neon-purple);
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
        }

        .card-top {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 15px;
        }

        .company-logo {
            width: 50px; height: 50px;
            background: #222;
            border-radius: 10px;
            display: flex; align-items: center; justify-content: center;
            font-weight: bold; font-size: 1.2rem; color: white;
            border: 1px solid rgba(255,255,255,0.1);
        }

        .btn-remove {
            color: #666;
            cursor: pointer;
            transition: 0.3s;
            font-size: 1.1rem;
            background: transparent; border: none;
        }
        .btn-remove:hover { color: #ef4444; transform: scale(1.1); }

        .job-info h3 { font-size: 1.3rem; color: white; margin: 0 0 5px 0; }
        .job-info h3 a { color: white; text-decoration: none; transition:0.3s; }
        .job-info h3 a:hover { color: var(--neon-blue); }

        .company-meta { color: var(--text-muted); font-size: 0.9rem; margin-bottom: 15px; display: flex; align-items: center; gap: 8px; }

        .tags { display: flex; gap: 8px; flex-wrap: wrap; margin-bottom: 20px; }
        .tag {
            background: rgba(255,255,255,0.05);
            color: #ccc;
            padding: 4px 10px;
            border-radius: 15px;
            font-size: 0.8rem;
        }

        .card-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-top: 1px solid rgba(255,255,255,0.05);
            padding-top: 15px;
            margin-top: auto;
        }

        .salary { color: white; font-weight: 600; }
        .posted { font-size: 0.8rem; color: #666; }

        .btn-apply-sm {
            background: var(--neon-purple);
            color: white;
            padding: 8px 20px;
            border-radius: 20px;
            text-decoration: none;
            font-size: 0.9rem;
            font-weight: 600;
            transition: 0.3s;
            box-shadow: 0 0 10px rgba(168, 85, 247, 0.3);
        }
        .btn-apply-sm:hover { background: #9333ea; box-shadow: 0 0 15px rgba(168, 85, 247, 0.6); }

        /* Empty State */
        .empty-state {
            grid-column: 1 / -1;
            text-align: center;
            padding: 50px;
            background: rgba(255,255,255,0.02);
            border-radius: 20px;
            border: 1px dashed #444;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .page-header { flex-direction: column; align-items: flex-start; gap: 15px; }
            .btn-clear { width: 100%; justify-content: center; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    
    <div class="saved-container">
        
        <nav class="breadcrumb-nav">
            <ul class="breadcrumb-list">
                <li class="breadcrumb-item">
                    <a href="Default.aspx">Home</a>
                </li>
                <li class="breadcrumb-item">
                    <span class="breadcrumb-separator"><i class="fa fa-angle-right"></i></span>
                </li>
                <li class="breadcrumb-item">
                    <a href="Dashboard.aspx">Candidates</a>
                </li>
                <li class="breadcrumb-item">
                    <span class="breadcrumb-separator"><i class="fa fa-angle-right"></i></span>
                </li>
                <li class="breadcrumb-item active">
                    <span>Saved Jobs</span>
                </li>
            </ul>
        </nav>

        <div class="page-header">
            <div class="header-title">
                <h2>Saved Jobs <span style="font-size:1rem; color:var(--text-muted); font-weight:400; vertical-align:middle;">(4)</span></h2>
                <p>Jobs you have bookmarked for later.</p>
            </div>
            <a href="#" class="btn-clear"><i class="fas fa-trash-alt"></i> Remove All</a>
        </div>

        <div class="saved-grid">
            
            <div class="saved-card">
                <div class="card-top">
                    <div class="company-logo" style="color:#FF5A5F;">A</div>
                    <button class="btn-remove" title="Remove"><i class="fas fa-bookmark"></i></button> </div>
                
                <div class="job-info">
                    <h3><a href="JobDetails.aspx">Product Designer</a></h3>
                    <div class="company-meta">
                        <span>Airbnb</span> • <span>Remote</span>
                    </div>
                </div>

                <div class="tags">
                    <span class="tag">Figma</span>
                    <span class="tag">UI/UX</span>
                    <span class="tag" style="color:var(--neon-green); border:1px solid rgba(74, 222, 128, 0.3);">Active</span>
                </div>

                <div class="card-footer">
                    <div>
                        <div class="salary">₹30L - ₹45L</div>
                        <div class="posted">Posted 2 days ago</div>
                    </div>
                    <a href="JobDetails.aspx" class="btn-apply-sm">Apply</a>
                </div>
            </div>

            <div class="saved-card">
                <div class="card-top">
                    <div class="company-logo" style="color:#FC8019;">S</div>
                    <button class="btn-remove" title="Remove"><i class="fas fa-bookmark"></i></button>
                </div>
                
                <div class="job-info">
                    <h3><a href="JobDetails.aspx">Backend Engineer</a></h3>
                    <div class="company-meta">
                        <span>Swiggy</span> • <span>Bangalore</span>
                    </div>
                </div>

                <div class="tags">
                    <span class="tag">Java</span>
                    <span class="tag">Spring Boot</span>
                    <span class="tag">Kafka</span>
                </div>

                <div class="card-footer">
                    <div>
                        <div class="salary">₹22L - ₹35L</div>
                        <div class="posted">Posted 5 days ago</div>
                    </div>
                    <a href="JobDetails.aspx" class="btn-apply-sm">Apply</a>
                </div>
            </div>

            <div class="saved-card">
                <div class="card-top">
                    <div class="company-logo" style="color:#000; background:#fff;">U</div>
                    <button class="btn-remove" title="Remove"><i class="fas fa-bookmark"></i></button>
                </div>
                
                <div class="job-info">
                    <h3><a href="JobDetails.aspx">Data Scientist</a></h3>
                    <div class="company-meta">
                        <span>Uber</span> • <span>Hyderabad</span>
                    </div>
                </div>

                <div class="tags">
                    <span class="tag">Python</span>
                    <span class="tag">ML</span>
                    <span class="tag">Pandas</span>
                </div>

                <div class="card-footer">
                    <div>
                        <div class="salary">₹28L - ₹40L</div>
                        <div class="posted">Posted 1 week ago</div>
                    </div>
                    <a href="JobDetails.aspx" class="btn-apply-sm">Apply</a>
                </div>
            </div>

            <div class="saved-card">
                <div class="card-top">
                    <div class="company-logo" style="color:#333; background:#fff;">N</div>
                    <button class="btn-remove" title="Remove"><i class="fas fa-bookmark"></i></button>
                </div>
                
                <div class="job-info">
                    <h3><a href="JobDetails.aspx">DevOps Engineer</a></h3>
                    <div class="company-meta">
                        <span>Netflix</span> • <span>Mumbai</span>
                    </div>
                </div>

                <div class="tags">
                    <span class="tag">AWS</span>
                    <span class="tag">Docker</span>
                    <span class="tag">K8s</span>
                </div>

                <div class="card-footer">
                    <div>
                        <div class="salary">₹35L - ₹50L</div>
                        <div class="posted">Posted 2 weeks ago</div>
                    </div>
                    <a href="JobDetails.aspx" class="btn-apply-sm">Apply</a>
                </div>
            </div>

        </div>

        </div>

</asp:Content>
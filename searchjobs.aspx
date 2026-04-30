<%@ Page Title="Search Jobs" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="searchjobs.aspx.cs" Inherits="searchjobs" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <style>
        :root {
            --accent: #6c5ce7;
            --accent-light: #a29bfe;
            --bg-dark: #0a0b10;
            --glass: rgba(255, 255, 255, 0.03);
            --border: rgba(255, 255, 255, 0.08);
            --success: #00ff88;
        }

        body { background-color: var(--bg-dark); font-family: 'Inter', 'Segoe UI', sans-serif; color: white; margin: 0; }

        .search-page-container { padding: 20px; max-width: 1350px; margin: 0 auto; }
        
        /* Search Bar Header */
        .search-header { 
            background: var(--glass); border: 1px solid var(--border); padding: 25px; 
            border-radius: 24px; display: flex; flex-wrap: wrap; justify-content: space-between; align-items: center;
            margin-bottom: 30px; backdrop-filter: blur(10px); gap: 20px;
        }
        .header-text { flex: 1; min-width: 250px; }
        .search-box-wrapper { position: relative; display: flex; align-items: center; flex: 1; min-width: 300px; }
        .search-box-wrapper i { position: absolute; left: 15px; color: var(--accent-light); }
        .input-search { 
            width: 100%; padding: 14px 12px 14px 45px; background: rgba(0,0,0,0.3); 
            border: 1px solid #333; border-radius: 15px; color: white; outline: none; transition: 0.3s;
        }
        .input-search:focus { border-color: var(--accent); box-shadow: 0 0 15px rgba(108, 92, 231, 0.2); }

        /* Layout Setup */
        .split-layout { display: flex; gap: 30px; align-items: flex-start; }

        /* Sidebar Responsive */
        .filter-sidebar { 
            background: var(--glass); border: 1px solid var(--border); padding: 25px; 
            border-radius: 24px; width: 300px; flex-shrink: 0; position: sticky; top: 20px;
        }
        .filter-header { color: var(--accent-light); font-size: 0.8rem; font-weight: 800; letter-spacing: 1.5px; margin-bottom: 20px; text-transform: uppercase; display: flex; align-items: center; gap: 10px; }

        .checkbox-item { display: flex; align-items: center; margin-bottom: 15px; cursor: pointer; color: #b2bec3; font-size: 0.95rem; transition: 0.3s; }
        .checkbox-item:hover { color: white; }
        .checkbox-item input { margin-right: 12px; accent-color: var(--accent); transform: scale(1.2); }

        .salary-slider { width: 100%; height: 6px; background: #2d3436; border-radius: 10px; -webkit-appearance: none; margin: 20px 0; outline: none; }
        .salary-slider::-webkit-slider-thumb { -webkit-appearance: none; height: 20px; width: 20px; background: var(--accent); border-radius: 50%; cursor: pointer; border: 2px solid white; transition: 0.2s; }
        .salary-slider::-webkit-slider-thumb:hover { transform: scale(1.2); box-shadow: 0 0 10px var(--accent); }

        .btn-apply { 
            width: 100%; padding: 14px; background: var(--accent); border: none; border-radius: 14px; 
            color: white; font-weight: 700; cursor: pointer; transition: 0.3s; margin-top: 10px;
        }
        .btn-apply:hover { background: var(--accent-light); transform: translateY(-2px); box-shadow: 0 5px 15px rgba(108, 92, 231, 0.3); }

        /* Job Cards Grid */
        .main-feed { flex-grow: 1; width: 100%; }
        .job-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(340px, 1fr)); gap: 20px; }
        
        .job-card { 
            background: var(--glass); border: 1px solid var(--border); border-radius: 22px; 
            padding: 24px; transition: 0.4s; display: flex; flex-direction: column; position: relative; overflow: hidden;
        }
        .job-card:hover { border-color: var(--accent); transform: translateY(-8px); background: rgba(108,92,231,0.08); box-shadow: 0 10px 30px rgba(0,0,0,0.5); }
        
        .card-top { display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 20px; }
        .job-icon { background: var(--accent); width: 45px; height: 45px; border-radius: 12px; display: flex; align-items: center; justify-content: center; color: white; font-weight: bold; font-size: 1.2rem; box-shadow: 0 4px 10px rgba(108, 92, 231, 0.4); }
        
        .job-title { font-size: 1.25rem; font-weight: 700; color: white; margin: 0 0 8px 0; }
        .company-meta { color: #94a3b8; font-size: 0.9rem; display: flex; flex-direction: column; gap: 6px; }
        .company-meta span { display: flex; align-items: center; gap: 8px; }
        
        .type-badge { background: rgba(108, 92, 231, 0.15); color: var(--accent-light); padding: 6px 14px; border-radius: 10px; font-size: 0.75rem; font-weight: 700; }
        
        .salary-info { background: rgba(0, 255, 136, 0.05); padding: 10px 15px; border-radius: 12px; color: var(--success); font-weight: 800; font-size: 1.05rem; margin-top: 20px; border: 1px dashed rgba(0, 255, 136, 0.2); text-align: center; }
        
        .btn-view { 
            margin-top: 20px; padding: 12px; border-radius: 12px; border: 1px solid var(--accent); 
            color: var(--accent-light); text-decoration: none; font-size: 0.9rem; font-weight: 600; 
            text-align: center; transition: 0.3s; width: 100%; box-sizing: border-box;
        }
        .btn-view:hover { background: var(--accent); color: white; }

        /* Responsive Breakpoints */
        @media (max-width: 1100px) {
            .split-layout { flex-direction: column; }
            .filter-sidebar { width: 100%; position: relative; top: 0; box-sizing: border-box; }
            .job-grid { grid-template-columns: repeat(auto-fill, minmax(300px, 1fr)); }
        }

        @media (max-width: 600px) {
            .search-header { padding: 15px; border-radius: 15px; }
            .search-box-wrapper { min-width: 100%; }
            .job-grid { grid-template-columns: 1fr; }
            .search-page-container { padding: 10px; }
            .job-card { padding: 18px; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="search-page-container">
        
        <div class="search-header">
            <div class="header-text">
                <h1 style="margin:0; font-size:1.8rem; letter-spacing:-1px;">Explore <span style="color:var(--accent);">Opportunities</span></h1>
                <p style="color:#636e72; margin:5px 0 0 0;">Find your career at BL Soni's trusted portal</p>
            </div>
            <div class="search-box-wrapper">
                <i class="fas fa-search"></i>
                <asp:TextBox ID="txtQuickSearch" runat="server" CssClass="input-search" placeholder="Job title, skills or company..."></asp:TextBox>
            </div>
        </div>

        <div class="split-layout">
            <aside class="filter-sidebar">
                <div class="filter-header"><i class="fas fa-filter"></i> Job Type</div>
                <label class="checkbox-item"><asp:CheckBox ID="chkFullTime" runat="server" /> Full Time</label>
                <label class="checkbox-item"><asp:CheckBox ID="chkPartTime" runat="server" /> Part Time</label>
                <label class="checkbox-item"><asp:CheckBox ID="chkFreelance" runat="server" /> Freelance</label>

                <div class="filter-header" style="margin-top:30px;"><i class="fas fa-coins"></i> Salary Range</div>
                <div style="display:flex; justify-content:space-between; font-size:0.85rem; color:#b2bec3; margin-bottom:5px;">
                    <span>Starting from</span>
                    <span style="color:var(--success); font-weight:bold;"><span id="sVal">0</span> LPA+</span>
                </div>
                <input type="range" id="rngSalary" min="0" max="50" value="0" class="salary-slider" oninput="updateSalary(this.value)" />
                <asp:HiddenField ID="hfSalary" runat="server" Value="0" />

                <asp:Button ID="btnApplyFilters" runat="server" Text="Apply Filter Swag" OnClick="btnApplyFilters_Click" CssClass="btn-apply" />
            </aside>

            <div class="main-feed">
                <div style="display:flex; align-items:center; justify-content:space-between; margin-bottom: 25px;">
                    <h2 style="margin:0; font-size:1.3rem;"><i class="fas fa-fire" style="color:#ff4757; margin-right:10px;"></i> Recent Openings</h2>
                </div>

                <div class="job-grid">
                    <asp:Repeater ID="rptSearchJobs" runat="server">
                        <ItemTemplate>
                            <div class="job-card">
                                <div class="card-top">
                                    <div class="job-icon">
                                        <%# Eval("JobTitle").ToString().Substring(0,1).ToUpper() %>
                                    </div>
                                    <span class="type-badge"><i class="far fa-clock"></i> <%# Eval("JobType") %></span>
                                </div>
                                <h3 class="job-title"><%# Eval("JobTitle") %></h3>
                                <div class="company-meta">
                                    <span><i class="far fa-building"></i> <%# Eval("CompanyName") %></span>
                                    <span><i class="fas fa-map-marker-alt"></i> <%# Eval("Location") %></span>
                                </div>
                                <div class="salary-info">
                                    ₹ <%# Eval("MinSalary") %> - <%# Eval("MaxSalary") %> LPA
                                </div>
                                <a href='JobDetails.aspx?id=<%# Eval("JobID") %>' class="btn-view">View Details</a>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>
        </div>
    </div>

<script>
    function updateSalary(val) {
        document.getElementById("sVal").innerText = val;
        document.getElementById("<%= hfSalary.ClientID %>").value = val;
    }

    window.onload = function () {
        var slider = document.getElementById("rngSalary");
        var hf = document.getElementById("<%= hfSalary.ClientID %>");
        slider.value = hf.value;
        document.getElementById("sVal").innerText = hf.value;
    };

    window.addEventListener("pageshow", function (event) {
        var navType = "navigate";
        try { navType = performance.getEntriesByType("navigation")[0].type; } catch (e) { }
        if (event.persisted || navType === "reload") {
            if (window.location.search.length > 0) {
                window.location.href = window.location.pathname + "?reset=1";
            }
        }
    });
</script>
</asp:Content>
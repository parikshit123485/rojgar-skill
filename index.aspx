<%@ Page Title="Home" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="index.aspx.cs" Inherits="index" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        /* --- Hero Section --- */
        .hero-section {
            text-align: center;
            padding: 100px 20px 60px;
            position: relative;
        }

        .hero-title {
            font-size: 3.5rem;
            font-weight: 800;
            line-height: 1.2;
            margin-bottom: 20px;
            background: linear-gradient(to right, #fff, #a0a0a0);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .hero-subtitle {
            font-size: 1.2rem;
            color: var(--text-muted);
            margin-bottom: 40px;
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
        }

        /* --- Glass Search Box --- */
        .search-container {
            background: rgba(255, 255, 255, 0.03);
            border: 1px solid rgba(255, 255, 255, 0.1);
            padding: 15px;
            border-radius: 50px;
            display: flex;
            align-items: center;
            gap: 10px;
            max-width: 900px;
            margin: 0 auto;
            backdrop-filter: blur(10px);
            box-shadow: 0 20px 50px rgba(0,0,0,0.5);
        }

        .input-group {
            flex: 1;
            display: flex;
            align-items: center;
            padding: 10px 20px;
            background: rgba(255, 255, 255, 0.05);
            border-radius: 30px;
            transition: 0.3s;
        }

        .input-group:focus-within {
            background: rgba(255, 255, 255, 0.1);
            box-shadow: 0 0 15px rgba(139, 92, 246, 0.3);
        }

        .input-group i { color: var(--neon-blue); margin-right: 10px; }

        .search-input {
            width: 100%;
            background: transparent;
            border: none;
            color: white;
            outline: none;
            font-size: 1rem;
        }

        /* --- 🔥 DROPDOWN VISIBILITY FIX ADDED HERE 🔥 --- */
        /* Ye code options ka background dark karega taaki white text dikhe */
        .search-input option {
            background-color: #101020; /* Dark Background */
            color: white;
            padding: 10px;
        }
        /* ------------------------------------------------ */

        .search-input::placeholder { color: #888; }

        .search-btn {
            background: var(--action-gradient);
            color: white;
            border: none;
            padding: 15px 40px;
            border-radius: 40px;
            font-weight: 700;
            font-size: 1rem;
            cursor: pointer;
            transition: 0.3s;
        }

        .search-btn:hover {
            transform: scale(1.05);
            box-shadow: 0 0 20px rgba(59, 130, 246, 0.5);
        }

        /* --- Stats Section --- */
        .stats-bar {
            display: flex;
            justify-content: center;
            gap: 50px;
            margin-top: 50px;
            flex-wrap: wrap;
        }
        .stat-item { text-align: center; }
        .stat-num { font-size: 2rem; font-weight: 700; color: white; display: block; }
        .stat-label { color: var(--text-muted); font-size: 0.9rem; }

        /* --- Categories --- */
        .section-padding { padding: 80px 20px; }
        .section-header { text-align: center; margin-bottom: 50px; }
        .section-header h2 { font-size: 2.5rem; color: white; margin-bottom: 10px; }
        .section-header span { color: var(--neon-purple); }

        .category-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 25px;
            max-width: 1200px;
            margin: 0 auto;
        }

        .cat-card {
            background: var(--glass-bg);
            border: 1px solid var(--glass-border);
            padding: 30px;
            border-radius: 20px;
            text-align: center;
            transition: 0.4s;
            cursor: pointer;
            text-decoration: none;
        }

        .cat-card:hover {
            background: rgba(255, 255, 255, 0.08);
            transform: translateY(-10px);
            border-color: var(--neon-blue);
        }

        .cat-icon { font-size: 2.5rem; color: var(--neon-purple); margin-bottom: 15px; }
        .cat-title { color: white; font-weight: 600; font-size: 1.1rem; display: block; }
        .cat-count { color: var(--text-muted); font-size: 0.85rem; margin-top: 5px; display: block; }

        /* --- Featured Jobs --- */
        .job-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 30px;
            max-width: 1200px;
            margin: 0 auto;
        }

        .job-card {
            background: #101020;
            border: 1px solid var(--glass-border);
            border-radius: 15px;
            padding: 25px;
            transition: 0.3s;
            position: relative;
            overflow: hidden;
        }

        .job-card:hover {
            border-color: var(--neon-purple);
            box-shadow: 0 10px 30px rgba(0,0,0,0.5);
        }

        .job-header { display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 15px; }
        .company-logo { width: 50px; height: 50px; background: #222; border-radius: 10px; display: flex; align-items: center; justify-content: center; font-weight: bold; color: white; }
        .job-type { background: rgba(96, 165, 250, 0.1); color: var(--neon-blue); padding: 5px 12px; border-radius: 20px; font-size: 0.8rem; }

        .job-title { color: white; font-size: 1.2rem; font-weight: 600; margin-bottom: 5px; }
        .job-company { color: #aaa; font-size: 0.9rem; margin-bottom: 15px; }
        
        .job-footer { display: flex; justify-content: space-between; align-items: center; border-top: 1px solid rgba(255,255,255,0.05); padding-top: 15px; margin-top: 15px; }
        .salary { color: var(--neon-green, #4ade80); font-weight: 600; }
        .location { color: var(--text-muted); font-size: 0.9rem; }

        /* Responsive */
        @media (max-width: 768px) {
            .hero-subtitle{ font-size:14px;}
            .hero-title { font-size: 2.5rem; }
            .search-container { flex-direction: column; background: transparent; border: none; }
            .input-group { width: 100%; background: rgba(20, 20, 40, 0.9); }
            .search-btn { width: 100%; }

        }
        .view-all-btn {
    display: inline-block;
    padding: 12px 30px;
    background: rgba(168, 85, 247, 0.1);
    color: #A855F7;
    border: 1px solid #A855F7;
    border-radius: 50px;
    font-weight: 600;
    transition: 0.3s;
    text-decoration: none;
}

.view-all-btn:hover {
    background: #A855F7;
    color: white;
    box-shadow: 0 0 20px rgba(168, 85, 247, 0.4);
    transform: translateY(-3px);
}
    </style>



</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <section class="hero-section">
        <div class="glow-effect"></div>
        <h1 class="hero-title">Find Your <span style="color: var(--neon-blue);">Dream Job</span> <br /> Without the Hassle.</h1>
        <p class="hero-subtitle">India's most advanced job search platform for Gen-Z. <br />Swipe, Apply, and Get Hired.</p>

      <!-- 🔍 SEARCH BAR -->
    <div class="search-container">
        <div class="input-group">
            🔍
            <asp:TextBox ID="txtKeyword" runat="server"
                CssClass="search-input"
                placeholder="Job title, skills, or company"></asp:TextBox>
        </div>

        <div class="input-group">
            💼
            <asp:DropDownList ID="ddlExperience" runat="server"
                CssClass="search-input">
                <asp:ListItem Value="" Text="Experience" />
                <asp:ListItem Value="Fresher" Text="Fresher (0-1 yrs)" />
                <asp:ListItem Value="Mid" Text="Mid Level (2-5 yrs)" />
                <asp:ListItem Value="Senior" Text="Senior (5+ yrs)" />
            </asp:DropDownList>
        </div>

        <asp:Button ID="btnSearch" runat="server"
            Text="Search Jobs"
            CssClass="search-btn"
            OnClick="btnSearch_Click" />
    </div>

    <!-- 📋 JOB LIST -->
    <asp:Repeater ID="rptJobs" runat="server">
        <ItemTemplate>
            <div class="job-box">
                <h3><%# Eval("JobTitle") %></h3>
                <p><b><%# Eval("CompanyName") %></b> – <%# Eval("Location") %></p>
                <p>Experience: <%# Eval("Experience") %></p>
                <p>Salary: ₹ <%# Eval("MinSalary") %> - <%# Eval("MaxSalary") %> LPA</p>
            </div>
        </ItemTemplate>
    </asp:Repeater>

    <!-- 🔥 DYNAMIC JS -->
   <script>
       // Elements ko select karna
    const txt = document.getElementById("<%= txtKeyword.ClientID %>");
    const ddl = document.getElementById("<%= ddlExperience.ClientID %>");
    const btn = document.getElementById("<%= btnSearch.ClientID %>");

       // 1. Enter Key dabane par search trigger ho (Optional but Recommended)
       txt.addEventListener("keypress", function (event) {
           if (event.key === "Enter") {
               event.preventDefault(); // Default form submit roko
               btn.click(); // Button click trigger karo
           }
       });

       // 2. Dropdown change hone par redirect karna hai ya nahi? 
       // Agar dropdown change par bhi redirect nahi chahiye toh niche wala block bhi hata dein.
       ddl.addEventListener("change", function () {
           btn.click();
       });

       // NOTE: Humne "keyup" wala timer logic hata diya hai, 
       // ab typing ke waqt auto-redirect nahi hoga.
</script>

    <div class="stats-bar">
    <div class="stat-item">
        <span class="stat-num">
            <asp:Label ID="lblActiveJobs" runat="server" Text="0"></asp:Label>+
        </span>
        <span class="stat-label">Active Jobs</span>
    </div>
    <div class="stat-item">
        <span class="stat-num">
            <asp:Label ID="lblCompanies" runat="server" Text="0"></asp:Label>+
        </span>
        <span class="stat-label">Companies</span>
    </div>
    <div class="stat-item">
        <span class="stat-num">
            <asp:Label ID="lblNewDaily" runat="server" Text="0"></asp:Label>+
        </span>
        <span class="stat-label">New Daily</span>
    </div>
</div>
    </section>

<style>
    /* Index page par sirf pehle 10 cards dikhao */
    .category-grid .cat-card:nth-child(n+11) {
        display: none;
    }

    /* Ye class ab index par click karne se nahi aayegi kyunki redirect ho raha hai */
    .category-grid.show-all .cat-card {
        display: block !important;
    }
</style>
<section class="section-padding">
    <div class="section-header">
        <h2>Popular <span>Categories</span></h2>
        <p style="color:#aaa;">Explore jobs in the hottest sectors.</p>
    </div>

    <div class="category-grid" id="catGrid">
        <asp:Repeater ID="rptCategories" runat="server">
            <ItemTemplate>
                <a href='SearchJobs.aspx?cat=<%# Eval("CategoryName") %>' class="cat-card">
                    <i class='fas <%# Eval("CategoryIcon") %> cat-icon'></i>
                    <span class="cat-title"><%# Eval("CategoryName") %></span>
                    <span class="cat-count">View Jobs</span>
                </a>
            </ItemTemplate>
        </asp:Repeater>
    </div>

    <%-- View All Button - Seedha Redirect Karega --%>
    <div style="text-align: center; margin-top: 40px;">
        <button type="button" id="btnViewAll" class="view-all-btn" onclick="goToAllCategories()">
            View All Categories <i class="fas fa-arrow-right"></i>
        </button>
    </div>
</section>

<script>
    function goToAllCategories() {
        // - Redirecting to the dedicated all categories page
        window.location.href = 'allcategories.aspx';
    }
</script>
    <section class="section-padding" style="background: rgba(255,255,255,0.02);">
        <div class="section-header">
            <h2>Featured <span>Jobs</span></h2>
            <p style="color:#aaa;">Top companies hiring right now.</p>
        </div>

 <div class="job-grid">
    <asp:Repeater ID="rptFeaturedJobs" runat="server">
        <ItemTemplate>
            <div class="job-card">
                <div class="job-header">
                    <a href='JobDetails.aspx?id=<%# Eval("JobID") %>' style="text-decoration:none;">
                        <div class="company-logo" style='<%# "background:" + GetRandomColor() %>'>
                            <%# Eval("JobTitle").ToString().Substring(0,1) %>
                        </div>
                    </a>
                    <span class="job-type"><%# Eval("JobType") %></span>
                </div>
                <div class="job-body">
                    <a href='JobDetails.aspx?id=<%# Eval("JobID") %>' style="text-decoration:none; color:inherit;">
                        <h3 class="job-title"><%# Eval("JobTitle") %></h3>
                    </a>
                    <p class="job-company"><%# Eval("CompanyName") %></p> 
                </div>
                <div class="job-footer">
                    <span class="location"><i class="fas fa-map-marker-alt"></i> <%# Eval("Location") %></span>
                    <span class="salary">₹<%# Eval("MinSalary") %> - <%# Eval("MaxSalary") %></span>
                </div>
            </div>
        </ItemTemplate>
    </asp:Repeater>
</div>

        <div style="text-align:center; margin-top:40px;">
            <a href="SearchJobs.aspx" class="search-btn" style="text-decoration:none; display:inline-block;">View All Jobs</a>
        </div>
    </section>

    <section class="section-padding">
        <div class="section-header">
            <h2>How It <span>Works</span></h2>
        </div>
        <div style="display:flex; justify-content:center; gap:30px; flex-wrap:wrap; text-align:center;">
            
            <div style="max-width:300px; padding:20px;">
                <div style="width:80px; height:80px; background:var(--glass-bg); border-radius:50%; margin:0 auto 20px; display:flex; align-items:center; justify-content:center; font-size:2rem; color:var(--neon-blue);">
                    <i class="fas fa-user-plus"></i>
                </div>
                <h3 style="color:white; margin-bottom:10px;">1. Create Account</h3>
                <p style="color:#888;">Sign up in seconds. Profile banana simple hai, bas skills add karo.</p>
            </div>

            <div style="max-width:300px; padding:20px;">
                <div style="width:80px; height:80px; background:var(--glass-bg); border-radius:50%; margin:0 auto 20px; display:flex; align-items:center; justify-content:center; font-size:2rem; color:var(--neon-purple);">
                    <i class="fas fa-search"></i>
                </div>
                <h3 style="color:white; margin-bottom:10px;">2. Search & Swipe</h3>
                <p style="color:#888;">Filters use karo ya "Job Match" feature se jobs swipe karo.</p>
            </div>

            <div style="max-width:300px; padding:20px;">
                <div style="width:80px; height:80px; background:var(--glass-bg); border-radius:50%; margin:0 auto 20px; display:flex; align-items:center; justify-content:center; font-size:2rem; color:#4ade80;">
                    <i class="fas fa-rocket"></i>
                </div>
                <h3 style="color:white; margin-bottom:10px;">3. Get Hired</h3>
                <p style="color:#888;">Apply with one click and get interview calls directly.</p>
            </div>

        </div>
    </section>



    <link rel="stylesheet" href="https://code.jquery.com/ui/1.13.2/themes/base/jquery-ui.css">
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://code.jquery.com/ui/1.13.2/jquery-ui.min.js"></script>

<style>
    /* Suggestions box ko modern banane ke liye */
    .ui-autocomplete {
        background: rgba(20, 20, 35, 0.95) !important;
        border: 1px solid rgba(255, 255, 255, 0.1) !important;
        border-radius: 10px;
        color: white !important;
        backdrop-filter: blur(10px);
        z-index: 9999 !important;
    }
    .ui-menu-item-wrapper:hover {
        background-color: var(--neon-blue) !important;
        color: white !important;
    }
</style>

<script>
    $(function () {
        $("#<%= txtKeyword.ClientID %>").autocomplete({
            source: function (request, response) {
                $.ajax({
                    url: "index.aspx/GetSearchSuggestions",
                    data: JSON.stringify({ prefix: request.term }),
                    dataType: "json",
                    type: "POST",
                    contentType: "application/json; charset=utf-8",
                    success: function (data) {
                        response(data.d);
                    },
                    error: function (response) { alert(response.responseText); },
                    failure: function (response) { alert(response.responseText); }
                });
            },
            minLength: 2 // 2 character likhne ke baad suggestion aayenge
        });
    });
</script>
</asp:Content>
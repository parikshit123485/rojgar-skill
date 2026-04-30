<%@ Page Title="Skill Lab" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="skilllab.aspx.cs" Inherits="skilllab" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        /* --- Cyber Luxury Theme Variables --- */
        :root {
            --neon-purple: #8B5CF6;
            --neon-blue: #60A5FA;
            --neon-green: #4ADE80;
            --glass-bg: rgba(255, 255, 255, 0.03);
            --glass-border: rgba(255, 255, 255, 0.1);
        }

        body { background-color: #05050f; margin: 0; }

        /* --- Hero Section Refinement --- */
        .lab-hero {
            text-align: center;
            padding: 60px 20px;
            background: radial-gradient(circle at center, rgba(139, 92, 246, 0.12) 0%, transparent 70%);
        }

        .hero-badge {
            display: inline-block;
            background: rgba(139, 92, 246, 0.1);
            color: var(--neon-purple);
            padding: 8px 20px;
            border-radius: 50px;
            border: 1px solid var(--neon-purple);
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 2px;
            font-weight: 700;
            margin-bottom: 15px;
        }

        .lab-title { color: white; font-size: 2.5rem; font-weight: 800; margin: 10px 0; line-height: 1.2; }
        .lab-subtitle { color: #94a3b8; max-width: 600px; margin: 0 auto; font-size: 1rem; }

        /* --- Premium Resource Grid --- */
        .track-grid {
            display: grid;
            /* Laptop pe 3 ya 4, Mobile pe 1 aur Tablet pe 2 automatically handle karega */
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 25px;
            padding: 20px 0 40px 0;
        }

        .skill-card {
            background: var(--glass-bg);
            border: 1px solid var(--glass-border);
            border-radius: 24px;
            padding: 18px;
            backdrop-filter: blur(15px);
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            position: relative;
            display: flex;
            flex-direction: column;
            height: 100%; /* Equal height cards */
        }

        .skill-card:hover {
            transform: translateY(-10px);
            border-color: var(--neon-purple);
            box-shadow: 0 20px 40px rgba(139, 92, 246, 0.2);
            background: rgba(255, 255, 255, 0.05);
        }

        .skill-card-img {
            width: 100%;
            height: 180px;
            object-fit: cover;
            border-radius: 18px;
            margin-bottom: 18px;
            transition: 0.3s;
        }
        
        .skill-card:hover .skill-card-img { transform: scale(1.02); }

        .card-meta {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
        }

        .cat-badge {
            font-size: 0.7rem;
            background: rgba(139, 92, 246, 0.1);
            padding: 6px 14px;
            border-radius: 10px;
            color: var(--neon-blue);
            font-weight: 700;
            border: 1px solid rgba(139, 92, 246, 0.1);
        }

        .price-badge {
            color: var(--neon-green);
            font-weight: 800;
            font-size: 1.1rem;
            text-shadow: 0 0 10px rgba(74, 222, 128, 0.2);
        }

        .skill-title {
            color: white;
            font-size: 1.2rem;
            font-weight: 700;
            margin-bottom: 10px;
            line-height: 1.4;
            flex-grow: 1; /* Title lamba ho toh space le sake */
        }

        .seller-info {
            color: #64748B;
            font-size: 0.85rem;
            display: flex;
            align-items: center;
            gap: 6px;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 1px solid rgba(255,255,255,0.05);
        }

        /* --- Premium CTA Button --- */
        .btn-get {
            background: linear-gradient(135deg, var(--neon-purple) 0%, var(--neon-blue) 100%);
            color: white !important;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            padding: 14px;
            border-radius: 14px;
            font-weight: 700;
            text-decoration: none;
            transition: 0.3s;
            box-shadow: 0 4px 15px rgba(139, 92, 246, 0.3);
            width: 100%;
            box-sizing: border-box;
        }

        .btn-get:hover {
            filter: brightness(1.2);
            transform: scale(1.02);
            box-shadow: 0 8px 25px rgba(139, 92, 246, 0.5);
        }

        .empty-msg {
            grid-column: 1 / -1;
            text-align: center;
            padding: 80px 20px;
            background: rgba(255,255,255,0.02);
            border: 2px dashed rgba(255,255,255,0.08);
            border-radius: 30px;
            color: #64748b;
        }

        /* --- Responsive Tweaks --- */
        @media (max-width: 768px) {
            .lab-title { font-size: 1.8rem; }
            .lab-hero { padding: 40px 15px; }
            .track-grid { padding: 10px; gap: 20px; }
            .skill-card { padding: 15px; border-radius: 20px; }
            .skill-card-img { height: 160px; }
            .section-header h2 { margin-left: 10px !important; font-size: 1.4rem; }
        }

        @media (max-width: 480px) {
            .track-grid { grid-template-columns: 1fr; }
            .btn-get { padding: 12px; font-size: 0.9rem; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="container" style="max-width: 1300px; margin: 0 auto; padding: 0 15px;">
        <section class="lab-hero">
            <span class="hero-badge">Verified Digital Library</span>
            <h1 class="lab-title">Level Up Your <span style="background: linear-gradient(to right, var(--neon-purple), var(--neon-blue)); -webkit-background-clip: text; -webkit-text-fill-color: transparent;">Career</span></h1>
            <p class="lab-subtitle">Premium resources approved by JoBDhundo experts. Sikho aur verified badge pao.</p>
        </section>

        <section class="section-pad">
            <div class="section-header d-flex justify-content-between align-items-center mb-3">
                <h2 style="color: white; font-weight: 800; margin-left:10px;">Featured <span style="color: var(--neon-blue);">Resources</span></h2>
            </div>
            
            <div class="track-grid">
                <asp:Repeater ID="rptJD_Skills" runat="server">
                    <ItemTemplate>
                        <div class="skill-card">
                            <img src='<%# ResolveUrl("~/" + Eval("JD_ThumbPath")) %>' class="skill-card-img" alt="Thumbnail" />
                            
                            <div class="card-meta">
                                <span class="cat-badge"><i class="fas fa-tag me-1"></i> <%# Eval("JD_Category") %></span>
                                <span class="price-badge"><%# Convert.ToDecimal(Eval("JD_Price")) == 0 ? "FREE" : "₹ " + Eval("JD_Price") %></span>
                            </div>

                            <h3 class="skill-title"><%# Eval("JD_ItemTitle") %></h3>
                            
                            <div class="seller-info">
                                <i class="far fa-building"></i> 
                                <span><%# Eval("JD_SellerName") %></span>
                                <i class="fas fa-check-circle ms-1" style="color: var(--neon-blue); font-size: 0.75rem;" title="Verified Seller"></i>
                            </div>
                            
                            <a href='<%# ResolveUrl("~/" + Eval("JD_FilePath")) %>' target="_blank" class="btn-get">
                                <i class="fas fa-cloud-download-alt"></i> Access Resource
                            </a>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>

                <asp:PlaceHolder ID="phEmpty" runat="server" Visible="false">
                    <div class="empty-msg">
                        <i class="fas fa-folder-open fa-3x mb-3" style="color: var(--neon-purple); opacity: 0.5;"></i>
                        <h3 style="color: white;">Humein yahan kuch nahi mila!</h3>
                        <p>Naye resources jaldi hi approve hokar yahan aayenge.</p>
                    </div>
                </asp:PlaceHolder>
            </div>
        </section>
    </div>
</asp:Content>
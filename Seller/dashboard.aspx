<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Seller/sellerhome.master" AutoEventWireup="true" CodeFile="dashboard.aspx.cs" Inherits="Seller_dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <style>
        .dash-container { max-width: 1200px; margin: 0 auto; }

        /* --- 1. Stat Cards Grid --- */
        .stats-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(240px, 1fr)); gap: 25px; margin-bottom: 30px; }
        
        .stat-card {
            background: linear-gradient(145deg, rgba(20, 20, 35, 0.8) 0%, rgba(20, 20, 35, 0.4) 100%);
            border: 1px solid rgba(255,255,255,0.05);
            border-radius: 16px; padding: 25px;
            display: flex; align-items: center; justify-content: space-between;
            transition: 0.3s; position: relative; overflow: hidden;
        }
        .stat-card:hover { transform: translateY(-5px); border-color: var(--neon-purple); box-shadow: 0 10px 20px rgba(0,0,0,0.3); }
        
        /* Glow Effect on Hover */
        .stat-card::after {
            content: ''; position: absolute; top: 0; left: 0; width: 4px; height: 100%;
            background: var(--neon-purple); opacity: 0.5;
        }
        .stat-card.blue::after { background: var(--neon-blue); }
        .stat-card.green::after { background: #4ade80; }
        .stat-card.red::after { background: #f87171; }

        .stat-info h3 { font-size: 2.2rem; margin: 0; color: white; font-weight: 700; }
        .stat-info p { color: #94A3B8; margin: 5px 0 0 0; font-size: 0.9rem; text-transform: uppercase; letter-spacing: 1px; }
        
        .stat-icon {
            width: 50px; height: 50px; border-radius: 12px;
            display: flex; align-items: center; justify-content: center;
            font-size: 1.5rem; background: rgba(255,255,255,0.05); color: white;
        }

        /* --- 2. Middle Section (Chart + Recent List) --- */
        .dash-split { display: grid; grid-template-columns: 2fr 1fr; gap: 25px; }

        /* Chart Section */
        .chart-card {
            background: rgba(20, 20, 35, 0.6); border: 1px solid rgba(255,255,255,0.05);
            border-radius: 16px; padding: 25px; min-height: 350px;
        }

        /* Recent Activity List */
        .recent-card {
            background: rgba(20, 20, 35, 0.6); border: 1px solid rgba(255,255,255,0.05);
            border-radius: 16px; padding: 25px;
        }
        .section-title { color: white; margin-bottom: 20px; font-size: 1.1rem; display: flex; justify-content: space-between; }
        
        .activity-list { list-style: none; padding: 0; margin: 0; }
        .activity-item {
            display: flex; align-items: center; gap: 15px;
            padding: 12px 0; border-bottom: 1px solid rgba(255,255,255,0.05);
        }
        .activity-item:last-child { border-bottom: none; }
        
        .user-avatar {
            width: 35px; height: 35px; background: var(--neon-purple); color: white;
            border-radius: 50%; display: flex; align-items: center; justify-content: center; font-weight: bold; font-size: 0.9rem;
        }
        .act-details h4 { margin: 0; font-size: 0.95rem; color: white; }
        .act-details span { font-size: 0.8rem; color: #888; }
        .act-time { margin-left: auto; font-size: 0.75rem; color: #666; }

        @media (max-width: 900px) { .dash-split { grid-template-columns: 1fr; } }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <div class="dash-container">
        <h2 style="color:white; margin-bottom:25px;">Dashboard Overview</h2>

        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-info">
                    <h3><asp:Label ID="lblTotalJobs" runat="server" Text="0"></asp:Label></h3>
                    <p>Total Posted Jobs</p>
                </div>
                <div class="stat-icon" style="background: rgba(168, 85, 247, 0.2); color: #A855F7;"><i class="fas fa-briefcase"></i></div>
            </div>

            <div class="stat-card green">
                <div class="stat-info">
                    <h3><asp:Label ID="lblActiveJobs" runat="server" Text="0"></asp:Label></h3>
                    <p>Active Jobs</p>
                </div>
                <div class="stat-icon" style="background: rgba(74, 222, 128, 0.2); color: #4ade80;"><i class="fas fa-check-circle"></i></div>
            </div>

            <div class="stat-card blue">
                <div class="stat-info">
                    <h3><asp:Label ID="lblApplications" runat="server" Text="0"></asp:Label></h3>
                    <p>Total Applications</p>
                </div>
                <div class="stat-icon" style="background: rgba(96, 165, 250, 0.2); color: #60a5fa;"><i class="fas fa-users"></i></div>
            </div>

            <div class="stat-card red">
                <div class="stat-info">
                    <h3><asp:Label ID="lblPending" runat="server" Text="0"></asp:Label></h3>
                    <p>Pending Review</p>
                </div>
                <div class="stat-icon" style="background: rgba(248, 113, 113, 0.2); color: #f87171;"><i class="fas fa-clock"></i></div>
            </div>
        </div>

        <div class="dash-split">
            
            <div class="chart-card">
                <div class="section-title">Applications Analytics</div>
                <canvas id="jobChart"></canvas>
            </div>

            <div class="recent-card">
                <div class="section-title">
                    Recent Applicants 
                    <a href="applications.aspx" style="font-size:0.8rem; color:var(--neon-purple);">View All</a>
                </div>
                
                <ul class="activity-list">
                    <asp:Repeater ID="rptRecent" runat="server">
                        <ItemTemplate>
                            <li class="activity-item">
                                <div class="user-avatar">
                                    <%# Eval("CandidateName").ToString().Substring(0, 1) %>
                                </div>
                                <div class="act-details">
                                    <h4><%# Eval("CandidateName") %></h4>
                                    <span>Applied for: <b><%# Eval("JobTitle") %></b></span>
                                </div>
                                <div class="act-time">
                                    <%# Convert.ToDateTime(Eval("AppliedDate")).ToString("dd MMM") %>
                                </div>
                            </li>
                        </ItemTemplate>
                    </asp:Repeater>
                    
                    <asp:Label ID="lblNoActivity" runat="server" Visible="false" Text="No recent applications." ForeColor="#888"></asp:Label>
                </ul>
            </div>

        </div>
    </div>

    <script>
        // Backend se data variables mein aa raha hai
        var chartLabels = [<%= ChartLabels %>]; 
        var chartData = [<%= ChartData %>];

        const ctx = document.getElementById('jobChart').getContext('2d');
        const jobChart = new Chart(ctx, {
            type: 'bar', // 'line' bhi kar sakte ho
            data: {
                labels: chartLabels,
                datasets: [{
                    label: 'Applications Received',
                    data: chartData,
                    backgroundColor: 'rgba(168, 85, 247, 0.5)', // Neon Purple
                    borderColor: '#A855F7',
                    borderWidth: 1,
                    borderRadius: 5
                }]
            },
            options: {
                responsive: true,
                plugins: {
                    legend: { labels: { color: 'white' } }
                },
                scales: {
                    y: { 
                        beginAtZero: true,
                        grid: { color: 'rgba(255,255,255,0.1)' },
                        ticks: { color: '#aaa' }
                    },
                    x: {
                        grid: { display: false },
                        ticks: { color: '#aaa' }
                    }
                }
            }
        });
    </script>

</asp:Content>
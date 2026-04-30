<%@ Page Title="Applications" Language="C#" MasterPageFile="~/Seller/sellerhome.master" AutoEventWireup="true" CodeFile="applications.aspx.cs" Inherits="Seller_applications" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        .app-container { max-width: 1200px; margin: 0 auto; padding: 20px; }
        
        /* Filter Section */
        .filter-bar {
            display: flex; justify-content: space-between; align-items: center;
            background: rgba(20, 20, 35, 0.6); padding: 20px; border-radius: 12px;
            border: 1px solid rgba(255,255,255,0.05); margin-bottom: 20px;
        }
        .filter-label { color: #ccc; margin-right: 10px; font-weight: 500; }
        .custom-dropdown {
            background: #0f1020; color: white; border: 1px solid #444;
            padding: 8px 15px; border-radius: 8px; outline: none; width: 250px;
        }

        /* Stats Cards (Optional candy for eyes) */
        .stats-row { display: grid; grid-template-columns: repeat(3, 1fr); gap: 20px; margin-bottom: 30px; }
        .stat-card { background: linear-gradient(145deg, rgba(255,255,255,0.05) 0%, rgba(255,255,255,0.01) 100%); padding: 20px; border-radius: 12px; border: 1px solid rgba(255,255,255,0.05); text-align: center; }
        .stat-num { font-size: 2rem; font-weight: bold; color: white; display: block; }
        .stat-label { font-size: 0.9rem; color: #888; text-transform: uppercase; letter-spacing: 1px; }

        /* Table Styling */
        .grid-wrapper { background: rgba(20, 20, 35, 0.6); border-radius: 12px; border: 1px solid rgba(255,255,255,0.05); overflow: hidden; }
        .custom-table { width: 100%; border-collapse: collapse; color: #ccc; }
        .custom-table th { background: rgba(255,255,255,0.05); color: var(--neon-purple); padding: 15px; text-align: left; font-size: 0.9rem; }
        .custom-table td { padding: 15px; border-bottom: 1px solid rgba(255,255,255,0.05); vertical-align: middle; }
        .custom-table tr:hover { background: rgba(255,255,255,0.02); }

        /* Badges */
        .badge { padding: 5px 12px; border-radius: 20px; font-size: 0.75rem; font-weight: bold; text-transform: uppercase; }
        .status-Pending { background: rgba(234, 179, 8, 0.15); color: #facc15; border: 1px solid rgba(234, 179, 8, 0.3); } /* Yellow */
        .status-Shortlisted { background: rgba(34, 197, 94, 0.15); color: #4ade80; border: 1px solid rgba(34, 197, 94, 0.3); } /* Green */
        .status-Rejected { background: rgba(239, 68, 68, 0.15); color: #f87171; border: 1px solid rgba(239, 68, 68, 0.3); } /* Red */

        /* Buttons */
        .btn-icon { width: 32px; height: 32px; border-radius: 50%; border: none; cursor: pointer; display: inline-flex; align-items: center; justify-content: center; margin-right: 5px; transition: 0.2s; }
        .btn-resume { background: rgba(96, 165, 250, 0.1); color: #60a5fa; }
        .btn-accept { background: rgba(34, 197, 94, 0.1); color: #22c55e; }
        .btn-reject { background: rgba(239, 68, 68, 0.1); color: #ef4444; }
        
        .btn-icon:hover { transform: scale(1.1); filter: brightness(1.2); }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    
    <div class="app-container">
        
        <h2 style="color:white; margin-bottom:20px;">Candidate Applications</h2>

        <div class="stats-row">
            <div class="stat-card">
                <span class="stat-num" style="color:#facc15"><asp:Label ID="lblPending" runat="server" Text="0"></asp:Label></span>
                <span class="stat-label">Pending Review</span>
            </div>
            <div class="stat-card">
                <span class="stat-num" style="color:#4ade80"><asp:Label ID="lblShortlisted" runat="server" Text="0"></asp:Label></span>
                <span class="stat-label">Shortlisted</span>
            </div>
            <div class="stat-card">
                <span class="stat-num" style="color:#f87171"><asp:Label ID="lblRejected" runat="server" Text="0"></asp:Label></span>
                <span class="stat-label">Rejected</span>
            </div>
        </div>

        <div class="filter-bar">
            <div>
                <span class="filter-label">Filter by Job:</span>
                <asp:DropDownList ID="ddlJobs" runat="server" CssClass="custom-dropdown" AutoPostBack="true" OnSelectedIndexChanged="ddlJobs_SelectedIndexChanged">
                    <asp:ListItem Text="All Jobs" Value="0"></asp:ListItem>
                </asp:DropDownList>
            </div>
            <asp:Label ID="lblMsg" runat="server" ForeColor="#4ade80"></asp:Label>
        </div>

        <div class="grid-wrapper">
            <asp:GridView ID="gvApp" runat="server" CssClass="custom-table" AutoGenerateColumns="False" 
                DataKeyNames="ApplicationID" OnRowCommand="gvApp_RowCommand" GridLines="None" EmptyDataText="No applications found.">
                
                <Columns>
                    <asp:TemplateField HeaderText="Candidate Details">
                        <ItemTemplate>
                            <div style="font-weight:bold; color:white; font-size:1rem;"><%# Eval("CandidateName") %></div>
                            <div style="font-size:0.85rem; color:#888;">
                                <i class="fas fa-envelope"></i> <%# Eval("Email") %> <br />
                                <i class="fas fa-phone"></i> <%# Eval("Phone") %>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:BoundField DataField="JobTitle" HeaderText="Applied For" />

                    <asp:TemplateField HeaderText="Applied On">
                        <ItemTemplate>
                            <%# Convert.ToDateTime(Eval("AppliedDate")).ToString("dd MMM yyyy") %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <span class='badge status-<%# Eval("Status") %>'>
                                <%# Eval("Status") %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnResume" runat="server" CommandName="DownloadResume" CommandArgument='<%# Eval("ResumePath") %>' CssClass="btn-icon btn-resume" ToolTip="View Resume">
                                <i class="fas fa-file-alt"></i>
                            </asp:LinkButton>

                            <asp:LinkButton ID="btnShortlist" runat="server" CommandName="Shortlist" CommandArgument='<%# Eval("ApplicationID") %>' CssClass="btn-icon btn-accept" ToolTip="Shortlist Candidate" Visible='<%# Eval("Status").ToString() == "Pending" %>'>
                                <i class="fas fa-check"></i>
                            </asp:LinkButton>

                            <asp:LinkButton ID="btnReject" runat="server" CommandName="Reject" CommandArgument='<%# Eval("ApplicationID") %>' CssClass="btn-icon btn-reject" ToolTip="Reject Candidate" Visible='<%# Eval("Status").ToString() == "Pending" %>'>
                                <i class="fas fa-times"></i>
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>

            </asp:GridView>
        </div>

    </div>
</asp:Content>
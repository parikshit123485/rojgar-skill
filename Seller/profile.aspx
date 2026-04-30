<%@ Page Title="Company Profile" Language="C#" MasterPageFile="~/Seller/sellerhome.master" AutoEventWireup="true" CodeFile="profile.aspx.cs" Inherits="Seller_profile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        .profile-container { max-width: 900px; margin: 0 auto; }

        /* --- Profile Header Card --- */
        .profile-header-card {
            background: linear-gradient(145deg, rgba(20, 20, 35, 0.9) 0%, rgba(20, 20, 35, 0.6) 100%);
            border: 1px solid rgba(255,255,255,0.05);
            border-radius: 16px;
            padding: 40px;
            text-align: center;
            margin-bottom: 30px;
            position: relative;
            overflow: hidden;
        }
        
        /* Background Glow Effect */
        .profile-header-card::before {
            content: ''; position: absolute; top: -50%; left: -50%; width: 200%; height: 200%;
            background: radial-gradient(circle, rgba(168, 85, 247, 0.1) 0%, transparent 70%);
            z-index: 0; pointer-events: none;
        }

        .profile-avatar {
            width: 100px; height: 100px; margin: 0 auto 15px;
            background: #1e1e2d; border-radius: 50%;
            display: flex; align-items: center; justify-content: center;
            font-size: 3rem; color: var(--neon-purple);
            border: 2px solid rgba(168, 85, 247, 0.5);
            box-shadow: 0 0 20px rgba(168, 85, 247, 0.3);
            position: relative; z-index: 1;
        }

        .profile-title { color: white; font-size: 1.8rem; font-weight: 700; position: relative; z-index: 1; margin-bottom: 5px; }
        .profile-subtitle { color: #888; font-size: 0.9rem; position: relative; z-index: 1; }

        /* --- Form Section --- */
        .form-grid {
            display: grid; grid-template-columns: 1fr 1fr; gap: 25px;
            background: rgba(20, 20, 35, 0.6); padding: 30px; border-radius: 16px;
            border: 1px solid rgba(255,255,255,0.05);
        }

        .form-group { margin-bottom: 15px; }
        .form-label { display: block; color: #ccc; margin-bottom: 8px; font-size: 0.9rem; font-weight: 500; }
        
        .form-control {
            width: 100%; padding: 12px 15px;
            background: rgba(15, 16, 32, 0.8);
            border: 1px solid rgba(255,255,255,0.1);
            border-radius: 8px; color: white;
            font-size: 0.95rem; outline: none; transition: 0.3s;
        }
        .form-control:focus { border-color: var(--neon-purple); box-shadow: 0 0 10px rgba(168, 85, 247, 0.2); }
        
        /* Readonly Field Style */
        .form-control[readonly] { background: rgba(255,255,255,0.02); color: #666; cursor: not-allowed; border-color: transparent; }

        .full-width { grid-column: span 2; }

        .btn-save {
            grid-column: span 2;
            background: linear-gradient(135deg, #8B5CF6 0%, #C084FC 100%);
            color: white; border: none; padding: 15px; border-radius: 50px;
            font-weight: bold; font-size: 1rem; cursor: pointer;
            box-shadow: 0 4px 15px rgba(139, 92, 246, 0.4);
            transition: 0.3s; margin-top: 10px;
        }
        .btn-save:hover { transform: translateY(-2px); box-shadow: 0 6px 20px rgba(139, 92, 246, 0.6); }

        @media (max-width: 768px) { .form-grid { grid-template-columns: 1fr; } .full-width { grid-column: span 1; } .btn-save { grid-column: span 1; } }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    
    <div class="profile-container">
        
        <div class="profile-header-card">
            <div class="profile-avatar">
                <i class="fas fa-building"></i>
            </div>
            <h2 class="profile-title"><asp:Label ID="lblDisplayCompany" runat="server"></asp:Label></h2>
            <p class="profile-subtitle">Manage your company details and contact info.</p>
        </div>

        <div class="form-grid">
            
            <div class="full-width">
                <asp:Label ID="lblMsg" runat="server" Visible="false" style="display:block; padding:10px; border-radius:8px; text-align:center; margin-bottom:10px;"></asp:Label>
            </div>

            <div class="form-group">
                <label class="form-label">Company Name</label>
                <asp:TextBox ID="txtCompany" runat="server" CssClass="form-control"></asp:TextBox>
            </div>

            <div class="form-group">
                <label class="form-label">Email Address (Locked)</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
            </div>

            <div class="form-group">
                <label class="form-label">Phone Number</label>
                <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="+91 ..."></asp:TextBox>
            </div>

            <div class="form-group">
                <label class="form-label">Website URL</label>
                <asp:TextBox ID="txtWebsite" runat="server" CssClass="form-control" placeholder="https://..."></asp:TextBox>
            </div>

            <div class="form-group full-width">
                <label class="form-label">Office Address</label>
                <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" Rows="4" CssClass="form-control" placeholder="Enter full office address..."></asp:TextBox>
            </div>

            <asp:Button ID="btnSave" runat="server" Text="Save Changes" CssClass="btn-save" OnClick="btnSave_Click" />

        </div>
    </div>

</asp:Content>
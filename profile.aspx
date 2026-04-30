<%@ Page Title="My Profile" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="profile.aspx.cs" Inherits="profile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        /* --- Layout & Glassmorphism --- */
        :root { --glass-bg: rgba(255, 255, 255, 0.03); --glass-border: rgba(255, 255, 255, 0.1); }
        .profile-container { max-width: 1100px; margin: 0 auto; padding: 20px; }
        .profile-header-card { background: var(--glass-bg); border: 1px solid var(--glass-border); border-radius: 20px; overflow: hidden; margin-bottom: 25px; position: relative; backdrop-filter: blur(10px); }
        .banner-img { height: 180px; width: 100%; background: linear-gradient(135deg, #4f46e5, #9333ea); position: relative; }
        .profile-info-section { padding: 20px 30px 30px; position: relative; display: flex; justify-content: space-between; align-items: flex-end; flex-wrap: wrap; }
        .profile-img-container { width: 150px; height: 150px; border-radius: 50%; border: 5px solid #0f1020; overflow: hidden; position: absolute; top: -75px; left: 30px; background: #222; }
        .profile-img { width: 100%; height: 100%; object-fit: cover; }
        .info-text { margin-left: 170px; margin-top: 10px; flex: 1; }
        .user-name { font-size: 2rem; color: white; margin: 0; font-weight: 700; }
        .user-location { color: var(--neon-blue); font-size: 0.9rem; margin-top: 5px; display: inline-flex; align-items: center; gap: 5px; }
        
        /* --- Content Cards --- */
        .profile-grid { display: grid; grid-template-columns: 2.2fr 1fr; gap: 25px; }
        .section-card { background: #0f1020; border: 1px solid var(--glass-border); border-radius: 16px; padding: 25px; margin-bottom: 25px; }
        .section-title { font-size: 1.3rem; color: white; margin-bottom: 15px; border-left: 4px solid #8B5CF6; padding-left: 10px; }
        .about-text { color: #ccc; line-height: 1.7; font-size: 0.95rem; white-space: pre-line; }
        
        .btn-edit { background: linear-gradient(135deg, #8B5CF6 0%, #C084FC 100%); border: none; color: white !important; padding: 10px 25px; border-radius: 30px; font-weight: 600; cursor: pointer; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="profile-container">
        <div class="profile-header-card">
            <div class="banner-img"></div>
            <div class="profile-info-section">
                <div class="profile-img-container">
                    <asp:Image ID="imgProfile" runat="server" CssClass="profile-img" ImageUrl="~/imgs/default-user.png" />
                </div>
                <div class="info-text">
                    <h1 class="user-name"><asp:Literal ID="litFullName" runat="server"></asp:Literal> <i class="fas fa-check-circle" style="color:#60A5FA;"></i></h1>
                    <p style="color:#94A3B8;"><asp:Literal ID="litJobCategory" runat="server"></asp:Literal></p>
                    <p class="user-location"><i class="fas fa-map-marker-alt"></i> <asp:Literal ID="litCity" runat="server"></asp:Literal>, India</p>
                </div>
                <div class="header-actions">
                    <a href="editprofile.aspx" class="btn-edit">Edit Profile</a>
                </div>
            </div>
        </div>

        <div class="profile-grid">
            <div class="main-col">
                <div class="section-card">
                    <div class="section-title">About Me</div>
                    <p class="about-text"><asp:Literal ID="litAbout" runat="server" Text="No details provided."></asp:Literal></p>
                </div>

                <div class="section-card">
                    <div class="section-title">Education</div>
                    <p class="about-text"><asp:Literal ID="litEducation" runat="server" Text="Update profile to add education details."></asp:Literal></p>
                </div>

                <div class="section-card">
                    <div class="section-title">Experience</div>
                    <p class="about-text"><asp:Literal ID="litExperience" runat="server" Text="No experience history added yet."></asp:Literal></p>
                </div>
            </div>

            <div class="side-col">
                <div class="section-card" style="text-align:center;">
                    <div class="section-title" style="text-align:left;">Resume</div>
                    <i class="fas fa-file-pdf" style="font-size:3rem; color:#ef4444; margin: 15px 0;"></i>
                    <h5 style="color:white;"><asp:Literal ID="litResumeName" runat="server" Text="No Resume Uploaded"></asp:Literal></h5>
                    <asp:HyperLink ID="lnkDownloadResume" runat="server" Target="_blank" style="color:#10b981; font-weight:600; display:block; margin-top:10px;" Visible="false">
                        <i class="fas fa-download"></i> Download PDF
                    </asp:HyperLink>
                </div>

                <div class="section-card">
                    <div class="section-title">Contact Info</div>
                    <p style="margin-bottom:10px;"><i class="fas fa-envelope" style="color:#60A5FA;"></i> <asp:Literal ID="litEmail" runat="server"></asp:Literal></p>
                    <p style="margin-bottom:10px;"><i class="fas fa-phone" style="color:#60A5FA;"></i> <asp:Literal ID="litPhone" runat="server"></asp:Literal></p>
                    <p><i class="fas fa-chart-line" style="color:#60A5FA;"></i> Profile Score: <asp:Literal ID="litScore" runat="server"></asp:Literal>%</p>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
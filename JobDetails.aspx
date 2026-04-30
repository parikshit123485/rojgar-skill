<%@ Page Title="Job Details" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="JobDetails.aspx.cs" Inherits="jobdetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        .job-details-container { max-width: 1200px; margin: 0 auto; padding: 20px 0; font-family: 'Segoe UI', sans-serif; color: #333; }
        .breadcrumb-nav { margin-bottom: 20px; font-size: 14px; color: #6c757d; }
        .breadcrumb-list { list-style: none; padding: 0; margin: 0; display: flex; align-items: center; }
        .breadcrumb-item a { text-decoration: none; color: #6c5ce7; transition: color 0.2s; font-weight: 600; }
        .breadcrumb-separator { margin: 0 12px; color: #d1d1d1; }
        .job-header { background-color: #fff; padding: 30px; border-radius: 8px; box-shadow: 0 4px 12px rgba(0,0,0,0.08); margin-bottom: 25px; display: flex; justify-content: space-between; align-items: center; border-left: 5px solid #6c5ce7; }
        .btn-apply { background-color: #6c5ce7; color: white; padding: 12px 25px; text-decoration: none; border-radius: 4px; font-weight: 600; border: none; cursor: pointer; transition: 0.3s; text-transform: uppercase; }
        .btn-apply:hover { background-color: #5034a3; transform: translateY(-2px); }
        .content-grid { display: grid; grid-template-columns: 70% 28%; gap: 2%; }
        .main-card, .sidebar-card { background: #fff; padding: 30px; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,0.05); margin-bottom: 20px; border: 1px solid #eee; }
        .section-title { border-bottom: 2px solid #f0f2f5; padding-bottom: 15px; color: #2c3e50; font-size: 20px; font-weight: 700; }
        .tag { background: #f0f2f5; color: #555; padding: 6px 12px; border-radius: 20px; font-size: 12px; font-weight: 600; margin-right: 5px; display: inline-block; }
        .info-label { display: block; font-weight: 600; color: #95a5a6; font-size: 11px; text-transform: uppercase; }
        .info-value { display: block; font-weight: 600; color: #34495e; font-size: 14px; margin-bottom: 10px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="job-details-container">
        <nav class="breadcrumb-nav">
            <ul class="breadcrumb-list">
                <li class="breadcrumb-item"><a href="Default.aspx">Home</a></li>
                <li class="breadcrumb-separator"><i class="fa fa-angle-right"></i></li>
                <li class="breadcrumb-item"><a href="SearchJobs.aspx">Jobs</a></li>
                <li class="breadcrumb-separator"><i class="fa fa-angle-right"></i></li>
                <li class="breadcrumb-item active"><asp:Label ID="lblBreadcrumbCurrent" runat="server"></asp:Label></li>
            </ul>
        </nav>

        <div class="job-header">
            <div class="header-left">
                <h1 style="margin:0;"><asp:Label ID="lblJobTitle" runat="server"></asp:Label></h1>
                <div style="color:#7f8c8d;"><asp:Label ID="lblCompanyName" runat="server"></asp:Label></div>
                <div style="color:#3498db;"><asp:Label ID="lblLocation" runat="server"></asp:Label> (<asp:Label ID="lblJobType" runat="server"></asp:Label>)</div>
            </div>
            <div class="header-right">
                <asp:Button ID="btnApplyTop" runat="server" Text="Apply For Job" CssClass="btn-apply" OnClick="btnApplyTop_Click" />
            </div>
        </div>

        <div class="content-grid">
            <div class="main-content">
                <div class="main-card">
                    <h2 class="section-title">Job Description</h2>
                    <asp:Literal ID="litDescription" runat="server"></asp:Literal>
                    
                    <h2 class="section-title" style="margin-top:30px;">Key Responsibilities</h2>
                    <asp:Literal ID="litResponsibilities" runat="server"></asp:Literal>
                </div>
                <div class="main-card">
                    <h2 class="section-title">About the Company</h2>
                    <asp:Literal ID="litCompanyAbout" runat="server"></asp:Literal>
                </div>
            </div>

            <div class="sidebar">
                <div class="sidebar-card">
                    <span class="info-label">Date Posted</span>
                    <asp:Label ID="lblPostedDate" runat="server" CssClass="info-value"></asp:Label>
                    
                    <span class="info-label">Category</span>
                    <asp:Label ID="lblCategory" runat="server" CssClass="info-value"></asp:Label>
                    
                    <span class="info-label">Experience</span>
                    <asp:Label ID="lblExperience" runat="server" CssClass="info-value"></asp:Label>
                    
                    <span class="info-label">Salary (LPA)</span>
                    <asp:Label ID="lblSalary" runat="server" CssClass="info-value"></asp:Label>

                </div>

                <div class="sidebar-card">
                    <h3 class="info-label">Required Skills</h3>
                    <div style="margin-top:10px;">
                        <asp:Literal ID="litSkills" runat="server"></asp:Literal>
                    </div>
                </div>

                <div class="sidebar-card">
                    <span class="info-label">Contact Email</span>
                    <asp:Label ID="lblContactEmail" runat="server" CssClass="info-value"></asp:Label>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
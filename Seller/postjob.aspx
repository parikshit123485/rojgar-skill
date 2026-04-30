<%@ Page Title="Post a New Job" Language="C#" MasterPageFile="~/Seller/sellerhome.master" AutoEventWireup="true" CodeFile="postjob.aspx.cs" Inherits="Seller_postjob" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        .form-card { background: #15152a; border: 1px solid rgba(255,255,255,0.05); padding: 30px; border-radius: 16px; margin-top: 20px; }
        .form-control { background: rgba(255,255,255,0.05); border: 1px solid #333; color: white; border-radius: 8px; padding: 10px; width: 100%; margin-bottom: 15px; }
        .btn-publish { background: linear-gradient(135deg, #8B5CF6 0%, #C084FC 100%); color: white; border: none; padding: 12px 30px; border-radius: 8px; font-weight: 600; cursor: pointer; width: 100%; }
        label { color: #94A3B8; margin-bottom: 8px; display: block; font-size: 0.9rem; }
        /* Dropdown ka background aur text color sahi karne ke liye */
.form-control { 
    background: #0a0a15 !important; /* Dark Black Background */
    border: 1px solid #333; 
    color: white !important; 
    border-radius: 8px; 
    padding: 10px; 
    width: 100%; 
    margin-bottom: 15px;
    appearance: none; /* Default arrow ko hatane ke liye (optional) */
}

/* Dropdown ke andar ke options ko black karne ke liye */
.form-control option {
    background-color: #0a0a15;
    color: white;
    padding: 10px;
}

/* Focus hone par border color change */
.form-control:focus {
    border-color: #A855F7;
    outline: none;
    box-shadow: 0 0 10px rgba(168, 85, 247, 0.2);
}
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div style="max-width: 800px; margin: 0 auto; padding: 20px;">
        <h2 style="color:white;">Post a New Job</h2>
        <asp:Label ID="lblMsg" runat="server" style="display:block; margin-bottom:10px;"></asp:Label>

        <div class="form-card">
            <label>Job Title</label>
            <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" placeholder="e.g. Senior .NET Developer"></asp:TextBox>

            <div style="display:flex; gap:20px;">
                <div style="flex:1;">
                    <label>Company Name</label>
                    <asp:TextBox ID="txtCompanyName" runat="server" CssClass="form-control" placeholder="e.g. Tech Solution Pvt Ltd"></asp:TextBox>
                </div>
                <div style="flex:1;">
                    <label>Contact Email</label>
                    <asp:TextBox ID="txtContactEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="e.g. careers@tech.com"></asp:TextBox>
                </div>
            </div>

            <div style="display:flex; gap:20px;">
                <div style="flex:1;">
                    <label>Job Category</label>
                    <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-control"></asp:DropDownList>
                </div>
                <div style="flex:1;">
                    <label>Job Type</label>
                    <asp:DropDownList ID="ddlType" runat="server" CssClass="form-control">
                        <asp:ListItem Text="Full Time" Value="Full Time"></asp:ListItem>
                        <asp:ListItem Text="Part Time" Value="Part Time"></asp:ListItem>
                        <asp:ListItem Text="Remote" Value="Remote"></asp:ListItem>
                        <asp:ListItem Text="Internship" Value="Internship"></asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>

            <div style="display:flex; gap:20px;">
                <div style="flex:1;">
                    <label>Min Salary (LPA)</label>
                    <asp:TextBox ID="txtMinSal" runat="server" CssClass="form-control" placeholder="e.g. 5"></asp:TextBox>
                </div>
                <div style="flex:1;">
                    <label>Max Salary (LPA)</label>
                    <asp:TextBox ID="txtMaxSal" runat="server" CssClass="form-control" placeholder="e.g. 12"></asp:TextBox>
                </div>
            </div>

            <label>Location</label>
            <asp:TextBox ID="txtLocation" runat="server" CssClass="form-control" placeholder="e.g. Mumbai, Remote"></asp:TextBox>

            <label>Experience Required</label>
            <asp:DropDownList ID="ddlExperience" runat="server" CssClass="form-control">
                <asp:ListItem Text="Fresher" Value="Fresher"></asp:ListItem>
                <asp:ListItem Text="1-3 Years" Value="1-3 Years"></asp:ListItem>
                <asp:ListItem Text="3-5 Years" Value="3-5 Years"></asp:ListItem>
                <asp:ListItem Text="5+ Years" Value="5+ Years"></asp:ListItem>
            </asp:DropDownList>

            <label>Skills (Comma separated)</label>
            <asp:TextBox ID="txtSkills" runat="server" CssClass="form-control" placeholder="C#, SQL, ASP.NET"></asp:TextBox>

            <label>Job Description</label>
            <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Brief intro..."></asp:TextBox>

            <label>Key Responsibilities (Bullets)</label>
            <asp:TextBox ID="txtResponsibilities" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4" placeholder="• Work on API..."></asp:TextBox>

            <label>About Company</label>
            <asp:TextBox ID="txtCompanyAbout" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Company mission..."></asp:TextBox>

            <label>Application Deadline</label>
            <asp:TextBox ID="txtDeadline" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>

            <asp:Button ID="btnPublish" runat="server" Text="Publish Job" CssClass="btn-publish" OnClick="btnPublish_Click" />
        </div>
    </div>
</asp:Content>
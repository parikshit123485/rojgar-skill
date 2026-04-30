<%@ Page Title="Edit Profile" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="editprofile.aspx.cs" Inherits="editprofile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        .edit-container { max-width: 900px; margin: 40px auto; padding: 20px; }
        .glass-card { background: rgba(255, 255, 255, 0.03); border: 1px solid rgba(255, 255, 255, 0.1); border-radius: 20px; padding: 40px; backdrop-filter: blur(15px); }
        .form-group { margin-bottom: 25px; }
        .form-label { display: block; color: #94A3B8; margin-bottom: 8px; font-size: 0.9rem; }
        .form-control { width: 100%; background: rgba(255, 255, 255, 0.05); border: 1px solid rgba(255, 255, 255, 0.1); border-radius: 10px; padding: 12px; color: white; outline: none; }
        .form-control:focus { border-color: #8B5CF6; box-shadow: 0 0 10px rgba(139, 92, 246, 0.2); }
        .btn-update { background: linear-gradient(135deg, #8B5CF6 0%, #C084FC 100%); border: none; color: white; padding: 15px 40px; border-radius: 30px; font-weight: 600; cursor: pointer; width: 100%; margin-top: 20px; }
        .section-divider { border-bottom: 1px solid rgba(255, 255, 255, 0.1); margin: 30px 0; padding-bottom: 10px; color: #8B5CF6; font-weight: 600; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="edit-container">
        <div class="glass-card">
            <h2 style="color:white; margin-bottom:30px;"><i class="fas fa-user-edit"></i> Edit Your Profile</h2>
            
            <asp:Label ID="lblMsg" runat="server" style="display:block; margin-bottom:20px;"></asp:Label>

            <div class="row">
                <div class="section-divider">Basic Information</div>
                <div class="form-group">
                    <label class="form-label">Full Name</label>
                    <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
                <div class="form-group col-md-6">
                    <label class="form-label">Phone Number</label>
                    <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
                <div class="form-group col-md-6">
                    <label class="form-label">City</label>
                    <asp:TextBox ID="txtCity" runat="server" CssClass="form-control"></asp:TextBox>
                </div>

                <div class="section-divider">Professional Details</div>
                <div class="form-group">
                    <label class="form-label">Job Category</label>
                    <asp:TextBox ID="txtCategory" runat="server" CssClass="form-control" placeholder="e.g. Web Developer, Designer"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label class="form-label">About Me</label>
                    <asp:TextBox ID="txtAbout" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label class="form-label">Education Details</label>
                    <asp:TextBox ID="txtEducation" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label class="form-label">Experience Details</label>
                    <asp:TextBox ID="txtExperience" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3"></asp:TextBox>
                </div>

                <div class="section-divider">Media & Documents</div>
                <div class="row">
                    <div class="form-group col-md-6">
                        <label class="form-label">Profile Image</label>
                        <asp:FileUpload ID="fuProfile" runat="server" CssClass="form-control" />
                    </div>
                    <div class="form-group col-md-6">
                        <label class="form-label">Resume (PDF Only)</label>
                        <asp:FileUpload ID="fuResume" runat="server" CssClass="form-control" />
                    </div>
                </div>

                <asp:Button ID="btnUpdate" runat="server" Text="Save Changes" CssClass="btn-update" OnClick="btnUpdate_Click" />
            </div>
        </div>
    </div>
</asp:Content>
<%@ Page Title="Edit Job" Language="C#" MasterPageFile="~/Seller/sellerhome.master" AutoEventWireup="true" CodeFile="editjob.aspx.cs" Inherits="Seller_editjob" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        .edit-container { max-width: 800px; margin: 0 auto; padding: 30px; }
        .edit-card { background: rgba(20, 20, 35, 0.8); border: 1px solid rgba(255,255,255,0.1); padding: 30px; border-radius: 12px; }
        .form-group { margin-bottom: 20px; }
        .form-label { display: block; color: #ccc; margin-bottom: 5px; }
        .form-control { width: 100%; padding: 10px; background: #0f1020; border: 1px solid #444; color: white; border-radius: 5px; }
        .btn-update { background: #8B5CF6; color: white; border: none; padding: 10px 25px; border-radius: 20px; cursor: pointer; font-weight: bold; }
        .btn-cancel { color: #ccc; text-decoration: none; margin-right: 15px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="edit-container">
        <div class="edit-card">
            <h2 style="color:white; margin-bottom:20px;">Edit Job Details</h2>

            <div class="form-group">
                <label class="form-label">Job Status</label>
                <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control">
                    <asp:ListItem Text="Active" Value="Active"></asp:ListItem>
                    <asp:ListItem Text="Closed" Value="Closed"></asp:ListItem>
                </asp:DropDownList>
            </div>

            <div class="form-group">
                <label class="form-label">Job Title</label>
                <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control"></asp:TextBox>
            </div>

            <div class="form-group">
                <label class="form-label">Location</label>
                <asp:TextBox ID="txtLocation" runat="server" CssClass="form-control"></asp:TextBox>
            </div>

            <div class="form-group">
                <label class="form-label">Min Salary (LPA)</label>
                <asp:TextBox ID="txtMinSal" runat="server" CssClass="form-control"></asp:TextBox>
            </div>

             <div class="form-group">
                <label class="form-label">Max Salary (LPA)</label>
                <asp:TextBox ID="txtMaxSal" runat="server" CssClass="form-control"></asp:TextBox>
            </div>

            <div class="form-group">
                <label class="form-label">Description</label>
                <asp:TextBox ID="txtDesc" runat="server" TextMode="MultiLine" Height="100" CssClass="form-control"></asp:TextBox>
            </div>
            
            <div class="form-group">
                <label class="form-label">Deadline</label>
                <asp:TextBox ID="txtDeadline" runat="server" TextMode="Date" CssClass="form-control"></asp:TextBox>
            </div>

            <div style="margin-top:20px;">
                <a href="myjobs.aspx" class="btn-cancel">Cancel</a>
                <asp:Button ID="btnUpdate" runat="server" Text="Update Job" CssClass="btn-update" OnClick="btnUpdate_Click" />
            </div>
        </div>
    </div>
</asp:Content>
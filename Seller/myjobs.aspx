<%@ Page Title="Manage My Jobs" Language="C#" MasterPageFile="~/Seller/sellerhome.master" AutoEventWireup="true" CodeFile="myjobs.aspx.cs" Inherits="Seller_myjobs" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />

    <style>
        .manage-container { max-width: 1200px; margin: 0 auto; padding: 20px; }
        
        .header-section { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; border-bottom: 1px solid rgba(255,255,255,0.1); padding-bottom: 15px; }
        .header-section h2 { color: white; margin: 0; }
        .btn-add { background: linear-gradient(135deg, #8B5CF6 0%, #C084FC 100%); color: white; padding: 10px 20px; border-radius: 30px; text-decoration: none; font-weight: bold; }

        .grid-wrapper { background: rgba(20, 20, 35, 0.6); border-radius: 12px; border: 1px solid rgba(255,255,255,0.05); overflow: hidden; }
        .custom-table { width: 100%; border-collapse: collapse; color: #ccc; }
        .custom-table th { background: rgba(255,255,255,0.05); color: #C084FC; padding: 15px; text-align: left; }
        .custom-table td { padding: 15px; border-bottom: 1px solid rgba(255,255,255,0.05); }
        .custom-table tr:hover { background: rgba(255,255,255,0.02); }

        .badge { padding: 5px 10px; border-radius: 15px; font-size: 0.8rem; font-weight: bold; }
        .badge-active { background: rgba(34, 197, 94, 0.15); color: #4ade80; border: 1px solid #22c55e; }
        .badge-closed { background: rgba(239, 68, 68, 0.15); color: #f87171; border: 1px solid #ef4444; }

        .action-btn { margin-right: 10px; font-size: 1.1rem; cursor: pointer; border: none; background: none; }
        .btn-edit { color: #60a5fa; }
        .btn-del { color: #f87171; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="manage-container">
        
        <div class="header-section">
            <h2>My Posted Jobs</h2>
            <a href="postjob.aspx" class="btn-add"><i class="fas fa-plus"></i> Post New</a>
        </div>

        <asp:Label ID="lblMsg" runat="server" Visible="false" style="padding:10px; display:block; margin-bottom:10px; border-radius:5px;"></asp:Label>

        <div class="grid-wrapper">
            <asp:GridView ID="gvJobs" runat="server" CssClass="custom-table" AutoGenerateColumns="False" 
                DataKeyNames="JobID" OnRowCommand="gvJobs_RowCommand" OnRowDeleting="gvJobs_RowDeleting"
                GridLines="None" EmptyDataText="No jobs posted yet.">
                
                <Columns>
                    <asp:BoundField DataField="JobID" HeaderText="#" ItemStyle-Width="50px" />
                    
                    <asp:TemplateField HeaderText="Job Title">
                        <ItemTemplate>
                            <div style="color:white; font-weight:bold;"><%# Eval("JobTitle") %></div>
                            <small><%# Eval("Location") %></small>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:BoundField DataField="Category" HeaderText="Category" />
                    
                    <asp:TemplateField HeaderText="Posted On">
                        <ItemTemplate><%# Convert.ToDateTime(Eval("PostedDate")).ToString("dd MMM yyyy") %></ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <span class='badge <%# Eval("Status").ToString() == "Active" ? "badge-active" : "badge-closed" %>'>
                                <%# Eval("Status") %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditJob" CommandArgument='<%# Eval("JobID") %>' CssClass="action-btn btn-edit">
                                <i class="fas fa-edit"></i>
                            </asp:LinkButton>

                            <asp:LinkButton ID="btnDelete" runat="server" CommandName="Delete" CssClass="action-btn btn-del" OnClientClick="return confirm('Are you sure you want to delete this job?');">
                                <i class="fas fa-trash-alt"></i>
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
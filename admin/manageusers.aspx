<%@ Page Title="Manage Users" Language="C#" MasterPageFile="~/Admin/adminmaster.master" AutoEventWireup="true" CodeFile="manageusers.aspx.cs" Inherits="Admin_manageusers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        .page-container { padding: 0 10px; }

        /* --- Table Design (Matching Admin Theme) --- */
        .grid-card {
            background: rgba(20, 20, 35, 0.6);
            border: 1px solid rgba(255,255,255,0.05);
            border-radius: 16px;
            overflow: hidden; /* Rounded corners for table */
            box-shadow: 0 4px 20px rgba(0,0,0,0.2);
        }

        .custom-table { width: 100%; border-collapse: collapse; color: #ccc; }
        
        .custom-table th {
            background: rgba(255,255,255,0.05);
            color: var(--neon-purple);
            text-align: left;
            padding: 15px;
            font-size: 0.9rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            border-bottom: 2px solid rgba(255,255,255,0.1);
        }

        .custom-table td {
            padding: 15px;
            border-bottom: 1px solid rgba(255,255,255,0.05);
            font-size: 0.95rem;
            vertical-align: middle;
        }

        .custom-table tr:hover { background: rgba(255,255,255,0.02); }

        /* --- Badges & Icons --- */
        .cat-badge {
            background: rgba(96, 165, 250, 0.15);
            color: #60a5fa;
            border: 1px solid rgba(96, 165, 250, 0.3);
            padding: 4px 10px;
            border-radius: 20px;
            font-size: 0.8rem;
            margin-right: 5px;
            display: inline-block;
            margin-bottom: 2px;
        }

        .btn-delete {
            color: #f87171;
            background: rgba(239, 68, 68, 0.1);
            border: none;
            padding: 8px 12px;
            border-radius: 8px;
            cursor: pointer;
            transition: 0.3s;
        }
        .btn-delete:hover { background: #f87171; color: white; }

        .header-flex { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    
    <div class="page-container">
        <div class="header-flex">
            <h2 style="color:white; margin:0;">User Management</h2>
            <div style="color:#888;">Total Users: <asp:Label ID="lblCount" runat="server" Text="0" Font-Bold="true" ForeColor="White"></asp:Label></div>
        </div>

        <asp:Label ID="lblMsg" runat="server" Visible="false" style="display:block; margin-bottom:15px; text-align:center;"></asp:Label>

        <div class="grid-card">
            <asp:GridView ID="gvUsers" runat="server" CssClass="custom-table" 
                AutoGenerateColumns="False" DataKeyNames="SeekerID"
                OnRowDeleting="gvUsers_RowDeleting" GridLines="None" 
                EmptyDataText="No users found in database.">
                
                <Columns>
                    <asp:BoundField DataField="SeekerID" HeaderText="#" ItemStyle-Width="50px" />

                    <asp:TemplateField HeaderText="User Details">
                        <ItemTemplate>
                            <div style="font-weight:bold; color:white; font-size:1rem;">
                                <%# Eval("FullName") %>
                            </div>
                            <div style="font-size:0.85rem; color:#888;">
                                <i class="fas fa-envelope"></i> <%# Eval("Email") %>
                            </div>
                            <div style="font-size:0.85rem; color:#888;">
                                <i class="fas fa-phone"></i> <%# Eval("Phone") %>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:BoundField DataField="City" HeaderText="Location" />

                    <asp:TemplateField HeaderText="Selected Categories">
                        <ItemTemplate>
                            <%# FormatCategories(Eval("JobCategory")) %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Progress">
                        <ItemTemplate>
                            <span style="color:<%# Convert.ToInt32(Eval("ProfileScore")) >= 80 ? "#4ade80" : "#facc15" %>; font-weight:bold;">
                                <%# Eval("ProfileScore") %>%
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Action" ItemStyle-Width="100px" ItemStyle-HorizontalAlign="Center">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnDelete" runat="server" CommandName="Delete" CssClass="btn-delete" 
                                OnClientClick="return confirm('Are you sure you want to delete this user?');" ToolTip="Delete User">
                                <i class="fas fa-trash-alt"></i>
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>

                </Columns>
            </asp:GridView>
        </div>
    </div>

</asp:Content>
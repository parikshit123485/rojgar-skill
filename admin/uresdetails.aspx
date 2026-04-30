<%@ Page Title="Neural Inbox - Rojgar Skill Admin" Language="C#" MasterPageFile="~/admin/adminmaster.master" AutoEventWireup="true" CodeFile="uresdetails.aspx.cs" Inherits="uresdetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        :root { --p-purple: #8B5CF6; --p-blue: #60A5FA; }
        
        .admin-container { padding: 30px; }
        .dashboard-title { font-size: 2.2rem; font-weight: 900; color: #fff; margin-bottom: 30px; letter-spacing: -1px; }
        .gradient-text { background: linear-gradient(135deg, var(--p-purple), var(--p-blue)); -webkit-background-clip: text; -webkit-text-fill-color: transparent; }

        /* --- Premium Table Design --- */
        .table-wrapper { 
            background: rgba(255, 255, 255, 0.02); 
            border: 1px solid rgba(255, 255, 255, 0.08); 
            backdrop-filter: blur(20px); 
            border-radius: 25px; 
            padding: 20px; 
            overflow-x: auto; /* Responsive Table */
            box-shadow: 0 20px 50px rgba(0,0,0,0.5);
        }

        .custom-table { width: 100%; border-collapse: collapse; color: #e2e8f0; }
        .custom-table th { 
            text-align: left; padding: 18px; 
            border-bottom: 1px solid rgba(139, 92, 246, 0.2);
            color: var(--p-blue); font-size: 0.85rem; 
            text-transform: uppercase; letter-spacing: 1px; 
        }
        .custom-table td { padding: 18px; border-bottom: 1px solid rgba(255, 255, 255, 0.03); font-size: 0.95rem; }
        .custom-table tr:hover { background: rgba(139, 92, 246, 0.03); }

        /* Badges for Subjects */
        .badge { padding: 6px 12px; border-radius: 50px; font-size: 0.75rem; font-weight: 700; background: rgba(139, 92, 246, 0.1); color: var(--p-purple); border: 1px solid rgba(139, 92, 246, 0.2); }
        .date-text { color: #64748B; font-size: 0.85rem; }
        .msg-cell { max-width: 300px; color: #94A3B8; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="admin-container">
        <h1 class="dashboard-title">Incoming <span class="gradient-text">Neural Signals</span></h1>

        <div class="table-wrapper">
            <table class="custom-table">
                <thead>
                    <tr>
                        <th>Identity</th>
                        <th>Subject</th>
                        <th>Message Transmission</th>
                        <th>Timestamp</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptInquiries" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td>
                                    <div style="font-weight: 700; color: #fff;"><%# Eval("JD_Name") %></div>
                                    <div style="font-size: 0.8rem; color: #64748B;"><%# Eval("JD_Email") %></div>
                                </td>
                                <td><span class="badge"><%# Eval("JD_Subject") %></span></td>
                                <td class="msg-cell"><%# Eval("JD_Message") %></td>
                                <td class="date-text"><%# Eval("JD_PostedDate", "{0:dd MMM yyyy | hh:mm tt}") %></td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </div>
    </div>
</asp:Content>
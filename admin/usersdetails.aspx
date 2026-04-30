<%@ Page Title="Manage Applications" Language="C#" MasterPageFile="~/admin/adminmaster.master" AutoEventWireup="true" CodeFile="usersdetails.aspx.cs" Inherits="usersdetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <style>
        /* Modern Container */
        .admin-container { padding: 30px; max-width: 1400px; margin: 0 auto; font-family: 'Segoe UI', sans-serif; }
        
        /* Glassmorphism Card */
        .admin-card { 
            background: #0f1020; 
            padding: 40px; 
            border-radius: 30px; 
            border: 1px solid rgba(255, 255, 255, 0.05); 
            box-shadow: 0 25px 50px rgba(0,0,0,0.5);
        }

        /* Premium Multi-Filter Bar */
        .filter-row { 
            display: flex; gap: 20px; flex-wrap: wrap; background: rgba(255,255,255,0.02); 
            padding: 25px; border-radius: 20px; margin-bottom: 35px; align-items: flex-end;
            border: 1px solid rgba(255,255,255,0.03);
        }
        .filter-item { display: flex; flex-direction: column; gap: 8px; flex: 1; min-width: 150px; }
        .filter-item label { color: #a29bfe; font-size: 0.75rem; font-weight: 800; text-transform: uppercase; letter-spacing: 1px; }
        .admin-input { 
            background: #050510; border: 1px solid #333; color: white; 
            padding: 12px; border-radius: 12px; outline: none; transition: 0.3s; width: 100%;
        }
        .admin-input:focus { border-color: #6c5ce7; box-shadow: 0 0 10px rgba(108, 92, 231, 0.2); }

        /* Action Buttons */
        .btn-filter { background: #6c5ce7; color: white; border: none; padding: 12px 25px; border-radius: 12px; cursor: pointer; font-weight: bold; }
        .btn-reset { background: transparent; color: #64748B; border: 1px solid #333; padding: 12px 20px; border-radius: 12px; cursor: pointer; }

        /* GridView Card Design */
        .grid-custom { width: 100%; border-collapse: separate; border-spacing: 0 10px; color: #e2e8f0; }
        .grid-custom th { background: transparent; color: #a29bfe; padding: 15px; text-align: left; font-size: 0.8rem; border-bottom: 2px solid rgba(108,92,231,0.2); }
        .grid-custom tr { background: rgba(255, 255, 255, 0.01); transition: 0.3s; }
        .grid-custom tr:hover { transform: scale(1.01); background: rgba(108, 92, 231, 0.05); }
        .grid-custom td { padding: 18px 15px; border-top: 1px solid rgba(255, 255, 255, 0.03); border-bottom: 1px solid rgba(255, 255, 255, 0.03); }
        
        /* Rounded Corners for Grid Rows */
        .grid-custom td:first-child { border-left: 1px solid rgba(255, 255, 255, 0.03); border-radius: 15px 0 0 15px; }
        .grid-custom td:last-child { border-right: 1px solid rgba(255, 255, 255, 0.03); border-radius: 0 15px 15px 0; }

        /* Status Badges */
        .badge { padding: 6px 14px; border-radius: 20px; font-size: 0.7rem; font-weight: 800; text-transform: uppercase; border: 1px solid; }
        .badge-new { background: rgba(0, 255, 136, 0.05); color: #00ff88; border-color: rgba(0, 255, 136, 0.2); }
        .badge-shortlisted { background: rgba(108, 92, 231, 0.05); color: #a29bfe; border-color: rgba(108, 92, 231, 0.2); }
        .badge-rejected { background: rgba(255, 71, 87, 0.05); color: #ff4757; border-color: rgba(255, 71, 87, 0.2); }

        .btn-cv { background: #6c5ce7; color: white; padding: 8px 15px; border-radius: 10px; text-decoration: none; font-size: 0.8rem; font-weight: 600; display: inline-flex; align-items: center; gap: 8px; }
        .btn-cv:hover { background: #8e7dff; box-shadow: 0 0 15px rgba(108, 92, 231, 0.4); color: white; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="admin-container">
        <div class="admin-card">
            <h2 style="color:white; margin-bottom:10px;">Application <span style="color:#a29bfe;">Dashboard</span></h2>
            <p style="color:#64748B; margin-bottom:30px;">Filter and review candidate resumes for open positions.</p>

            <div class="filter-row">
                <div class="filter-item">
                    <label>Candidate Name</label>
                    <asp:TextBox ID="txtSearchName" runat="server" CssClass="admin-input" placeholder="Search..."></asp:TextBox>
                </div>
                <div class="filter-item">
                    <label>Job Status</label>
                    <asp:DropDownList ID="ddlStatus" runat="server" CssClass="admin-input">
                        <asp:ListItem Text="All Status" Value=""></asp:ListItem>
                        <asp:ListItem Text="New" Value="New"></asp:ListItem>
                        <asp:ListItem Text="Shortlisted" Value="Shortlisted"></asp:ListItem>
                        <asp:ListItem Text="Rejected" Value="Rejected"></asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="filter-item">
                    <label>From Date</label>
                    <asp:TextBox ID="txtDateFrom" runat="server" TextMode="Date" CssClass="admin-input"></asp:TextBox>
                </div>
                <div class="filter-item">
                    <label>To Date</label>
                    <asp:TextBox ID="txtDateTo" runat="server" TextMode="Date" CssClass="admin-input"></asp:TextBox>
                </div>
                <div style="display:flex; gap:12px;">
                    <asp:Button ID="btnApplyFilter" runat="server" Text="Filter" CssClass="btn-filter" OnClick="btnApplyFilter_Click" />
                    <asp:Button ID="btnReset" runat="server" Text="Reset" CssClass="btn-reset" OnClick="btnReset_Click" />
                </div>
            </div>

            <asp:GridView ID="gvApplications" runat="server" AutoGenerateColumns="False" CssClass="grid-custom" GridLines="None" EmptyDataText="No matching applications found.">
                <Columns>
                    <asp:TemplateField HeaderText="Candidate">
                        <ItemTemplate>
                            <div style="display:flex; align-items:center; gap:12px;">
                                <div style='<%# "background:" + GetRandomColor() + "; width:38px; height:38px; border-radius:12px; display:flex; align-items:center; justify-content:center; font-weight:bold; color:white;" %>'>
                                    <%# Eval("FullName").ToString().Substring(0,1) %>
                                </div>
                                <div>
                                    <div style="font-weight:700; color:white;"><%# Eval("FullName") %></div>
                                    <div style="font-size:0.75rem; color:#64748B;"><%# Eval("Email") %></div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:BoundField DataField="JobTitle" HeaderText="Applied For" />
                    <asp:BoundField DataField="Phone" HeaderText="Contact No." />
                    <asp:BoundField DataField="AppliedDate" HeaderText="Date" DataFormatString="{0:dd MMM yyyy}" />
                    
                    <asp:TemplateField HeaderText="Resume">
                        <ItemTemplate>
                            <a href='../<%# Eval("ResumePath") %>' target="_blank" class="btn-cv">
                                <i class="fas fa-file-pdf"></i> View CV
                            </a>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <span class='<%# "badge badge-" + Eval("Status").ToString().ToLower() %>'>
                                <%# Eval("Status") %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
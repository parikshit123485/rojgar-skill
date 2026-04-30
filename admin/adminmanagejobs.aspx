<%@ Page Title="Manage Jobs" Language="C#" MasterPageFile="~/admin/adminmaster.master" AutoEventWireup="true" CodeFile="adminmanagejobs.aspx.cs" Inherits="admin_adminmanagejobs" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        /* GridView Styling to fix the "Broken" look */
        .grid-view { 
            width: 100%; 
            border-collapse: separate; 
            border-spacing: 0 12px; /* Rows ke beech gap */
            color: white; 
            margin-top: 20px; 
        }
        .grid-view th { 
            background: transparent; 
            padding: 15px; 
            text-align: left; 
            color: #A855F7; 
            font-weight: 600;
            border-bottom: 1px solid #333;
        }
        .grid-view td { 
            padding: 15px; 
            background: rgba(255,255,255,0.03); /* Modern translucent look */
            border: none;
            vertical-align: middle;
        }
        /* Rounded Corners for Rows */
        .grid-view tr td:first-child { border-radius: 10px 0 0 10px; }
        .grid-view tr td:last-child { border-radius: 0 10px 10px 0; }

        .manage-card { background: #15152a; border: 1px solid rgba(255,255,255,0.05); padding: 25px; border-radius: 15px; margin-top: 20px; }
        
        .btn-status { 
            padding: 8px 16px; 
            border-radius: 6px; 
            border: none; 
            color: white; 
            font-weight: 600; 
            cursor: pointer; 
            transition: 0.3s;
        }
        .no-data { text-align: center; padding: 50px; color: #94A3B8; font-size: 1.1rem; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="container" style="padding: 30px;">
        <h2 style="color: white;"><i class="fas fa-tasks"></i> Manage All <span style="color:#A855F7;">Jobs</span></h2>
        
        <div class="manage-card" style="display:flex; gap:20px; flex-wrap:wrap; align-items:flex-end;">
            <div style="flex:1; min-width:200px;">
                <label style="color:#aaa; display:block; margin-bottom:8px;">Search Job Title</label>
                <asp:TextBox ID="txtSearchTitle" runat="server" CssClass="form-control" placeholder="Search by title..." 
                    AutoPostBack="true" OnTextChanged="FilterChanged" 
                    style="background:rgba(255,255,255,0.05); border:1px solid #333; color:white; padding:10px; border-radius:8px; width:100%;"></asp:TextBox>
            </div>
            <div style="flex:1; min-width:200px;">
                <label style="color:#aaa; display:block; margin-bottom:8px;">Filter by Date</label>
                <asp:TextBox ID="txtSearchDate" runat="server" TextMode="Date" CssClass="form-control" 
                    AutoPostBack="true" OnTextChanged="FilterChanged" 
                    style="background:rgba(255,255,255,0.05); border:1px solid #333; color:white; padding:10px; border-radius:8px; width:100%;"></asp:TextBox>
            </div>
            <div style="flex:1; min-width:200px;">
                <label style="color:#aaa; display:block; margin-bottom:8px;">Status Filter</label>
                <asp:DropDownList ID="ddlStatusFilter" runat="server" AutoPostBack="true" OnSelectedIndexChanged="FilterChanged" 
                    style="background:#15152a; border:1px solid #333; color:white; padding:10px; border-radius:8px; width:100%;">
                    <asp:ListItem Text="All Jobs" Value="All"></asp:ListItem>
                    <asp:ListItem Text="Pending" Value="Pending"></asp:ListItem>
                    <asp:ListItem Text="Active" Value="Active"></asp:ListItem>
                </asp:DropDownList>
            </div>
        </div>

        <div class="manage-card">
            <asp:GridView ID="gvAllJobs" runat="server" CssClass="grid-view" AutoGenerateColumns="False" 
                DataKeyNames="JobID" OnRowCommand="gvAllJobs_RowCommand" 
                EmptyDataText="<div class='no-data'>No jobs found matching your criteria!</div>" ShowHeaderWhenEmpty="true">
                <Columns>
                    <asp:BoundField DataField="JobID" HeaderText="ID" />
                    <asp:BoundField DataField="JobTitle" HeaderText="Job Title" />
                    <asp:BoundField DataField="Category" HeaderText="Category" />
                    <asp:BoundField DataField="PostedDate" HeaderText="Date" DataFormatString="{0:dd MMM yyyy}" />
                    
                    <asp:TemplateField HeaderText="Current Status">
                        <ItemTemplate>
                            <span style='<%# "font-weight:bold; color:" + (Eval("Status").ToString() == "Pending" ? "#ef4444" : "#22c55e") %>'>
                                <%# Eval("Status") %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Action">
                        <ItemTemplate>
                            <asp:Button ID="btnToggle" runat="server" 
                                Text='<%# Eval("Status").ToString() == "Pending" ? "Approve" : "Make Pending" %>' 
                                CssClass="btn-status"
                                style='<%# "background:" + (Eval("Status").ToString() == "Pending" ? "#22c55e" : "#f59e0b") %>'
                                CommandName="ToggleStatus" CommandArgument='<%# Eval("JobID") + "|" + Eval("Status") %>' />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
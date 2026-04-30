<%@ Page Title="" Language="C#" MasterPageFile="~/admin/adminmaster.master" AutoEventWireup="true" CodeFile="reviewcourses.aspx.cs" Inherits="reviewcourses" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="container-fluid py-4">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 style="color: white; font-weight: 700;">
                <i class="fas fa-user-shield text-primary"></i> Skill Lab Approvals
            </h2>
            
            <%-- Filter Section --%>
            <div class="filter-box d-flex align-items-center gap-3" style="background: rgba(255,255,255,0.05); padding: 10px 20px; border-radius: 10px; border: 1px solid rgba(255,255,255,0.1);">
                <span style="color: #94A3B8; font-size: 0.9rem;">Filter by Status:</span>
                <asp:DropDownList ID="ddlJD_StatusFilter" runat="server" AutoPostBack="true" 
                    OnSelectedIndexChanged="ddlJD_StatusFilter_SelectedIndexChanged"
                    CssClass="form-select border-0 shadow-none" 
                    style="background: #0f1020; color: white; border-radius: 5px; width: 150px;">
                    <asp:ListItem Text="All Items" Value="All"></asp:ListItem>
                    <asp:ListItem Text="Pending" Value="Pending" Selected="True"></asp:ListItem>
                    <asp:ListItem Text="Approved" Value="Approved"></asp:ListItem>
                    <asp:ListItem Text="Rejected" Value="Rejected"></asp:ListItem>
                </asp:DropDownList>
            </div>
        </div>

        <%-- Data Grid --%>
        <div class="card" style="background: #0f1020; border: 1px solid rgba(255,255,255,0.1); border-radius: 15px; overflow: hidden;">
            <div class="table-responsive">
                <asp:GridView ID="gvJD_Review" runat="server" AutoGenerateColumns="False" 
                    CssClass="table table-dark table-hover mb-0 align-middle" 
                    GridLines="None" OnRowCommand="gvJD_Review_RowCommand">
                    <Columns>
                        <asp:TemplateField HeaderText="Resource">
                            <ItemTemplate>
                                <div class="d-flex align-items-center p-2">
                                    <img src='<%# ResolveUrl("~/" + Eval("JD_ThumbPath")) %>' 
                                         style="width: 50px; height: 50px; border-radius: 8px; object-fit: cover; margin-right: 15px; border: 1px solid #333;" />
                                    <div>
                                        <div style="font-weight: 600; color: white;"><%# Eval("JD_ItemTitle") %></div>
                                        <small style="color: #8B5CF6;"><%# Eval("JD_Category") %></small>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>
                        
                        <asp:BoundField DataField="JD_SellerName" HeaderText="Seller" ItemStyle-CssClass="text-muted" />
                        
                        <asp:TemplateField HeaderText="Price">
                            <ItemTemplate>
                                <span style="font-weight: 700; color: #60A5FA;">₹ <%# Eval("JD_Price") %></span>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <span class='badge <%# GetStatusClass(Eval("JD_ApprovalStatus")) %>'>
                                    <%# Eval("JD_ApprovalStatus") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Files">
                            <ItemTemplate>
                                <a href='<%# ResolveUrl("~/" + Eval("JD_FilePath")) %>' target="_blank" class="btn btn-sm btn-outline-info">
                                    <i class="fas fa-file-pdf"></i> View File
                                </a>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:LinkButton ID="btnApprove" runat="server" CommandName="Approve" 
                                    CommandArgument='<%# Eval("SkillItemID") %>' 
                                    CssClass="btn btn-success btn-sm" style="border-radius: 20px;">
                                    <i class="fas fa-check"></i> Approve
                                </asp:LinkButton>
                                <asp:LinkButton ID="btnReject" runat="server" CommandName="Reject" 
                                    CommandArgument='<%# Eval("SkillItemID") %>' 
                                    CssClass="btn btn-outline-danger btn-sm ms-2" style="border-radius: 20px;">
                                    <i class="fas fa-times"></i> Reject
                                </asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <EmptyDataTemplate>
                        <div class="text-center p-5">
                            <h4 class="text-muted">No pending items found for approval.</h4>
                        </div>
                    </EmptyDataTemplate>
                </asp:GridView>
            </div>
        </div>
    </div>

    <style>
        .table th { background: rgba(255,255,255,0.02); color: #94A3B8; font-size: 0.8rem; text-transform: uppercase; letter-spacing: 1px; border: none; padding: 15px; }
        .table td { border-bottom: 1px solid rgba(255,255,255,0.05); padding: 15px; vertical-align: middle; }
        .badge-pending { background: rgba(250, 204, 21, 0.1); color: #facc15; border: 1px solid #facc15; }
        .badge-approved { background: rgba(74, 222, 128, 0.1); color: #4ade80; border: 1px solid #4ade80; }
        .badge-rejected { background: rgba(239, 68, 68, 0.1); color: #f87171; border: 1px solid #f87171; }
    </style>
</asp:Content>
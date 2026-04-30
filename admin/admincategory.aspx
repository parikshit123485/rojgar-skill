<%@ Page Title="Manage Categories" Language="C#" MasterPageFile="~/admin/AdminMaster.master" AutoEventWireup="true" CodeFile="admincategory.aspx.cs" Inherits="admin_admincategory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        .cat-card { background: #15152a; border: 1px solid rgba(255,255,255,0.05); padding: 30px; border-radius: 15px; margin-top: 20px; }
        .form-control { background: rgba(255,255,255,0.05); border: 1px solid #333; color: white; border-radius: 8px; padding: 10px; width: 100%; margin-bottom: 15px; }
        .btn-add { background: linear-gradient(135deg, #8B5CF6 0%, #C084FC 100%); color: white; border: none; padding: 10px 25px; border-radius: 8px; font-weight: 600; cursor: pointer; }
        .grid-view { width: 100%; margin-top: 30px; border-collapse: collapse; color: white; }
        .grid-view th { background: #1e1e38; padding: 12px; text-align: left; }
        .grid-view td { padding: 12px; border-bottom: 1px solid #333; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="container" style="padding: 40px;">
        <h2 style="color: #A855F7;"><i class="fas fa-tags"></i> Job Categories Manage Karein</h2>
        
        <div class="cat-card">
            <div style="display: flex; gap: 20px;">
                <div style="flex: 1;">
                    <label>Category Name (e.g. IT, Design)</label>
                    <asp:TextBox ID="txtCatName" runat="server" CssClass="form-control" placeholder="Category ka naam likhein"></asp:TextBox>
                </div>
                <div style="flex: 1;">
                    <label>Icon Class (e.g. fa-code)</label>
                    <asp:TextBox ID="txtCatIcon" runat="server" CssClass="form-control" placeholder="FontAwesome class likhein"></asp:TextBox>
                </div>
            </div>
            <asp:Button ID="btnAddCategory" runat="server" Text="Add Category" CssClass="btn-add" OnClick="btnAddCategory_Click" />
            <br /><br />
            <asp:Label ID="lblMsg" runat="server" ForeColor="LightGreen"></asp:Label>
        </div>

        <asp:GridView ID="gvCategories" runat="server" CssClass="grid-view" AutoGenerateColumns="False" OnRowDeleting="gvCategories_RowDeleting" DataKeyNames="CategoryID">
            <Columns>
                <asp:BoundField DataField="CategoryID" HeaderText="ID" />
                <asp:TemplateField HeaderText="Icon">
                    <ItemTemplate>
                        <i class='fas <%# Eval("CategoryIcon") %>'></i>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:BoundField DataField="CategoryName" HeaderText="Category Name" />
                <asp:BoundField DataField="CategoryIcon" HeaderText="Icon Class" />
                <asp:CommandField ShowDeleteButton="True" ControlStyle-ForeColor="#ef4444" HeaderText="Action" />
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>
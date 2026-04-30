<%@ Page Title="All Job Categories" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="allcategories.aspx.cs" Inherits="allcategories" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        .page-header { text-align: center; padding: 60px 0; background: radial-gradient(circle at 50% 50%, rgba(139, 92, 246, 0.1), transparent 70%); }
        .grid-container { max-width: 1200px; margin: 0 auto; padding: 40px 20px; }
        
        /* Full Grid - No Hiding here */
        .category-full-grid { 
            display: grid; 
            grid-template-columns: repeat(auto-fill, minmax(220px, 1fr)); 
            gap: 25px; 
        }

        .cat-item-card {
            background: rgba(255, 255, 255, 0.03);
            border: 1px solid rgba(255, 255, 255, 0.08);
            padding: 30px;
            border-radius: 20px;
            text-align: center;
            transition: 0.3s;
            backdrop-filter: blur(10px);
        }

        .cat-item-card:hover {
            border-color: #A855F7;
            transform: translateY(-5px);
            background: rgba(168, 85, 247, 0.05);
            box-shadow: 0 10px 30px rgba(168, 85, 247, 0.1);
        }

        .cat-icon-circle {
            width: 70px; height: 70px;
            background: rgba(139, 92, 246, 0.1);
            border-radius: 50%;
            display: flex; align-items: center; justify-content: center;
            margin: 0 auto 20px;
            font-size: 1.8rem;
            color: #A855F7;
        }
    </style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="page-header">
        <h1 style="font-size: 3rem; font-weight: 800;">Browse All <span class="gradient-text">Categories</span></h1>
        <p style="color: #94A3B8; margin-top: 10px;">Apne interest ki category chunein aur dream job payein.</p>
    </div>

    <div class="grid-container">
        <div class="category-full-grid">
        <asp:Repeater ID="rptAllCategories" runat="server">
    <ItemTemplate>
        <a href='SearchJobs.aspx?cat=<%# Eval("CategoryName") %>' class="cat-item-card">
            <div class="cat-icon-circle">
                <%-- Yahan 'fas' add karne se icon dikhne lagenge --%>
                <i class='fas <%# Eval("CategoryIcon") %>'></i>
            </div>
            <h4 style="color: white; font-weight: 600;"><%# Eval("CategoryName") %></h4>
        </a>
    </ItemTemplate>
</asp:Repeater>
        </div>
    </div>
</asp:Content>
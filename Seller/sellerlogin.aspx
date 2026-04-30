<%@ Page Title="Seller Registration" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="sellerlogin.aspx.cs" Inherits="sellerlogin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        .reg-card { background: rgba(255, 255, 255, 0.03); border: 1px solid rgba(168, 85, 247, 0.2); backdrop-filter: blur(15px); border-radius: 20px; padding: 40px; color: white; margin-top: 50px; }
        .reg-input { background: rgba(255, 255, 255, 0.05) !important; border: 1px solid rgba(255, 255, 255, 0.1) !important; color: white !important; padding: 12px !important; border-radius: 10px !important; margin-bottom: 20px !important; width: 100%; }
        .reg-btn { background: linear-gradient(135deg, #8B5CF6 0%, #60A5FA 100%); border: none; color: white; padding: 12px 30px; border-radius: 50px; font-weight: 700; width: 100%; cursor: pointer; transition: 0.3s; }
        .reg-btn:hover { transform: translateY(-3px); box-shadow: 0 10px 20px rgba(139, 92, 246, 0.4); }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-6 col-md-8">
                <div class="reg-card">
                    <h2 class="text-center mb-4" style="font-weight: 800; color: #A855F7;">Seller Registration</h2>
                    
                    <label>Company Name</label>
                    <asp:TextBox ID="txtJD_CompName" runat="server" CssClass="reg-input" placeholder="e.g. MoxiE Furniture"></asp:TextBox>

                    <label>Business Email</label>
                    <asp:TextBox ID="txtJD_Email" runat="server" CssClass="reg-input" placeholder="name@company.com" TextMode="Email"></asp:TextBox>

                    <label>Mobile Number</label>
                    <asp:TextBox ID="txtJD_Phone" runat="server" CssClass="reg-input" placeholder="9610229171"></asp:TextBox>

                    <label>Create Password</label>
                    <asp:TextBox ID="txtJD_Pass" runat="server" CssClass="reg-input" TextMode="Password" placeholder="••••••••"></asp:TextBox>

                    <asp:Button ID="btnJD_Register" runat="server" Text="Create Seller Account" CssClass="reg-btn" OnClick="btnJD_Register_Click" />
                    
                    <div class="text-center mt-4">
                        <asp:Label ID="lblJD_Msg" runat="server"></asp:Label>
                        <p class="mt-2" style="color: #94A3B8; font-size: 0.9rem;">Already have an account? <a href="sellerlogin.aspx" style="color: #60A5FA;">Login here</a></p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
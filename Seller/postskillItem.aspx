<%@ Page Title="Post Skill Resource" Language="C#" MasterPageFile="~/Seller/sellerhome.master" AutoEventWireup="true" CodeFile="postskillItem.aspx.cs" Inherits="postskillItem" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        :root { 
            --accent-purple: #8B5CF6; 
            --accent-blue: #3B82F6; 
            --cyber-black: #000000;
            --glass-border: rgba(255, 255, 255, 0.1);
        }

        body { background: #020205; }

        /* --- NEXT LEVEL EFFECTS: Animated Border Glow --- */
        .skill-post-card {
            position: relative;
            background: rgba(10, 10, 20, 0.8);
            border-radius: 30px;
            padding: 50px;
            overflow: hidden;
            z-index: 1;
            border: 1px solid var(--glass-border);
            box-shadow: 0 0 40px rgba(0,0,0,0.8);
        }

        /* Moving Gradient Aura behind the card */
        .skill-post-card::before {
            content: "";
            position: absolute;
            top: -50%; left: -50%;
            width: 200%; height: 200%;
            background: conic-gradient(transparent, var(--accent-purple), transparent, var(--accent-blue), transparent);
            animation: rotateGlow 6s linear infinite;
            z-index: -2;
        }

        .skill-post-card::after {
            content: "";
            position: absolute;
            inset: 3px; /* Border thickness */
            background: #0a0a14;
            border-radius: 28px;
            z-index: -1;
        }

        @keyframes rotateGlow {
            100% { transform: rotate(360deg); }
        }

        /* --- Dropdown Black Color & Custom Styling --- */
        .jd-input {
            background: var(--cyber-black) !important; /* Pure Black as requested */
            border: 1px solid var(--glass-border) !important;
            color: #fff !important;
            padding: 14px 20px !important;
            border-radius: 12px !important;
            font-size: 0.95rem !important;
            transition: all 0.3s ease !important;
            appearance: none; /* Removes default arrow to customize */
        }

        /* Custom Dropdown Arrow */
        select.jd-input {
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' fill='none' viewBox='0 0 24 24' stroke='white'%3E%3Cpath stroke-linecap='round' stroke-linejoin='round' stroke-width='2' d='M19 9l-7 7-7-7'%3E%3C/path%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right 15px center;
            background-size: 15px;
        }

        .jd-input:focus {
            border-color: var(--accent-purple) !important;
            box-shadow: 0 0 20px rgba(139, 92, 246, 0.3) !important;
            transform: scale(1.01);
        }

        /* --- Floating Glow Dots in Background --- */
        .glow-spot {
            position: absolute;
            width: 300px; height: 300px;
            background: var(--accent-purple);
            filter: blur(150px);
            opacity: 0.15;
            z-index: -3;
        }

        /* --- Premium Animated Button --- */
        .btn-cyber {
            background: linear-gradient(45deg, #6D28D9, #2563EB);
            border: none;
            color: white;
            font-weight: 800;
            padding: 20px;
            border-radius: 100px;
            text-transform: uppercase;
            letter-spacing: 2px;
            position: relative;
            overflow: hidden;
            transition: 0.4s;
        }

        .btn-cyber:hover {
            box-shadow: 0 0 30px rgba(139, 92, 246, 0.6);
            letter-spacing: 4px;
        }

        .upload-wrapper {
            background: rgba(0,0,0,0.4);
            border: 2px dashed rgba(255,255,255,0.05);
            padding: 25px;
            border-radius: 20px;
            transition: 0.3s;
        }

        .upload-wrapper:hover {
            border-color: var(--accent-blue);
            background: rgba(59, 130, 246, 0.05);
        }

        .form-label-custom { color: #94A3B8; font-weight: 700; font-size: 0.7rem; text-transform: uppercase; letter-spacing: 2px; }
        .jd-msg-label { font-size: 14px; font-weight: 600; display: block; margin-top: 20px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="glow-spot" style="top: 10%; left: 10%;"></div>
    <div class="glow-spot" style="bottom: 10%; right: 10%; background: var(--accent-blue);"></div>

    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-xl-8 col-lg-10">
                <div class="skill-post-card">
                    
                    <div class="text-center mb-5">
                        <i class="fas fa-microchip fa-3x mb-3" style="color: var(--accent-purple); filter: drop-shadow(0 0 10px var(--accent-purple));"></i>
                        <h2 style="color: white; font-weight: 900; font-size: 2.5rem; letter-spacing: -1.5px;">
                            SKILL <span style="color: var(--accent-blue);">UPLOADER</span>
                        </h2>
                        <p style="color: #64748B;">Upload your digital assets to the neural network for verification.</p>
                    </div>

                    <div class="row g-4">
                        <div class="col-12">
                            <label class="form-label-custom">Resource Title</label>
                            <asp:TextBox ID="txtJD_Title" runat="server" CssClass="form-control jd-input" placeholder="Neural Path Name..."></asp:TextBox>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label-custom">Category</label>
                            <asp:DropDownList ID="ddlJD_Category" runat="server" CssClass="form-select jd-input">
                                <asp:ListItem Text="Development" Value="Development"></asp:ListItem>
                                <asp:ListItem Text="Design" Value="Design"></asp:ListItem>
                                <asp:ListItem Text="Interview Prep" Value="Interview"></asp:ListItem>
                            </asp:DropDownList>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label-custom">Price (Credits)</label>
                            <asp:TextBox ID="txtJD_Price" runat="server" CssClass="form-control jd-input" placeholder="0 = Open Source"></asp:TextBox>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label-custom">Visual Identity (Thumbnail)</label>
                            <div class="upload-wrapper text-center">
                                <i class="fas fa-image mb-2" style="color: var(--accent-blue); font-size: 1.5rem;"></i>
                                <asp:FileUpload ID="fuJD_Thumb" runat="server" CssClass="form-control bg-transparent border-0 text-white mt-1" />
                            </div>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label-custom">Main Core File</label>
                            <div class="upload-wrapper text-center">
                                <i class="fas fa-terminal mb-2" style="color: #F87171; font-size: 1.5rem;"></i>
                                <asp:FileUpload ID="fuJD_File" runat="server" CssClass="form-control bg-transparent border-0 text-white mt-1" />
                            </div>
                        </div>

                        <div class="col-12 mt-5">
                            <asp:Button ID="btnJD_Post" runat="server" Text="INITIATE PUBLISH" OnClick="btnJD_Post_Click" CssClass="btn btn-cyber w-100" />
                        </div>

                        <div class="col-12 text-center">
                            <asp:Label ID="lblJD_Msg" runat="server" CssClass="jd-msg-label"></asp:Label>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
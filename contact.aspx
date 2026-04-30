<%@ Page Title="Connect with Rojgar-Core" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="contact.aspx.cs" Inherits="contact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        :root { --p-purple: #8B5CF6; --p-blue: #60A5FA; --neon-glow: rgba(139, 92, 246, 0.3); }
        
        .contact-container { max-width: 1200px; margin: 60px auto; padding: 0 25px; }

        /* --- Header Styling --- */
        .core-header { text-align: center; margin-bottom: 70px; }
        .core-header h1 { font-size: 45px; font-weight: 700; letter-spacing: -2px; color: #fff; }
        .gradient-span { background: linear-gradient(135deg, var(--p-purple), var(--p-blue)); -webkit-background-clip: text; -webkit-text-fill-color: transparent; }

        /* --- Layout Grid with Better Gaps --- */
        .contact-layout {
            display: grid;
            grid-template-columns: 1.4fr 1fr;
            gap: 60px; /* Increased gap for breathing room */
            align-items: flex-start;
        }

        /* --- Premium Glass Card --- */
        .glass-card { 
            background: rgba(15, 15, 25, 0.8); 
            border: 1px solid rgba(255, 255, 255, 0.1); 
            backdrop-filter: blur(25px); 
            border-radius: 40px; 
            padding: 50px; 
            box-shadow: 0 40px 80px rgba(0,0,0,0.7); 
        }

        .jd-label { font-size: 0.75rem; font-weight: 700; color: #64748B; text-transform: uppercase; letter-spacing: 2px; margin-bottom: 12px; display: block; }
        
        /* --- Jet Black Inputs & Dropdown --- */
        .jd-input { 
            display: block;
            width: 100% !important; 
            background: #000000 !important; /* Pure Black for inputs and dropdown */
            border: 1px solid rgba(255,255,255,0.1) !important; 
            color: #ffffff !important; 
            border-radius: 16px !important; 
            padding: 16px 22px !important;
            font-size: 1rem !important;
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            box-sizing: border-box !important;
        }

        /* Special Styling for Dropdown to ensure it stays black */
        select.jd-input {
            cursor: pointer;
            appearance: none;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' fill='none' viewBox='0 0 24 24' stroke='white'%3E%3Cpath stroke-linecap='round' stroke-linejoin='round' stroke-width='2' d='M19 9l-7 7-7-7'%3E%3C/path%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right 20px center;
            background-size: 14px;
        }

        .jd-input:focus { 
            border-color: var(--p-purple) !important; 
            box-shadow: 0 0 25px var(--neon-glow) !important; 
            outline: none; 
            transform: scale(1.01);
        }

        .btn-core { 
            background: linear-gradient(135deg, var(--p-purple), var(--p-blue)); 
            border: none; color: white; font-weight: 900; padding: 20px; 
            border-radius: 100px; width: 100%; cursor: pointer; transition: 0.4s;
            text-transform: uppercase; letter-spacing: 3px; font-size: 1rem;
            box-shadow: 0 15px 35px rgba(139, 92, 246, 0.4);
        }
        .btn-core:hover { transform: translateY(-5px); box-shadow: 0 20px 50px rgba(139, 92, 246, 0.6); letter-spacing: 5px; }

        /* --- Info Section --- */
        .info-card-cyber { 
            background: linear-gradient(135deg, rgba(255,255,255,0.03), transparent);
            border-radius: 28px; padding: 30px; margin-bottom: 30px; 
            border: 1px solid rgba(255, 255, 255, 0.05); 
            display: flex; align-items: center; gap: 25px;
        }
        .icon-box { width: 55px; height: 55px; background: rgba(139, 92, 246, 0.1); border-radius: 14px; display: flex; align-items: center; justify-content: center; font-size: 1.5rem; color: var(--p-blue); }

        /* --- Map Integration --- */
        .map-wrapper {
            position: relative;
            border-radius: 35px;
            overflow: hidden;
            height: 380px;
            border: 1px solid rgba(255,255,255,0.1);
            box-shadow: 0 30px 60px rgba(0,0,0,0.5);
        }
        .map-wrapper iframe { position: absolute; top: 0; left: 0; width: 100%; height: 100%; border: none; filter: grayscale(1) invert(0.92) contrast(0.8); }

        @media (max-width: 992px) {
            .contact-layout { grid-template-columns: 1fr; gap: 50px; }
            .glass-card { padding: 40px 25px; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="contact-container">
        <div class="core-header">
            <h1>Connect with <span class="gradient-span">Rojgar-Skill</span></h1>
            <p style="color: #94A3B8; margin-top: 20px; font-size: 1.1rem; max-width: 700px; margin-left: auto; margin-right: auto;">
                Have a query or want to collaborate? Send us a message through the neural link.
            </p>
        </div>

        <div class="contact-layout">
            <div class="glass-card">
                <h3 class="mb-5" style="color: #fff; font-weight: 800; letter-spacing: -1px; font-size: 1.8rem;">Neural Submission</h3>
                
                <div class="mb-4">
                    <label class="jd-label">Sender Identity</label>
                    <asp:TextBox ID="txtJD_Name" runat="server" CssClass="jd-input" placeholder="Full Name"></asp:TextBox>
                </div>

                <div class="mb-4">
                    <label class="jd-label">Communication Mail</label>
                    <asp:TextBox ID="txtJD_Email" runat="server" CssClass="jd-input" TextMode="Email" placeholder="email@address.com"></asp:TextBox>
                </div>

                <div class="mb-4">
                    <label class="jd-label">Inquiry Category</label>
                    <asp:DropDownList ID="ddlJD_Subject" runat="server" CssClass="jd-input">
                        <asp:ListItem>Support Request</asp:ListItem>
                        <asp:ListItem>Hiring Partnership</asp:ListItem>
                        <asp:ListItem>Technical Feedback</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="mb-5">
                    <label class="jd-label">Detailed Transmission</label>
                    <asp:TextBox ID="txtJD_Message" runat="server" TextMode="MultiLine" Rows="5" CssClass="jd-input" style="resize:none;" placeholder="Type your message here..."></asp:TextBox>
                </div>

                <asp:Button ID="btnJD_Submit" runat="server" Text="Initiate Connection" OnClick="btnJD_Submit_Click" CssClass="btn-core" />
                <asp:Label ID="lblJD_Status" runat="server" CssClass="d-block mt-4 text-center" style="font-weight:700; font-size: 1rem;"></asp:Label>
            </div>

            <div class="info-sidebar">
                <div class="info-card-cyber">
                    <div class="icon-box"><i class="fas fa-satellite-dish"></i></div>
                    <div>
                        <h5 class="m-0 text-white mb-1" style="font-weight: 700;">Headquarters</h5>
                        <p class="text-muted m-0 small">Tech Park, Phase-II, Noida, India</p>
                    </div>
                </div>

                <div class="info-card-cyber">
                    <div class="icon-box"><i class="fas fa-bolt" style="color:var(--p-purple);"></i></div>
                    <div>
                        <h5 class="m-0 text-white mb-1" style="font-weight: 700;">Global Support</h5>
                        <p class="text-muted m-0 small">contact@rojgarskill.com</p>
                    </div>
                </div>

                <div class="map-wrapper mt-4">
                    <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3502.562064612345!2d77.3614!3d28.6139!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x0%3A0x0!2zMjjCsDM2JzUwLjAiTiA3N8KwMjEnNDEuMCJF!5e0!3m2!1sen!2sin!4v1620000000000!5m2!1sen!2sin" allowfullscreen="" loading="lazy"></iframe>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SetupProfile.aspx.cs" Inherits="SetupProfile" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Complete Profile - JoBDhundo</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        :root { --bg-dark: #0a0a15; --neon-purple: #A855F7; --neon-blue: #60A5FA; }
        body { background-color: var(--bg-dark); color: white; font-family: 'Outfit', sans-serif; display: flex; justify-content: center; align-items: center; min-height: 100vh; padding: 20px; }
        
        .setup-card {
            width: 100%; max-width: 600px;
            background: rgba(20, 20, 35, 0.8); border: 1px solid rgba(255,255,255,0.1);
            border-radius: 20px; padding: 30px; position: relative; overflow: hidden;
        }

        /* Progress Bar */
        .progress-container { width: 100%; background: rgba(255,255,255,0.1); height: 6px; border-radius: 10px; margin-bottom: 25px; overflow: hidden; }
        .progress-bar { height: 100%; background: linear-gradient(90deg, var(--neon-purple), var(--neon-blue)); width: 0%; transition: width 0.5s ease; }
        .step-info { display: flex; justify-content: space-between; font-size: 0.9rem; color: #ccc; margin-bottom: 10px; }

        h2 { margin-bottom: 10px; color: white; }
        p { color: #888; margin-bottom: 25px; font-size: 0.95rem; }

        /* Form Elements */
        .form-control { width: 100%; padding: 12px; background: #0f1020; border: 1px solid #444; color: white; border-radius: 8px; margin-bottom: 15px; }
        
        /* Category Chips (Checkboxes styled as buttons) */
        .category-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(140px, 1fr)); gap: 10px; margin-bottom: 20px; }
        .chk-item input { display: none; } /* Hide real checkbox */
        .chk-item label {
            display: block; padding: 10px; background: rgba(255,255,255,0.05); border-radius: 8px;
            text-align: center; cursor: pointer; border: 1px solid transparent; transition: 0.3s; font-size: 0.9rem;
        }
        .chk-item input:checked + label { background: rgba(168, 85, 247, 0.2); border-color: var(--neon-purple); color: var(--neon-purple); font-weight: bold; }

        .btn-next { background: var(--neon-purple); color: white; border: none; padding: 12px 30px; border-radius: 30px; cursor: pointer; font-weight: bold; float: right; }
        .btn-skip { background: transparent; color: #888; border: none; padding: 12px 20px; cursor: pointer; float: left; }
        .btn-skip:hover { color: white; }

        .file-upload { border: 2px dashed #444; padding: 30px; text-align: center; border-radius: 10px; cursor: pointer; transition: 0.3s; }
        .file-upload:hover { border-color: var(--neon-blue); background: rgba(96, 165, 250, 0.05); }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="setup-card">
            
            <div class="step-info">
                <span>Profile Completion</span>
                <span><asp:Label ID="lblPercent" runat="server" Text="0"></asp:Label>%</span>
            </div>
            <div class="progress-container">
                <asp:Panel ID="pnlProgress" runat="server" CssClass="progress-bar"></asp:Panel>
            </div>

            <asp:MultiView ID="mvSetup" runat="server" ActiveViewIndex="0">
                
                <asp:View ID="vBasic" runat="server">
                    <h2>Let's get to know you!</h2>
                    <p>Where are you located and how can recruiters contact you?</p>

                    <label>Phone Number</label>
                    <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="+91 ..."></asp:TextBox>
                    
                    <label>Current City</label>
                    <asp:TextBox ID="txtCity" runat="server" CssClass="form-control" placeholder="e.g. Mumbai"></asp:TextBox>

                    <div style="margin-top:20px;">
                        <asp:Button ID="btnStep1" runat="server" Text="Next Step" CssClass="btn-next" OnClick="btnStep1_Click" />
                    </div>
                </asp:View>

                <asp:View ID="vInterests" runat="server">
                    <h2>What are you interested in?</h2>
                    <p>Select categories to get relevant job recommendations.</p>

                    <div class="category-grid">
                        <div class="chk-item"><asp:CheckBox ID="chkDev" runat="server" /><label for="chkDev">Development</label></div>
                        <div class="chk-item"><asp:CheckBox ID="chkDesign" runat="server" /><label for="chkDesign">Design</label></div>
                        <div class="chk-item"><asp:CheckBox ID="chkMarketing" runat="server" /><label for="chkMarketing">Marketing</label></div>
                        <div class="chk-item"><asp:CheckBox ID="chkSales" runat="server" /><label for="chkSales">Sales</label></div>
                        <div class="chk-item"><asp:CheckBox ID="chkData" runat="server" /><label for="chkData">Data Science</label></div>
                        <div class="chk-item"><asp:CheckBox ID="chkContent" runat="server" /><label for="chkContent">Content Writing</label></div>
                    </div>

                    <div style="margin-top:20px;">
                        <asp:Button ID="btnSkip2" runat="server" Text="Skip" CssClass="btn-skip" OnClick="btnSkip2_Click" />
                        <asp:Button ID="btnStep2" runat="server" Text="Next Step" CssClass="btn-next" OnClick="btnStep2_Click" />
                    </div>
                </asp:View>

                <asp:View ID="vResume" runat="server">
                    <h2>Upload your Resume</h2>
                    <p>Recruiters prefer candidates with a CV. Increases chances by 50%!</p>

                    <div class="file-upload">
                        <i class="fas fa-cloud-upload-alt" style="font-size: 2rem; color: #666; margin-bottom: 10px;"></i><br />
                        <asp:FileUpload ID="fuResume" runat="server" style="color:white;" />
                        <p style="font-size:0.8rem; margin-top:10px;">PDF, DOCX (Max 2MB)</p>
                    </div>

                    <div style="margin-top:30px;">
                        <asp:Button ID="btnSkip3" runat="server" Text="Skip for Now" CssClass="btn-skip" OnClick="btnSkip3_Click" />
                        <asp:Button ID="btnFinish" runat="server" Text="Finish Profile" CssClass="btn-next" OnClick="btnFinish_Click" />
                    </div>
                </asp:View>

            </asp:MultiView>
        </div>
    </form>
</body>
</html>
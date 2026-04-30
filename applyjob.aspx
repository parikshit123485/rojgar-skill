<%@ Page Title="Apply Now" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="applyjob.aspx.cs" Inherits="applyjob" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        .apply-wrapper { max-width: 650px; margin: 40px auto; padding: 0 20px; }
        .apply-glass-card { 
            background: #15152a; 
            border: 1px solid rgba(168, 85, 247, 0.2); 
            padding: 40px; 
            border-radius: 24px; 
            box-shadow: 0 20px 40px rgba(0,0,0,0.4); 
            backdrop-filter: blur(10px);
        }
        .job-preview { 
            background: rgba(168, 85, 247, 0.08); 
            border-radius: 12px; 
            padding: 20px; 
            margin-bottom: 30px; 
            border-left: 4px solid #A855F7; 
        }
        .form-label { color: #94A3B8; font-size: 0.85rem; margin-bottom: 8px; display: block; letter-spacing: 0.5px; font-weight: 600; }
        .input-custom { 
            background: #0a0a15; border: 1px solid #333; color: white; 
            border-radius: 10px; padding: 12px 15px; width: 100%; 
            margin-bottom: 6px; transition: 0.3s; box-sizing: border-box;
        }
        .input-custom:focus { border-color: #A855F7; box-shadow: 0 0 15px rgba(168, 85, 247, 0.15); outline: none; }
        .btn-gradient { 
            background: linear-gradient(135deg, #8B5CF6 0%, #D946EF 100%); 
            color: white; border: none; padding: 16px; border-radius: 12px; 
            font-weight: 700; cursor: pointer; width: 100%; 
            text-transform: uppercase; font-size: 1rem; transition: 0.4s; 
            margin-top: 10px;
        }
        .btn-gradient:hover { transform: translateY(-3px); box-shadow: 0 8px 20px rgba(139, 92, 246, 0.4); }

        .status-msg { padding: 15px; border-radius: 10px; margin-bottom: 20px; font-weight: 600; text-align: center; display: none; }

        /* Validators */
        .val-error {
            display: block;
            margin-bottom: 14px;
            color: #ff6b6b;
            font-size: 0.85rem;
            font-weight: 600;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <div class="apply-wrapper">
        <div class="apply-glass-card">

            <h2 style="color:white; margin-bottom:5px;">
                Send Your <span style="color:#A855F7;">Application</span>
            </h2>
            <p style="color:#64748B; margin-bottom:25px;">
                Complete your profile to reach the hiring manager.
            </p>

            <asp:Label ID="lblStatus" runat="server" CssClass="status-msg"></asp:Label>

            <div class="job-preview">
                <span style="color:#A855F7; font-size:0.75rem; text-transform:uppercase; font-weight:bold;">
                    Applying for:
                </span>
                <h3 style="color:white; margin:10px 0 5px 0;">
                    <asp:Label ID="lblJobTitle" runat="server" Text="Position Name"></asp:Label>
                </h3>
                <p style="color:#94A3B8; font-size:0.9rem; margin:0;">
                    <i class="far fa-building"></i>
                    <asp:Label ID="lblCompany" runat="server" Text="Company Name"></asp:Label>
                </p>
            </div>

            <!-- FULL NAME -->
            <label class="form-label">Full Name</label>
            <asp:TextBox ID="txtFullName" runat="server" CssClass="input-custom" placeholder="e.g. Johan"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvName" runat="server"
                ControlToValidate="txtFullName"
                ErrorMessage="⚠️ Full Name is required"
                CssClass="val-error" Display="Dynamic" />

            <!-- EMAIL -->
            <label class="form-label">Email Address</label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="input-custom" TextMode="Email" placeholder="example@mail.com"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                ControlToValidate="txtEmail"
                ErrorMessage="⚠️ Email is required"
                CssClass="val-error" Display="Dynamic" />

            <asp:RegularExpressionValidator ID="revEmail" runat="server"
                ControlToValidate="txtEmail"
                ErrorMessage="⚠️ Enter valid email"
                CssClass="val-error" Display="Dynamic"
                ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$" />

            <!-- PHONE -->
            <label class="form-label">Phone Number</label>
            <asp:TextBox ID="txtPhone" runat="server" CssClass="input-custom"
                placeholder="10 digit mobile number"
                MaxLength="10"
                onkeypress="return onlyNumber(event)"
                oninput="limitTenDigits(this)">
            </asp:TextBox>

            <asp:RequiredFieldValidator ID="rfvPhone" runat="server"
                ControlToValidate="txtPhone"
                ErrorMessage="⚠️ Phone is required"
                CssClass="val-error" Display="Dynamic" />

            <asp:RegularExpressionValidator ID="revPhone" runat="server"
                ControlToValidate="txtPhone"
                ErrorMessage="⚠️ Phone must be exactly 10 digits"
                CssClass="val-error" Display="Dynamic"
                ValidationExpression="^\d{10}$" />

            <!-- RESUME -->
            <label class="form-label">Resume (PDF Only)</label>
            <asp:FileUpload ID="fuResume" runat="server" CssClass="input-custom" />

            <!-- SUBMIT -->
            <asp:Button ID="btnApply" runat="server"
                Text="Submit Application"
                CssClass="btn-gradient"
                OnClick="btnApply_Click" />

            <div style="text-align:center; margin-top:20px;">
                <a href="SearchJobs.aspx" style="color:#64748B; text-decoration:none; font-size:0.85rem;">
                    ← Back to Search
                </a>
            </div>

        </div>
    </div>

    <script>
        function onlyNumber(evt) {
            var ch = evt.which ? evt.which : evt.keyCode;

            // allow backspace, delete, arrows
            if (ch === 8 || ch === 46 || ch === 37 || ch === 39) return true;

            // digits only
            if (ch < 48 || ch > 57) return false;
            return true;
        }

        function limitTenDigits(el) {
            el.value = el.value.replace(/\D/g, '').slice(0, 10);
        }
    </script>

</asp:Content>
    
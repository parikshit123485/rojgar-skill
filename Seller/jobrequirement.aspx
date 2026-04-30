<%@ Page Title="" Language="C#" MasterPageFile="~/Seller/sellerhome.master" AutoEventWireup="true" CodeFile="jobrequirement.aspx.cs" Inherits="jobrequirement" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        .filter-section { 
            background: rgba(255, 255, 255, 0.05); 
            padding: 20px; 
            border-radius: 15px; 
            display: flex; 
            gap: 20px; 
            align-items: flex-end;
            margin-bottom: 30px;
            border: 1px solid rgba(168, 85, 247, 0.2);
        }
        .date-input { 
            background: #0a0a15; 
            border: 1px solid #333; 
            color: white; 
            padding: 10px; 
            border-radius: 8px; 
            outline: none;
        }
        .grid-container { background: #15152a; padding: 25px; border-radius: 20px; }
        .grid-view { width: 100%; color: white; border-collapse: collapse; }
        .grid-view th { background: #8B5CF6; padding: 12px; text-align: left; }
        .grid-view td { padding: 12px; border-bottom: 1px solid #222; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div style="padding: 20px; max-width: 1200px; margin: 0 auto;">
        <h2 style="color:white; margin-bottom:20px;">Seller <span style="color:#A855F7;">Dashboard</span></h2>

        <div class="filter-section">
            <div>
                <label style="color:#94A3B8; display:block; margin-bottom:5px;">From Date</label>
                <asp:TextBox ID="txtFromDate" runat="server" TextMode="Date" CssClass="date-input"></asp:TextBox>
            </div>
            <div>
                <label style="color:#94A3B8; display:block; margin-bottom:5px;">To Date</label>
                <asp:TextBox ID="txtToDate" runat="server" TextMode="Date" CssClass="date-input"></asp:TextBox>
            </div>
            <asp:Button ID="btnFilter" runat="server" Text="Filter Results" OnClick="btnFilter_Click" 
                style="background:#8B5CF6; color:white; border:none; padding:10px 25px; border-radius:8px; cursor:pointer; font-weight:bold;" />
        </div>

        <div class="grid-container">
            <h4 style="color:white; margin-bottom:15px;">Recent Applications Received</h4>
            <asp:GridView ID="gvSellerApps" runat="server" AutoGenerateColumns="False" CssClass="grid-view" EmptyDataText="No data found for the selected range.">
                <Columns>
                    <asp:BoundField DataField="FullName" HeaderText="Candidate" />
                    <asp:BoundField DataField="JobTitle" HeaderText="Job Title" />
                    <asp:BoundField DataField="Email" HeaderText="Email" />
                    <asp:BoundField DataField="AppliedDate" HeaderText="Date" DataFormatString="{0:dd MMM yyyy}" />
                    <asp:TemplateField HeaderText="Resume">
                        <ItemTemplate>
                            <a href='../<%# Eval("ResumePath") %>' target="_blank" style="color:#A855F7; text-decoration:none; font-weight:bold;">View CV</a>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
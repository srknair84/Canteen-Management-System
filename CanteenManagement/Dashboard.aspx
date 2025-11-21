<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="CanteenManagement.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <link href="Content/StyleSheet1.css" rel="stylesheet" type="text/css" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card">
        <h1>🏢 Canteen Management Dashboard</h1>
        <p class="lead">Welcome to the canteen management system</p>
    </div>

    <div class="row">
        <div class="col">
            <div class="card dashboard-card">
                <h3>👥 Total Users</h3>
                <p class="stat-number">
                    <asp:Label ID="lblTotalUsers" runat="server" Text="0"></asp:Label></p>
                <asp:HyperLink runat="server" NavigateUrl="~/UserManagement.aspx" CssClass="btn btn-secondary">
                    Manage Users
                </asp:HyperLink>
            </div>
        </div>
        <div class="col">
            <div class="card dashboard-card">
                <h3>💳 Today's Transactions</h3>
                <p class="stat-number">
                    <asp:Label ID="lblTodayTransactions" runat="server" Text="0"></asp:Label></p>
                <asp:HyperLink runat="server" NavigateUrl="~/ScanQR.aspx" CssClass="btn">
                    Scan QR Code
                </asp:HyperLink>
            </div>
        </div>
        <div class="col">
            <div class="card dashboard-card">
                <h3>📊 Monthly Report</h3>
                <p class="stat-number">₹<asp:Label ID="lblMonthlyRevenue" runat="server" Text="0"></asp:Label></p>
                <asp:HyperLink runat="server" NavigateUrl="~/Reports.aspx" CssClass="btn btn-secondary">
                    View Reports
                </asp:HyperLink>
            </div>
        </div>
    </div>

    <div class="row">
        <div class="col">
            <div class="card">
                <h3>Quick Actions</h3>
                <div class="quick-actions">
                    <asp:HyperLink runat="server" NavigateUrl="~/AddUser.aspx" CssClass="btn">
                        ➕ Add New User
                    </asp:HyperLink>
                    <asp:HyperLink runat="server" NavigateUrl="~/ScanQR.aspx" CssClass="btn">
                        📱 Scan QR Code
                    </asp:HyperLink>
                    <asp:HyperLink runat="server" NavigateUrl="~/Reports.aspx" CssClass="btn">
                        📊 Generate Report
                    </asp:HyperLink>
                </div>
            </div>
        </div>
    </div>
</asp:Content>

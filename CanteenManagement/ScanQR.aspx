<%@ Page Title="Scan QR" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ScanQR.aspx.cs" Inherits="CanteenManagement.ScanQR" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <link href="Content/StyleSheet1.css" rel="stylesheet" type="text/css"/>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card">
        <h2>Scan QR Code</h2>

        <div class="scanner-container">
            <div class="form-group">
                <label for="txtQRCode">QR Code Data</label>
                <asp:TextBox ID="txtQRCode" runat="server" CssClass="form-control qr-input"
                    placeholder="Scan or enter QR code data" TextMode="MultiLine"
                    Rows="3"></asp:TextBox>
            </div>

            <div class="action-buttons">
                <asp:Button ID="btnScan" runat="server" Text="📱 Scan & Process"
                    CssClass="btn" OnClick="btnScan_Click" />
                <asp:Button ID="btnClear" runat="server" Text="🗑️ Clear"
                    CssClass="btn btn-secondary" OnClick="btnClear_Click" />
            </div>
        </div>

        <asp:Panel ID="pnlResult" runat="server" Visible="false" CssClass="card alert">
            <div class="result-content">
                <h3>
                    <asp:Label ID="lblStatus" runat="server" Text=""></asp:Label></h3>
                <asp:Label ID="lblMessage" runat="server" Text=""></asp:Label>
                <div class="transaction-details">
                    <asp:Label ID="lblDetails" runat="server" Text=""></asp:Label>
                </div>
            </div>
        </asp:Panel>

        <!-- Quick Stats -->
        <div class="row" style="margin-top: 20px;">
            <div class="col">
                <div class="card" style="text-align: center; background: #e7f3ff;">
                    <h3 id="currentTime" runat="server"></h3>
                    <p>Current Session</p>
                </div>
            </div>
            <div class="col">
                <div class="card" style="text-align: center; background: #fff3cd;">
                    <h3>
                        <asp:Label ID="lblTodayCount" runat="server" Text="0"></asp:Label>
                    </h3>
                    <p>Today's Transactions</p>
                </div>
            </div>
        </div>
    </div>

    <script type="text/javascript">
        function updateTime() {
            var now = new Date();
            var timeString = now.toLocaleTimeString();
            document.getElementById('<%= currentTime.ClientID %>').innerText = timeString;
        }

        // Update time every second
        setInterval(updateTime, 1000);
        updateTime(); // Initial call

        // Auto-focus on QR code input
        window.onload = function () {
            document.getElementById('<%= txtQRCode.ClientID %>').focus();
        }
    </script>
</asp:Content>

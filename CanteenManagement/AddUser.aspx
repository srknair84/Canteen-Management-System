<%@ Page Title="Add User" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AddUser.aspx.cs" Inherits="CanteenManagement.AddUser" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <link href="Content/StyleSheet1.css" rel="stylesheet" type="text/css"/>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <div class="card">
        <h2>Add New User</h2>

        <div class="form-group">
            <label for="ddlUserType">User Type *</label>
            <asp:DropDownList ID="ddlUserType" runat="server" CssClass="form-control"
                AutoPostBack="true" OnSelectedIndexChanged="ddlUserType_SelectedIndexChanged">
                <asp:ListItem Value="">Select User Type</asp:ListItem>
                <asp:ListItem Value="ConfirmedStaff">Confirmed Staff</asp:ListItem>
                <asp:ListItem Value="ProjectStaff">Project Staff</asp:ListItem>
                <asp:ListItem Value="Guest">Guest</asp:ListItem>
            </asp:DropDownList>
        </div>

        <div class="row">
            <div class="col">
                <div class="form-group" id="empNoGroup" runat="server" style="display: none;">
                    <label for="txtEmpNo">Employee Number *</label>
                    <asp:TextBox ID="txtEmpNo" runat="server" CssClass="form-control"
                        placeholder="Enter employee number"></asp:TextBox>
                </div>
            </div>
        </div>

        <div class="row">
            <div class="col">
                <div class="form-group">
                    <label for="txtName">Full Name *</label>
                    <asp:TextBox ID="txtName" runat="server" CssClass="form-control"
                        placeholder="Enter full name" Required="true"></asp:TextBox>
                </div>
            </div>
            <div class="col">
                <div class="form-group">
                    <label for="txtEmail">Email Address</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"
                        TextMode="Email" placeholder="Enter email address"></asp:TextBox>
                </div>
            </div>
        </div>

        <div class="form-group">
            <asp:Button ID="btnAddUser" runat="server" Text="Generate QR Code"
                CssClass="btn" OnClick="btnAddUser_Click" />
        </div>

        <asp:Panel ID="pnlQRCode" runat="server" Visible="false" CssClass="card alert-success">
            <div class="scanner-container">
                <h3>✅ User Created Successfully!</h3>
                <p><strong>User:</strong>
                    <asp:Label ID="lblUserName" runat="server" Text=""></asp:Label></p>
                <p><strong>Type:</strong>
                    <asp:Label ID="lblUserType" runat="server" Text=""></asp:Label></p>

                <div class="qr-code-container">
                    <h4>QR Code:</h4>
                    <asp:Image ID="imgQRCode" runat="server" CssClass="qr-image"
                        Style="max-width: 300px; height: auto; border: 2px solid #333;" />
                </div>

                <div class="action-buttons">
                    <asp:Button ID="btnPrint" runat="server" Text="🖨️ Print Card"
                        CssClass="btn btn-secondary" OnClick="btnPrint_Click" />
                    <asp:Button ID="btnAddAnother" runat="server" Text="➕ Add Another User"
                        CssClass="btn" OnClick="btnAddAnother_Click" />
                </div>
            </div>
        </asp:Panel>
    </div>

</asp:Content>

<%@ Page Title="Change Password" Language="C#" MasterPageFile="~/Bookify.master"
    AutoEventWireup="true" CodeFile="ChangePassword.aspx.cs" Inherits="ChangePassword" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    body{ background:#fbfbff; }

    .wrap{
        background: rgba(255,255,255,0.92);
        border:1px solid rgba(20,20,43,0.08);
        border-radius:24px;
        box-shadow:0 18px 55px rgba(20,20,43,0.08);
        padding:26px;
        max-width:720px;
        margin:auto;
    }

    .hero{
        background: linear-gradient(135deg, rgba(135,206,235,0.22), rgba(255,182,193,0.22), rgba(186,85,211,0.14));
        border:1px solid rgba(20,20,43,0.08);
        border-radius:22px;
        padding:20px;
        margin-bottom:18px;
    }

    .btn-soft{
        border-radius:14px;
        font-weight:800;
        padding:12px 16px;
        border:0;
        background: rgba(186,85,211,0.18);
        color:#4b1966;
        transition:.2s;
    }
    .btn-soft:hover{ transform:translateY(-1px); background: rgba(186,85,211,0.26); }

    .form-control{
        border-radius:14px;
        padding:10px 12px;
    }
</style>

<div class="container py-4">

    <div class="hero d-flex justify-content-between align-items-center flex-wrap gap-2">
        <div>
            <h3 class="fw-bold mb-1">Change Password</h3>
            <div class="text-muted">Update your password securely using SHA256 hashing.</div>
        </div>
        <a href="Profile.aspx" class="btn btn-soft">← Back</a>
    </div>

    <div class="wrap">

        <asp:Label ID="lblMsg" runat="server"></asp:Label>

        <div class="mb-3">
            <label class="form-label fw-semibold">Current Password</label>
            <asp:TextBox ID="txtCurrent" runat="server" CssClass="form-control" TextMode="Password" />
        </div>

        <div class="mb-3">
            <label class="form-label fw-semibold">New Password</label>
            <asp:TextBox ID="txtNew" runat="server" CssClass="form-control" TextMode="Password" />
        </div>

        <div class="mb-3">
            <label class="form-label fw-semibold">Confirm New Password</label>
            <asp:TextBox ID="txtConfirm" runat="server" CssClass="form-control" TextMode="Password" />
        </div>

        <div class="d-grid">
            <asp:Button ID="btnChange" runat="server"
                Text="Update Password"
                CssClass="btn btn-soft"
                OnClick="btnChange_Click" />
        </div>

    </div>

</div>

</asp:Content>

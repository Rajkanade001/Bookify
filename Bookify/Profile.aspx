<%@ Page Title="My Profile" Language="C#" MasterPageFile="~/Bookify.master"
    AutoEventWireup="true" CodeFile="Profile.aspx.cs" Inherits="UserProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    body{ background:#fbfbff; }

    .hero{
        background: linear-gradient(135deg, rgba(255,182,193,0.25), rgba(135,206,235,0.22), rgba(186,85,211,0.14));
        border:1px solid rgba(20,20,43,0.08);
        border-radius:22px;
        padding:22px;
        box-shadow:0 18px 55px rgba(20,20,43,0.08);
    }
    .hero h3{ font-weight:900; letter-spacing:-0.5px; margin:0; }
    .hero p{ margin:6px 0 0; color:#334155; opacity:.8; }

    .cardx{
        background: rgba(255,255,255,0.92);
        border:1px solid rgba(20,20,43,0.08);
        border-radius:24px;
        box-shadow:0 18px 55px rgba(20,20,43,0.08);
        padding:22px;
    }

    .avatar{
        width:64px;height:64px;border-radius:18px;
        background: rgba(186,85,211,0.18);
        color:#4b1966;
        display:flex;align-items:center;justify-content:center;
        font-weight:900;font-size:24px;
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

    .muted{ color:#64748b; }
</style>

<div class="container py-4">

    <div class="hero mb-4 d-flex justify-content-between align-items-center flex-wrap gap-2">
        <div>
            <h3>My Profile</h3>
            <p>Manage your personal details and account settings.</p>
        </div>
        <a href="MyOrders.aspx" class="btn btn-soft">My Orders</a>
    </div>

    <div class="row g-4">

        <!-- LEFT: Profile Summary -->
        <div class="col-lg-4">
            <div class="cardx">
                <div class="d-flex align-items-center gap-3 mb-3">
                    <div class="avatar">
                        <asp:Label ID="lblAvatar" runat="server" Text="U"></asp:Label>
                    </div>
                    <div>
                        <div class="fw-bold fs-5">
                            <asp:Label ID="lblName" runat="server"></asp:Label>
                        </div>
                        <div class="muted">
                            <asp:Label ID="lblEmail" runat="server"></asp:Label>
                        </div>
                    </div>
                </div>

                <div class="mt-3">
                    <div class="muted">Role</div>
                    <div class="fw-bold">
                        <asp:Label ID="lblRole" runat="server"></asp:Label>
                    </div>
                </div>

                <hr />

                <a class="btn btn-soft w-100" href="ChangePassword.aspx">
                    Change Password →
                </a>
            </div>
        </div>

        <!-- RIGHT: Edit Form -->
        <div class="col-lg-8">
            <div class="cardx">
                <h5 class="fw-bold mb-3">Edit Profile</h5>

                <asp:Label ID="lblMsg" runat="server"></asp:Label>

                <div class="row g-3">
                    <div class="col-md-6">
                        <label class="form-label fw-semibold">Full Name</label>
                        <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" />
                    </div>

                    <div class="col-md-6">
                        <label class="form-label fw-semibold">Email</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" Enabled="false" />
                        <small class="muted">Email cannot be changed.</small>
                    </div>

                    <div class="col-md-6">
                        <label class="form-label fw-semibold">Phone (Optional)</label>
                        <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="9876543210" />
                    </div>

                    <div class="col-12 d-grid mt-2">
                        <asp:Button ID="btnUpdate" runat="server"
                            Text="Save Changes"
                            CssClass="btn btn-soft"
                            OnClick="btnUpdate_Click" />
                    </div>
                </div>

            </div>
        </div>

    </div>

</div>

</asp:Content>

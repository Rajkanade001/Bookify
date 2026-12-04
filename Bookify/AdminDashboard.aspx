<%@ Page Title="Admin Dashboard" Language="C#" MasterPageFile="~/Bookify.master"
    AutoEventWireup="true" CodeFile="AdminDashboard.aspx.cs" Inherits="AdminDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    body{ background:#fbfbff; }

    .hero{
        background: linear-gradient(135deg, rgba(99,102,241,0.18), rgba(56,189,248,0.18), rgba(236,72,153,0.14));
        border: 1px solid rgba(20,20,43,0.08);
        border-radius: 22px;
        padding: 22px;
        box-shadow: 0 18px 55px rgba(20,20,43,0.08);
    }
    .hero h2{ font-weight: 900; letter-spacing:-0.6px; margin:0; }
    .hero p{ margin:6px 0 0; opacity:.8; }

    .stat-card{
        background: rgba(255,255,255,0.92);
        border: 1px solid rgba(20,20,43,0.08);
        border-radius: 22px;
        padding: 18px;
        box-shadow: 0 14px 45px rgba(20,20,43,0.07);
        transition:.2s;
        height:100%;
    }
    .stat-card:hover{ transform: translateY(-2px); }

    .stat-title{ color:#64748b; font-weight:700; font-size:.9rem; }
    .stat-value{ font-size:1.8rem; font-weight:900; letter-spacing:-0.6px; }

    .pill{
        display:inline-flex;
        gap:8px;
        align-items:center;
        padding:8px 12px;
        border-radius:999px;
        font-weight:800;
        font-size:.85rem;
        border:1px solid rgba(20,20,43,0.08);
        background:rgba(255,255,255,0.85);
    }

    .quick-card{
        background: rgba(255,255,255,0.92);
        border: 1px solid rgba(20,20,43,0.08);
        border-radius: 22px;
        padding: 18px;
        box-shadow: 0 14px 45px rgba(20,20,43,0.07);
        height:100%;
    }

    .btn-soft{
        border-radius:14px;
        font-weight:800;
        padding:11px 14px;
        border:0;
        background: rgba(99,102,241,0.18);
        color:#1f2a7a;
        transition:.2s;
        text-decoration:none;
        display:inline-block;
        text-align:center;
    }
    .btn-soft:hover{ transform:translateY(-1px); background: rgba(99,102,241,0.26); }

    .badge-soft{
        padding:7px 11px; border-radius:999px; font-weight:900; font-size:.82rem;
        background: rgba(236,72,153,0.14);
        color:#7b0b35;
    }
</style>

<div class="container py-4">

    <!-- HERO -->
    <div class="hero mb-4 d-flex justify-content-between align-items-center flex-wrap gap-2">
        <div>
            <h2>Admin Dashboard</h2>
            <p>Manage Bookify store, approvals and orders in one place.</p>
        </div>

        <div class="pill">
            <i class="bi bi-shield-lock-fill"></i>
            Admin Mode
        </div>
    </div>

    <!-- STATS -->
    <div class="row g-4 mb-4">
        <div class="col-12 col-sm-6 col-lg-3">
            <div class="stat-card">
                <div class="stat-title">Total Users</div>
                <div class="stat-value">
                    <asp:Label ID="lblUsers" runat="server" Text="0"></asp:Label>
                </div>
            </div>
        </div>

        <div class="col-12 col-sm-6 col-lg-3">
            <div class="stat-card">
                <div class="stat-title">Total Books</div>
                <div class="stat-value">
                    <asp:Label ID="lblBooks" runat="server" Text="0"></asp:Label>
                </div>
            </div>
        </div>

        <div class="col-12 col-sm-6 col-lg-3">
            <div class="stat-card">
                <div class="stat-title">Total Orders</div>
                <div class="stat-value">
                    <asp:Label ID="lblOrders" runat="server" Text="0"></asp:Label>
                </div>
            </div>
        </div>

        <div class="col-12 col-sm-6 col-lg-3">
            <div class="stat-card">
                <div class="stat-title">Total Revenue</div>
                <div class="stat-value">
                    ₹ <asp:Label ID="lblRevenue" runat="server" Text="0.00"></asp:Label>
                </div>
            </div>
        </div>
    </div>

    <!-- QUICK ACTIONS -->
    <div class="row g-4">
        <div class="col-lg-4">
            <div class="quick-card">
                <h5 class="fw-bold mb-2"><i class="bi bi-journal-bookmark-fill"></i> Manage Books</h5>
                <p class="text-muted mb-3">Add, edit, hide books and manage categories.</p>
                <a class="btn-soft w-100" href="ManageBooks.aspx">Open</a>
            </div>
        </div>

        <div class="col-lg-4">
            <div class="quick-card">
                <h5 class="fw-bold mb-2"><i class="bi bi-people-fill"></i> Manage Users</h5>
                <p class="text-muted mb-3">View users, roles and account activity.</p>
                <a class="btn-soft w-100" href="ManageUsers.aspx">Open</a>
            </div>
        </div>

        <div class="col-lg-4">
            <div class="quick-card">
                <h5 class="fw-bold mb-2"><i class="bi bi-bag-check-fill"></i> Manage Orders</h5>
                <p class="text-muted mb-3">Track orders & update order status.</p>
                <a class="btn-soft w-100" href="ManageOrders.aspx">Open</a>
            </div>
        </div>

        <div class="col-lg-6">
            <div class="quick-card">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h5 class="fw-bold mb-1"><i class="bi bi-gift-fill"></i> Donation Approvals</h5>
                        <p class="text-muted mb-0">Approve/reject donated books.</p>
                    </div>
                    <span class="badge-soft">
                        Pending: <asp:Label ID="lblPendingDonations" runat="server" Text="0"></asp:Label>
                    </span>
                </div>
                <div class="mt-3">
                    <a class="btn-soft w-100" href="ManageDonations.aspx">Manage Donations</a>
                </div>
            </div>
        </div>

        <div class="col-lg-6">
            <div class="quick-card">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h5 class="fw-bold mb-1"><i class="bi bi-arrow-left-right"></i> Exchange Approvals</h5>
                        <p class="text-muted mb-0">Approve/reject exchange requests.</p>
                    </div>
                    <span class="badge-soft">
                        Pending: <asp:Label ID="lblPendingExchanges" runat="server" Text="0"></asp:Label>
                    </span>
                </div>
                <div class="mt-3">
                    <a class="btn-soft w-100" href="ManageExchanges.aspx">Manage Exchanges</a>
                </div>
            </div>
        </div>

    </div>

</div>

</asp:Content>

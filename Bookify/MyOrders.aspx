<%@ Page Title="My Orders" Language="C#" MasterPageFile="~/Bookify.master"
    AutoEventWireup="true" CodeFile="MyOrders.aspx.cs" Inherits="MyOrders" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    body{ background:#fbfbff; }

    .page-hero{
        background: linear-gradient(135deg, rgba(255,182,193,0.28), rgba(135,206,235,0.20), rgba(186,85,211,0.16));
        border-radius: 22px;
        padding: 24px;
        border: 1px solid rgba(20,20,43,0.08);
        box-shadow: 0 18px 55px rgba(20,20,43,0.08);
    }
    .page-hero h2{ font-weight:900; letter-spacing:-0.5px; }

    .soft-card{
        background: rgba(255,255,255,0.92);
        border: 1px solid rgba(20,20,43,0.08);
        border-radius: 22px;
        box-shadow: 0 14px 45px rgba(20,20,43,0.07);
        overflow:hidden;
    }

    .badge-soft{
        padding: 8px 12px;
        border-radius: 999px;
        font-weight: 700;
        font-size: .85rem;
        display:inline-block;
    }
    .badge-placed{ background: rgba(135,206,235,0.25); color:#0e3f55; }
    .badge-completed{ background: rgba(34,197,94,0.18); color:#166534; }
    .badge-cancelled{ background: rgba(255,0,0,0.12); color:#a40000; }

    .btn-soft{
        border-radius: 14px;
        font-weight: 700;
        padding: 10px 14px;
        border:0;
        background: rgba(186,85,211,0.18);
        color:#4b1966;
        transition:.2s;
    }
    .btn-soft:hover{ transform:translateY(-1px); background: rgba(186,85,211,0.25); }

    .empty-box{
        background: rgba(255,255,255,0.88);
        border: 1px dashed rgba(20,20,43,0.16);
        border-radius: 22px;
        padding: 34px;
        text-align: center;
    }
</style>

<div class="container py-4">

    <div class="page-hero mb-4">
        <div class="d-flex justify-content-between flex-wrap gap-2 align-items-center">
            <div>
                <h2 class="mb-1">My Orders</h2>
                <div class="text-muted">Track your orders and view invoice details.</div>
            </div>
            <a href="Books.aspx" class="btn btn-soft">Continue Shopping</a>
        </div>
    </div>

    <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="empty-box">
        <h4 class="fw-bold mb-2">No orders yet 😕</h4>
        <p class="mb-0">Place your first order to see it here.</p>
    </asp:Panel>

    <asp:Panel ID="pnlOrders" runat="server" CssClass="soft-card p-3">

        <asp:Repeater ID="rptOrders" runat="server">
            <HeaderTemplate>
                <table class="table align-middle mb-0">
                    <thead>
                        <tr>
                            <th>Order</th>
                            <th>Date</th>
                            <th>Total</th>
                            <th>Status</th>
                            <th class="text-end"></th>
                        </tr>
                    </thead>
                    <tbody>
            </HeaderTemplate>

            <ItemTemplate>
                <tr>
                    <td>
                        <div class="fw-bold">#<%# Eval("OrderId") %></div>
                        <small class="text-muted"><%# Eval("PaymentMode") %></small>
                    </td>

                    <td>
                        <%# Eval("CreatedAt","{0:dd MMM yyyy, hh:mm tt}") %>
                    </td>

                    <td class="fw-bold">₹ <%# Eval("TotalAmount","{0:0.00}") %></td>

                    <td>
                        <%# GetStatusBadge(Eval("OrderStatus").ToString()) %>
                    </td>

                    <td class="text-end">
                        <a class="btn btn-soft btn-sm"
                           href='OrderDetails.aspx?id=<%# Eval("OrderId") %>'>
                            View Invoice
                        </a>
                    </td>
                </tr>
            </ItemTemplate>

            <FooterTemplate>
                    </tbody>
                </table>
            </FooterTemplate>
        </asp:Repeater>

    </asp:Panel>

</div>

</asp:Content>

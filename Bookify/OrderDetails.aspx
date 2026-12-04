<%@ Page Title="Order Invoice" Language="C#" MasterPageFile="~/Bookify.master"
    AutoEventWireup="true" CodeFile="OrderDetails.aspx.cs" Inherits="OrderDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    body{ background:#fbfbff; }

    .invoice-wrap{
        background: rgba(255,255,255,0.95);
        border:1px solid rgba(20,20,43,0.08);
        border-radius:24px;
        box-shadow:0 18px 55px rgba(20,20,43,0.08);
        padding:24px;
    }

    .invoice-top{
        background: linear-gradient(135deg, rgba(135,206,235,0.22), rgba(255,182,193,0.24), rgba(186,85,211,0.14));
        border-radius: 20px;
        padding: 18px;
        border:1px solid rgba(20,20,43,0.08);
    }

    .brand{
        font-weight:900;
        letter-spacing:-0.5px;
        font-size:1.6rem;
    }

    .kv{
        display:flex;
        justify-content:space-between;
        padding:9px 0;
        border-bottom:1px dashed rgba(20,20,43,0.14);
    }

    .btn-soft{
        border-radius:14px;
        font-weight:700;
        padding:10px 14px;
        border:0;
        background: rgba(186,85,211,0.18);
        color:#4b1966;
    }

    @media print{
        .no-print{ display:none !important; }
        body{ background:#fff; }
        .invoice-wrap{ box-shadow:none; border:none; }
    }
</style>

<div class="container py-4">

    <div class="d-flex justify-content-between align-items-center mb-3 no-print">
        <a href="MyOrders.aspx" class="btn btn-soft">← Back</a>
        <button class="btn btn-soft" onclick="window.print(); return false;">Print Invoice</button>
    </div>

    <div class="invoice-wrap">

        <!-- Top -->
        <div class="invoice-top mb-4">
            <div class="d-flex justify-content-between flex-wrap gap-2">
                <div>
                    <div class="brand">📚 Bookify</div>
                    <div class="text-muted">Premium Book E-Commerce</div>
                </div>

                <div class="text-end">
                    <div class="fw-bold">Invoice</div>
                    <div class="text-muted">Order #<asp:Label ID="lblOrderId" runat="server"></asp:Label></div>
                </div>
            </div>
        </div>

        <!-- Info -->
        <div class="row g-4 mb-4">
            <div class="col-lg-6">
                <h6 class="fw-bold mb-2">Shipping To</h6>
                <div class="text-muted">
                    <asp:Label ID="lblShip" runat="server"></asp:Label>
                </div>
            </div>

            <div class="col-lg-6">
                <h6 class="fw-bold mb-2">Order Info</h6>
                <div class="kv">
                    <span class="text-muted">Order Date</span>
                    <span class="fw-semibold"><asp:Label ID="lblDate" runat="server"></asp:Label></span>
                </div>
                <div class="kv">
                    <span class="text-muted">Payment</span>
                    <span class="fw-semibold"><asp:Label ID="lblPay" runat="server"></asp:Label></span>
                </div>
                <div class="kv">
                    <span class="text-muted">Status</span>
                    <span class="fw-semibold"><asp:Label ID="lblStatus" runat="server"></asp:Label></span>
                </div>
            </div>
        </div>

        <!-- Items -->
        <div class="table-responsive mb-4">
            <table class="table align-middle">
                <thead>
                    <tr>
                        <th>Book</th>
                        <th class="text-end">Price</th>
                        <th class="text-center">Qty</th>
                        <th class="text-end">Total</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptItems" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td class="fw-semibold"><%# Eval("Title") %></td>
                                <td class="text-end">₹ <%# Eval("Price","{0:0.00}") %></td>
                                <td class="text-center"><%# Eval("Quantity") %></td>
                                <td class="text-end fw-bold">₹ <%# Eval("ItemTotal","{0:0.00}") %></td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </div>

        <!-- Total -->
        <div class="row justify-content-end">
            <div class="col-lg-5">
                <div class="kv">
                    <span class="text-muted">Subtotal</span>
                    <span>₹ <asp:Label ID="lblSub" runat="server"></asp:Label></span>
                </div>
                <div class="kv">
                    <span class="text-muted">Delivery</span>
                    <span class="fw-bold text-success">FREE</span>
                </div>
                <div class="kv" style="border-bottom:none;">
                    <span class="fw-bold">Grand Total</span>
                    <span class="fw-bold">₹ <asp:Label ID="lblTotal" runat="server"></asp:Label></span>
                </div>
            </div>
        </div>

    </div>

</div>

</asp:Content>

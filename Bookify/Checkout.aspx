<%@ Page Title="Checkout" Language="C#" MasterPageFile="~/Bookify.master"
    AutoEventWireup="true" CodeFile="Checkout.aspx.cs" Inherits="Checkout" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    body{ background:#fbfbff; }

    .hero{
        background: linear-gradient(135deg,
            rgba(255,182,193,0.22),
            rgba(135,206,235,0.20),
            rgba(186,85,211,0.12));
        border: 1px solid rgba(20,20,43,0.08);
        border-radius: 22px;
        padding: 22px;
        box-shadow: 0 18px 55px rgba(20,20,43,0.08);
        margin-bottom: 18px;
    }
    .hero h3{ margin:0; font-weight:900; letter-spacing:-0.6px; }
    .hero p{ margin:6px 0 0; opacity:.8; }

    .cardx{
        background: rgba(255,255,255,0.92);
        border: 1px solid rgba(20,20,43,0.08);
        border-radius: 22px;
        box-shadow: 0 14px 45px rgba(20,20,43,0.07);
        padding: 18px;
    }

    .form-control,.form-select{
        border-radius: 14px;
        padding: 10px 12px;
    }

    .btn-soft{
        border-radius: 14px;
        font-weight: 900;
        padding: 12px 14px;
        border:0;
        transition:.2s;
    }
    .btn-order{
        background: rgba(186,85,211,0.18);
        color:#4b1966;
    }
    .btn-order:hover{
        transform: translateY(-1px);
        background: rgba(186,85,211,0.26);
    }

    .summary-row{
        display:flex;
        justify-content:space-between;
        align-items:center;
        padding: 10px 0;
        border-bottom: 1px dashed rgba(20,20,43,0.14);
    }
    .summary-row:last-child{ border-bottom:0; }
    .summary-title{ color:#475569; font-weight:700; }
    .summary-val{ font-weight:900; }
</style>

<div class="container py-4">

    <!-- HERO -->
    <div class="hero d-flex justify-content-between align-items-center flex-wrap gap-2">
        <div>
            <h3>Checkout</h3>
            <p>Complete your order securely.</p>
        </div>
        <a class="btn btn-outline-dark" style="border-radius:14px;font-weight:800;" href="Cart.aspx">
            ← Back to Cart
        </a>
    </div>

    <asp:Label ID="lblMsg" runat="server"></asp:Label>

    <div class="row g-4">

        <!-- LEFT: ADDRESS -->
        <div class="col-lg-8">
            <div class="cardx">
                <h5 class="fw-bold mb-3">Delivery Address</h5>

                <div class="row g-3">

                    <div class="col-md-6">
                        <label class="form-label fw-semibold">Full Name *</label>
                        <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" />
                    </div>

                    <div class="col-md-6">
                        <label class="form-label fw-semibold">Phone *</label>
                        <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" />
                    </div>

                    <div class="col-12">
                        <label class="form-label fw-semibold">Address Line *</label>
                        <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" />
                    </div>

                    <div class="col-md-6">
                        <label class="form-label fw-semibold">City *</label>
                        <asp:TextBox ID="txtCity" runat="server" CssClass="form-control" />
                    </div>

                    <div class="col-md-6">
                        <label class="form-label fw-semibold">Pincode *</label>
                        <asp:TextBox ID="txtPincode" runat="server" CssClass="form-control" />
                    </div>

                </div>

                <hr class="my-4" />

                <h5 class="fw-bold mb-3">Payment Method</h5>
                <asp:DropDownList ID="ddlPayment" runat="server" CssClass="form-select">
                    <asp:ListItem Text="Select Payment Method" Value="0" />
                    <asp:ListItem Text="Cash On Delivery (COD)" Value="COD" />
                    <asp:ListItem Text="UPI" Value="UPI" />
                    <asp:ListItem Text="Card" Value="Card" />
                </asp:DropDownList>

                <small class="text-muted d-block mt-2">
                    Note: If your order total is ₹0 (donated books), payment will be auto-set to FREE.
                </small>

            </div>
        </div>

        <!-- RIGHT: ORDER SUMMARY -->
        <div class="col-lg-4">
            <div class="cardx">
                <h5 class="fw-bold mb-3">Order Summary</h5>

                <div class="summary-row">
                    <div class="summary-title">Subtotal</div>
                    <div class="summary-val">₹ <asp:Label ID="lblSubTotal" runat="server" Text="0.00"></asp:Label></div>
                </div>

                <div class="summary-row">
                    <div class="summary-title">Delivery</div>
                    <div class="summary-val">₹ 0.00</div>
                </div>

                <div class="summary-row">
                    <div class="summary-title">Grand Total</div>
                    <div class="summary-val">₹ <asp:Label ID="lblGrandTotal" runat="server" Text="0.00"></asp:Label></div>
                </div>

                <div class="d-grid mt-3">
                    <asp:Button ID="btnPlaceOrder" runat="server"
                        Text="Place Order"
                        CssClass="btn btn-soft btn-order"
                        OnClick="btnPlaceOrder_Click" />
                </div>

            </div>
        </div>

    </div>

</div>

</asp:Content>

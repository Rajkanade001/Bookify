<%@ Page Title="Order Success" Language="C#" MasterPageFile="~/Bookify.master"
    AutoEventWireup="true" CodeFile="OrderSuccess.aspx.cs" Inherits="OrderSuccess" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    body { background:#fbfbff; }
    .success-box{
        background: rgba(255,255,255,0.92);
        border:1px solid rgba(20,20,43,0.08);
        border-radius:24px;
        box-shadow:0 18px 55px rgba(20,20,43,0.08);
        padding:40px;
        text-align:center;
    }
    .tick{
        width:80px;height:80px;
        border-radius:999px;
        margin:0 auto 20px;
        display:flex;
        align-items:center;
        justify-content:center;
        font-size:38px;
        background: rgba(34,197,94,0.15);
        color: #1a7f3c;
        font-weight:900;
    }
    .btn-soft{
        border-radius:14px;
        font-weight:700;
        padding:12px 18px;
        border:0;
        background: rgba(186,85,211,0.18);
        color:#4b1966;
    }
</style>

<div class="container py-5">
    <div class="success-box">
        <div class="tick">✓</div>
        <h2 class="fw-bold">Order Placed Successfully!</h2>
        <p class="text-muted mb-3">
            Thank you for shopping with Bookify 💜
        </p>

        <div class="fw-bold mb-4">
            Order ID:
            <asp:Label ID="lblOrderId" runat="server"></asp:Label>
        </div>

        <a href="Books.aspx" class="btn btn-soft">Continue Shopping</a>
    </div>
</div>

</asp:Content>

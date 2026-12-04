<%@ Page Title="Book Details" Language="C#" MasterPageFile="~/Bookify.master" AutoEventWireup="true" CodeFile="BookDetails.aspx.cs" Inherits="BookDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet" />

    <style>
        body { font-family: 'Inter', sans-serif; background: #fbfbff; }

        .details-wrap{
            background: rgba(255,255,255,0.9);
            border: 1px solid rgba(20,20,43,0.08);
            border-radius: 26px;
            box-shadow: 0 16px 55px rgba(20,20,43,0.08);
            overflow:hidden;
        }

        .img-wrap{
            min-height: 420px;
            background: linear-gradient(135deg, rgba(255,182,193,0.25), rgba(135,206,235,0.22), rgba(186,85,211,0.14));
            display:flex;
            align-items:center;
            justify-content:center;
            padding: 22px;
        }

        .book-img{
            max-height: 420px;
            width:auto;
            border-radius: 22px;
            background:#fff;
            box-shadow:0 18px 40px rgba(0,0,0,0.10);
        }

        .badge-soft {
            border-radius: 999px;
            padding: 7px 12px;
            font-weight: 700;
            font-size: 0.82rem;
            background: rgba(255,182,193,0.26);
            color: #6b1134;
            display:inline-block;
        }

        .title { font-weight: 900; letter-spacing:-0.6px; font-size: 2rem; }
        .author { opacity: 0.75; font-size: 1rem; }
        .price { font-weight: 900; font-size: 1.6rem; color:#2a2a48; }

        .btn-soft{
            border-radius: 14px;
            padding: 12px 16px;
            font-weight: 700;
            border:0;
            transition:0.25s ease;
        }
        .btn-soft-primary{ background: rgba(186,85,211,0.18); color:#4b1966; }
        .btn-soft-primary:hover{ transform: translateY(-1px); background: rgba(186,85,211,0.26); }

        .btn-soft-sky{ background: rgba(135,206,235,0.25); color:#0e3f55; }
        .btn-soft-sky:hover{ transform: translateY(-1px); background: rgba(135,206,235,0.35); }

        .desc-box{
            background: rgba(255,255,255,0.75);
            border: 1px solid rgba(20,20,43,0.07);
            border-radius: 18px;
            padding: 16px;
        }

        .fade-in { animation: fadeIn 0.55s ease both; }
        @keyframes fadeIn { from {opacity:0; transform: translateY(10px);} to {opacity:1; transform: translateY(0);} }
    </style>

    <div class="container py-4 fade-in">

        <div class="d-flex justify-content-between align-items-center mb-3">
            <a href="Books.aspx" class="btn btn-soft btn-soft-sky">← Back to Books</a>
            <a href="Cart.aspx" class="btn btn-soft btn-soft-primary">Go to Cart</a>
        </div>

        <asp:Panel ID="pnlMain" runat="server" CssClass="details-wrap">
            <div class="row g-0">
                <div class="col-lg-5">
                    <div class="img-wrap">
                        <asp:Image ID="imgBook" runat="server" CssClass="book-img" />
                    </div>
                </div>

                <div class="col-lg-7">
                    <div class="p-4 p-lg-5">

                        <asp:Label ID="lblCategory" runat="server" CssClass="badge-soft"></asp:Label>

                        <div class="mt-3">
                            <asp:Label ID="lblTitle" runat="server" CssClass="title d-block"></asp:Label>
                            <asp:Label ID="lblAuthor" runat="server" CssClass="author d-block"></asp:Label>
                        </div>

                        <div class="mt-3">
                            <asp:Label ID="lblPrice" runat="server" CssClass="price"></asp:Label>
                        </div>

                        <div class="mt-4 desc-box">
                            <h6 class="fw-bold mb-2">Description</h6>
                            <asp:Label ID="lblDesc" runat="server"></asp:Label>
                        </div>

                        <div class="row g-3 align-items-end mt-4">
                            <div class="col-sm-4">
                                <label class="form-label fw-semibold">Quantity</label>
                                <asp:DropDownList ID="ddlQty" runat="server" CssClass="form-select" style="border-radius:14px;">
                                </asp:DropDownList>
                            </div>

                            <div class="col-sm-8 d-grid">
                                <asp:Button ID="btnAddToCart" runat="server" Text="Add to Cart"
                                    CssClass="btn btn-soft btn-soft-primary" OnClick="btnAddToCart_Click" />
                            </div>
                        </div>

                        <asp:Label ID="lblMsg" runat="server" CssClass="text-success fw-semibold mt-3 d-block"></asp:Label>

                    </div>
                </div>
            </div>
        </asp:Panel>

    </div>

</asp:Content>

<%@ Page Title="Books" Language="C#" MasterPageFile="~/Bookify.master"
    AutoEventWireup="true" CodeFile="Books.aspx.cs" Inherits="Books" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" Runat="Server">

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
    .hero h2{
        font-weight: 900;
        letter-spacing:-0.7px;
        margin:0;
    }
    .hero p{ margin:6px 0 0; opacity:.8; }

    .filter{
        border-radius: 16px;
        padding: 11px 12px;
        border: 1px solid rgba(20,20,43,0.12);
    }

    .wrap{
        background: rgba(255,255,255,0.92);
        border: 1px solid rgba(20,20,43,0.08);
        border-radius: 22px;
        box-shadow: 0 14px 45px rgba(20,20,43,0.07);
        padding: 18px;
    }

    .book-card{
        background: rgba(255,255,255,0.95);
        border: 1px solid rgba(20,20,43,0.08);
        border-radius: 22px;
        overflow:hidden;
        box-shadow: 0 12px 36px rgba(20,20,43,0.06);
        transition: .22s;
        height: 100%;
    }
    .book-card:hover{ transform: translateY(-3px); }

    .img-wrap{
        background: linear-gradient(135deg,
            rgba(135,206,235,0.20),
            rgba(255,182,193,0.22),
            rgba(186,85,211,0.10));
        padding: 16px;
        display:flex;
        justify-content:center;
        align-items:center;
        min-height: 240px;
    }
    .book-img{
        height: 210px;
        border-radius: 18px;
        box-shadow: 0 16px 36px rgba(0,0,0,0.12);
        background:#fff;
    }

    .price{
        font-weight:900;
        font-size:1.1rem;
        color:#1f2937;
    }

    .badge-soft{
        display:inline-block;
        padding: 7px 11px;
        border-radius: 999px;
        font-weight: 900;
        font-size: .78rem;
        border: 1px solid rgba(20,20,43,0.08);
    }
    .badge-donated{
        background: rgba(34,197,94,0.18);
        color: #166534;
    }

    .btn-soft{
        border-radius: 14px;
        font-weight: 800;
        padding: 10px 12px;
        border:0;
        transition:.2s;
    }
    .btn-soft-primary{ background: rgba(186,85,211,0.18); color:#4b1966; }
    .btn-soft-primary:hover{ transform:translateY(-1px); background: rgba(186,85,211,0.25); }

    .btn-soft-sky{ background: rgba(135,206,235,0.26); color:#0e3f55; }
    .btn-soft-sky:hover{ transform:translateY(-1px); background: rgba(135,206,235,0.35); }

    .fade-in{ animation:fade .55s ease both; }
    @keyframes fade{ from{opacity:0; transform:translateY(12px);} to{opacity:1; transform:translateY(0);} }
</style>

<div class="container py-4 fade-in">

    <!-- HERO -->
    <div class="hero d-flex justify-content-between align-items-center flex-wrap gap-2">
        <div>
            <h2>Buy Books</h2>
            <p>Explore premium books + donated free books 💜</p>
        </div>

        <a href="Cart.aspx" class="btn btn-soft btn-soft-primary">
            <i class="bi bi-cart3"></i> Cart
        </a>
    </div>

    <asp:Label ID="lblMsg" runat="server"></asp:Label>

    <!-- FILTERS -->
    <div class="wrap mb-4">
        <div class="row g-3">

            <div class="col-md-5">
                <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control filter"
                    placeholder="Search by title / author..." AutoPostBack="true"
                    OnTextChanged="txtSearch_TextChanged" />
            </div>

            <div class="col-md-3">
                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-select filter"
                    AutoPostBack="true" OnSelectedIndexChanged="ddlCategory_SelectedIndexChanged">
                </asp:DropDownList>
            </div>

            <div class="col-md-2">
                <asp:DropDownList ID="ddlType" runat="server" CssClass="form-select filter"
                    AutoPostBack="true" OnSelectedIndexChanged="ddlType_SelectedIndexChanged">
                    <asp:ListItem Text="All Books" Value="All" />
                    <asp:ListItem Text="Paid Books" Value="Paid" />
                    <asp:ListItem Text="Donated (Free)" Value="Donated" />
                </asp:DropDownList>
            </div>

            <div class="col-md-2">
                <asp:DropDownList ID="ddlSort" runat="server" CssClass="form-select filter"
                    AutoPostBack="true" OnSelectedIndexChanged="ddlSort_SelectedIndexChanged">
                    <asp:ListItem Text="Sort: Latest" Value="Latest" />
                    <asp:ListItem Text="Sort: Price Low" Value="PriceLow" />
                    <asp:ListItem Text="Sort: Price High" Value="PriceHigh" />
                </asp:DropDownList>
            </div>

        </div>
    </div>

    <!-- BOOK GRID -->
    <div class="row g-4">
        <asp:Repeater ID="rptBooks" runat="server">
            <ItemTemplate>
                <div class="col-12 col-sm-6 col-lg-4 col-xl-3">
                    <div class="book-card">

                        <div class="img-wrap">
                            <img src='<%# Eval("ImageUrl") %>' class="book-img" />
                        </div>

                        <div class="p-3">
                            <div class="d-flex justify-content-between align-items-start">
                                <div class="me-2">
                                    <div class="fw-bold"><%# Eval("Title") %></div>
                                    <div class="text-muted small">by <%# Eval("Author") %></div>
                                </div>

                                <div>
                                    <%# Convert.ToBoolean(Eval("IsDonated")) 
                                        ? "<span class='badge-soft badge-donated'>Donated</span>" 
                                        : "" %>
                                </div>
                            </div>

                            <div class="mt-2 d-flex justify-content-between align-items-center">
                                <span class="price">
                                    <%# Convert.ToBoolean(Eval("IsDonated")) 
                                        ? "FREE" 
                                        : ("₹ " + string.Format("{0:0.00}", Eval("Price"))) %>
                                </span>
                                <span class="text-muted small"><%# Eval("CategoryName") %></span>
                            </div>

                            <div class="d-grid gap-2 mt-3">
                                <a class="btn btn-soft btn-soft-sky"
                                   href='BookDetails.aspx?id=<%# Eval("BookId") %>'>
                                    View Details
                                </a>

                                <a class="btn btn-soft btn-soft-primary"
                                   href='Cart.aspx?action=add&id=<%# Eval("BookId") %>'>
                                    Add to Cart
                                </a>
                            </div>
                        </div>

                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>

</div>

</asp:Content>

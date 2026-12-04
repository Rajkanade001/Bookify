<%@ Page Title="Donate Book" Language="C#" MasterPageFile="~/Bookify.master"
    AutoEventWireup="true" CodeFile="DonateBook.aspx.cs" Inherits="DonateBook" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    body{ background:#fbfbff; }
    .page-card{
        background: rgba(255,255,255,0.92);
        border:1px solid rgba(20,20,43,0.08);
        border-radius:24px;
        box-shadow:0 18px 55px rgba(20,20,43,0.08);
        padding:26px;
    }
    .hero{
        background: linear-gradient(135deg, rgba(255,182,193,0.25), rgba(135,206,235,0.22), rgba(186,85,211,0.14));
        border:1px solid rgba(20,20,43,0.08);
        border-radius:22px;
        padding:20px;
        margin-bottom:20px;
    }
    .hero h3{ font-weight:900; margin:0; letter-spacing:-0.5px; }
    .hero p{ margin:6px 0 0; color:#334155; opacity:.8; }

    .btn-soft{
        border-radius:14px;
        font-weight:700;
        padding:12px 16px;
        border:0;
        background: rgba(186,85,211,0.18);
        color:#4b1966;
    }

    .form-control,.form-select{ border-radius:14px; padding:10px 12px; }
</style>

<div class="container py-4">

    <div class="hero d-flex justify-content-between align-items-center flex-wrap gap-2">
        <div>
            <h3>Donate a Book</h3>
            <p>Help others learn — donate your book in just 1 minute 💜</p>
        </div>
        <a href="MyDonations.aspx" class="btn btn-soft">My Donations</a>
    </div>

    <div class="page-card">
        <asp:Label ID="lblMsg" runat="server"></asp:Label>

        <div class="row g-3">

            <div class="col-md-6">
                <label class="form-label fw-semibold">Book Title *</label>
                <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" />
            </div>

            <div class="col-md-6">
                <label class="form-label fw-semibold">Author</label>
                <asp:TextBox ID="txtAuthor" runat="server" CssClass="form-control" />
            </div>

            <div class="col-md-6">
                <label class="form-label fw-semibold">Category</label>
                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-select"></asp:DropDownList>
            </div>

            <div class="col-md-6">
                <label class="form-label fw-semibold">Condition *</label>
                <asp:DropDownList ID="ddlCondition" runat="server" CssClass="form-select">
                    <asp:ListItem Text="Select Condition" Value="" />
                    <asp:ListItem Text="New" Value="New" />
                    <asp:ListItem Text="Like New" Value="Like New" />
                    <asp:ListItem Text="Good" Value="Good" />
                    <asp:ListItem Text="Fair" Value="Fair" />
                </asp:DropDownList>
            </div>

            <div class="col-12">
                <label class="form-label fw-semibold">Description</label>
                <asp:TextBox ID="txtDesc" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4" />
            </div>

            <div class="col-md-6">
                <label class="form-label fw-semibold">Upload Image</label>
                <asp:FileUpload ID="fuImage" runat="server" CssClass="form-control" />
                <small class="text-muted">Allowed: JPG/PNG/WebP</small>
            </div>

            <div class="col-md-6">
                <label class="form-label fw-semibold">OR Image URL</label>
                <asp:TextBox ID="txtImageUrl" runat="server" CssClass="form-control" placeholder="https://..." />
            </div>

            <div class="col-12 d-grid mt-2">
                <asp:Button ID="btnSubmit" runat="server" Text="Submit Donation Request"
                    CssClass="btn btn-soft" OnClick="btnSubmit_Click" />
            </div>

        </div>
    </div>

</div>

</asp:Content>

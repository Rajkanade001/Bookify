<%@ Page Title="Manage Books" Language="C#" MasterPageFile="~/Bookify.master"
    AutoEventWireup="true" CodeFile="ManageBooks.aspx.cs" Inherits="ManageBooks" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    body{ background:#fbfbff; }

    .hero{
        background: linear-gradient(135deg, rgba(99,102,241,0.18), rgba(56,189,248,0.18), rgba(236,72,153,0.14));
        border: 1px solid rgba(20,20,43,0.08);
        border-radius: 22px;
        padding: 22px;
        box-shadow: 0 18px 55px rgba(20,20,43,0.08);
        margin-bottom:18px;
    }
    .hero h3{ margin:0; font-weight:900; letter-spacing:-0.6px; }

    .cardx{
        background: rgba(255,255,255,0.92);
        border: 1px solid rgba(20,20,43,0.08);
        border-radius: 22px;
        box-shadow: 0 14px 45px rgba(20,20,43,0.07);
        overflow:hidden;
    }

    .form-control,.form-select{
        border-radius:14px;
        padding:10px 12px;
    }

    .btn-soft{
        border-radius:14px;
        font-weight:900;
        padding:11px 14px;
        border:0;
        transition:.2s;
    }
    .btn-save{ background: rgba(34,197,94,0.18); color:#166534; }
    .btn-save:hover{ transform:translateY(-1px); background: rgba(34,197,94,0.28); }
    .btn-clear{ background: rgba(99,102,241,0.18); color:#1f2a7a; }
    .btn-clear:hover{ transform:translateY(-1px); background: rgba(99,102,241,0.26); }

    .img-thumb{
        height:58px;
        border-radius:12px;
        box-shadow: 0 10px 22px rgba(0,0,0,0.12);
        background:#fff;
    }

    .badge-soft{
        padding:7px 11px;
        border-radius:999px;
        font-weight:900;
        font-size:.82rem;
        display:inline-block;
        border:1px solid rgba(20,20,43,0.08);
    }
    .b-active{ background: rgba(34,197,94,0.16); color:#166534; }
    .b-inactive{ background: rgba(255,0,0,0.10); color:#a40000; }

    .filter{
        border-radius:14px;
        padding:10px 12px;
        border: 1px solid rgba(20,20,43,0.12);
    }
</style>

<div class="container py-4">

    <div class="hero d-flex justify-content-between align-items-center flex-wrap gap-2">
        <div>
            <h3>Manage Books</h3>
            <div class="text-muted">Add/Edit/Disable books (premium admin CRUD).</div>
        </div>
        <a href="AdminDashboard.aspx" class="btn btn-outline-dark" style="border-radius:14px;font-weight:800;">
            ← Dashboard
        </a>
    </div>

    <asp:Label ID="lblMsg" runat="server"></asp:Label>

    <!-- FORM -->
    <div class="cardx p-4 mb-4">
        <h5 class="fw-bold mb-3">Book Form</h5>

        <asp:HiddenField ID="hfBookId" runat="server" />

        <div class="row g-3">
            <div class="col-md-6">
                <label class="form-label fw-semibold">Title *</label>
                <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" />
            </div>

            <div class="col-md-6">
                <label class="form-label fw-semibold">Author *</label>
                <asp:TextBox ID="txtAuthor" runat="server" CssClass="form-control" />
            </div>

            <div class="col-md-4">
                <label class="form-label fw-semibold">Category *</label>
                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-select"></asp:DropDownList>
            </div>

            <div class="col-md-4">
                <label class="form-label fw-semibold">Price (₹) *</label>
                <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control" />
            </div>

            <div class="col-md-4">
                <label class="form-label fw-semibold">Stock *</label>
                <asp:TextBox ID="txtStock" runat="server" CssClass="form-control" Text="10" />
            </div>

            <div class="col-12">
                <label class="form-label fw-semibold">Description</label>
                <asp:TextBox ID="txtDesc" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4" />
            </div>

            <div class="col-md-8">
                <label class="form-label fw-semibold">Image URL</label>
                <asp:TextBox ID="txtImg" runat="server" CssClass="form-control"
                    placeholder="https://..." />
            </div>

            <div class="col-md-4">
                <label class="form-label fw-semibold">Active</label>
                <asp:DropDownList ID="ddlActive" runat="server" CssClass="form-select">
                    <asp:ListItem Text="Active" Value="1" />
                    <asp:ListItem Text="Inactive" Value="0" />
                </asp:DropDownList>
            </div>

            <div class="col-12 d-flex gap-2 flex-wrap">
                <asp:Button ID="btnSave" runat="server"
                    Text="Save Book" CssClass="btn btn-soft btn-save"
                    OnClick="btnSave_Click" />

                <asp:Button ID="btnClear" runat="server"
                    Text="Clear" CssClass="btn btn-soft btn-clear"
                    OnClick="btnClear_Click" CausesValidation="false" />
            </div>
        </div>
    </div>

    <!-- FILTERS -->
    <div class="row g-3 mb-3">
        <div class="col-md-4">
            <asp:DropDownList ID="ddlFilterCategory" runat="server" CssClass="form-select filter"
                AutoPostBack="true" OnSelectedIndexChanged="ddlFilterCategory_SelectedIndexChanged"></asp:DropDownList>
        </div>
        <div class="col-md-4">
            <asp:DropDownList ID="ddlFilterStatus" runat="server" CssClass="form-select filter"
                AutoPostBack="true" OnSelectedIndexChanged="ddlFilterStatus_SelectedIndexChanged">
                <asp:ListItem Text="All Books" Value="All" />
                <asp:ListItem Text="Active" Value="1" />
                <asp:ListItem Text="Inactive" Value="0" />
            </asp:DropDownList>
        </div>
        <div class="col-md-4">
            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control filter"
                placeholder="Search title / author..."
                AutoPostBack="true" OnTextChanged="txtSearch_TextChanged" />
        </div>
    </div>

    <!-- GRID -->
    <div class="cardx p-3">
        <div class="table-responsive">
            <asp:GridView ID="gv" runat="server" AutoGenerateColumns="false"
                CssClass="table align-middle mb-0"
                DataKeyNames="BookId"
                OnRowCommand="gv_RowCommand">
                <Columns>

                    <asp:BoundField DataField="BookId" HeaderText="ID" />

                    <asp:TemplateField HeaderText="Book">
                        <ItemTemplate>
                            <div class="d-flex gap-3 align-items-center">
                                <img src='<%# Eval("ImageUrl") %>' class="img-thumb" />
                                <div>
                                    <div class="fw-bold"><%# Eval("Title") %></div>
                                    <small class="text-muted">by <%# Eval("Author") %></small><br />
                                    <small class="text-muted"><%# Eval("CategoryName") %></small>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:BoundField DataField="Price" HeaderText="Price" DataFormatString="₹ {0:0.00}" />
                    <asp:BoundField DataField="Stock" HeaderText="Stock" />

                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <%# GetActiveBadge(Convert.ToBoolean(Eval("IsActive"))) %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Action">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnEdit" runat="server"
                                CommandName="editrow"
                                CommandArgument='<%# Eval("BookId") %>'
                                CssClass="btn btn-sm btn-outline-secondary"
                                Style="border-radius:12px;font-weight:900;">
                                Edit
                            </asp:LinkButton>

                            <asp:LinkButton ID="btnToggle" runat="server"
                                CommandName="toggle"
                                CommandArgument='<%# Eval("BookId") %>'
                                CssClass="btn btn-sm btn-outline-danger ms-1"
                                Style="border-radius:12px;font-weight:900;"
                                OnClientClick="return confirm('Are you sure? This will toggle Active/Inactive.');">
                                Toggle
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>

                </Columns>
            </asp:GridView>
        </div>
    </div>

</div>

</asp:Content>

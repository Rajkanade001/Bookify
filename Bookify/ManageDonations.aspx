<%@ Page Title="Manage Donations" Language="C#" MasterPageFile="~/Bookify.master"
    AutoEventWireup="true" CodeFile="ManageDonations.aspx.cs" Inherits="ManageDonations" %>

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

    .badge-soft{
        padding:7px 11px;
        border-radius:999px;
        font-weight:900;
        font-size:.82rem;
        display:inline-block;
    }
    .b-pending{ background: rgba(255,182,193,0.25); color:#6b1134; }
    .b-approved{ background: rgba(34,197,94,0.18); color:#166534; }
    .b-rejected{ background: rgba(255,0,0,0.12); color:#a40000; }

    .btn-soft{
        border-radius:12px;
        font-weight:800;
        padding:8px 12px;
        border:0;
        transition:.2s;
    }
    .btn-approve{ background: rgba(34,197,94,0.18); color:#166534; }
    .btn-reject{ background: rgba(255,0,0,0.12); color:#a40000; }

    .filter{
        border-radius:14px;
        padding:10px 12px;
        border: 1px solid rgba(20,20,43,0.12);
    }
</style>

<div class="container py-4">

    <div class="hero d-flex justify-content-between align-items-center flex-wrap gap-2">
        <div>
            <h3>Manage Donations</h3>
            <div class="text-muted">Approve/Reject donation requests.</div>
        </div>
        <a href="AdminDashboard.aspx" class="btn btn-outline-dark" style="border-radius:14px;font-weight:800;">
            ← Dashboard
        </a>
    </div>

    <asp:Label ID="lblMsg" runat="server"></asp:Label>

    <!-- Filters -->
    <div class="row g-3 mb-3">
        <div class="col-md-4">
            <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select filter" AutoPostBack="true" OnSelectedIndexChanged="ddlStatus_SelectedIndexChanged">
                <asp:ListItem Text="All" Value="All" />
                <asp:ListItem Text="Pending" Value="Pending" />
                <asp:ListItem Text="Approved" Value="Approved" />
                <asp:ListItem Text="Rejected" Value="Rejected" />
            </asp:DropDownList>
        </div>
        <div class="col-md-8">
            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control filter"
                placeholder="Search by book title / user email..." AutoPostBack="true" OnTextChanged="txtSearch_TextChanged" />
        </div>
    </div>

    <!-- Table -->
    <div class="cardx p-3">
        <div class="table-responsive">
            <asp:GridView ID="gv" runat="server" AutoGenerateColumns="false" CssClass="table align-middle mb-0"
                OnRowCommand="gv_RowCommand" DataKeyNames="DonationId">
                <Columns>

                    <asp:BoundField DataField="DonationId" HeaderText="ID" />

                    <asp:TemplateField HeaderText="Book">
                        <ItemTemplate>
                            <div class="fw-bold"><%# Eval("BookTitle") %></div>
                            <small class="text-muted">Author: <%# Eval("Author") %></small><br />
                            <small class="text-muted">Condition: <%# Eval("BookCondition") %></small>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:BoundField DataField="Email" HeaderText="User Email" />

                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <%# GetBadge(Eval("Status").ToString()) %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:BoundField DataField="CreatedAt" HeaderText="Date" DataFormatString="{0:dd MMM yyyy}" />

                    <asp:TemplateField HeaderText="Admin Note">
                        <ItemTemplate>
                            <asp:TextBox ID="txtNote" runat="server" CssClass="form-control"
                                Text='<%# Eval("AdminNote") %>' placeholder="Optional note..."
                                Style="border-radius:14px;" />
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Action">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnApprove" runat="server"
                                CommandName="approve"
                                CommandArgument='<%# Eval("DonationId") %>'
                                CssClass="btn btn-soft btn-approve btn-sm">
                                Approve
                            </asp:LinkButton>

                            <asp:LinkButton ID="btnReject" runat="server"
                                CommandName="reject"
                                CommandArgument='<%# Eval("DonationId") %>'
                                CssClass="btn btn-soft btn-reject btn-sm ms-1">
                                Reject
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>

                </Columns>
            </asp:GridView>
        </div>
    </div>

</div>

</asp:Content>

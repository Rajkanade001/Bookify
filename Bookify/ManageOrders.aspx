<%@ Page Title="Manage Orders" Language="C#" MasterPageFile="~/Bookify.master"
    AutoEventWireup="true" CodeFile="ManageOrders.aspx.cs" Inherits="ManageOrders" %>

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

    .filter{
        border-radius:14px;
        padding:10px 12px;
        border: 1px solid rgba(20,20,43,0.12);
    }

    .btn-soft{
        border-radius:12px;
        font-weight:900;
        padding:8px 12px;
        border:0;
        background: rgba(99,102,241,0.18);
        color:#1f2a7a;
        transition:.2s;
    }
    .btn-soft:hover{ transform:translateY(-1px); background: rgba(99,102,241,0.26); }

    .dd-status{
        border-radius: 12px;
        padding: 8px 10px;
    }

    .badge-soft{
        padding:7px 11px;
        border-radius:999px;
        font-weight:900;
        font-size:.82rem;
        display:inline-block;
        border:1px solid rgba(20,20,43,0.08);
    }
    .b-placed{ background: rgba(135,206,235,0.24); color:#0e3f55; }
    .b-processing{ background: rgba(236,72,153,0.14); color:#7b0b35; }
    .b-delivered{ background: rgba(34,197,94,0.18); color:#166534; }
    .b-cancelled{ background: rgba(255,0,0,0.12); color:#a40000; }
</style>

<div class="container py-4">

    <div class="hero d-flex justify-content-between align-items-center flex-wrap gap-2">
        <div>
            <h3>Manage Orders</h3>
            <div class="text-muted">Track orders and update delivery status.</div>
        </div>
        <a href="AdminDashboard.aspx" class="btn btn-outline-dark" style="border-radius:14px;font-weight:800;">
            ← Dashboard
        </a>
    </div>

    <asp:Label ID="lblMsg" runat="server"></asp:Label>

    <!-- Filters -->
    <div class="row g-3 mb-3">
        <div class="col-md-4">
            <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select filter"
                AutoPostBack="true" OnSelectedIndexChanged="ddlStatus_SelectedIndexChanged">
                <asp:ListItem Text="All Status" Value="All" />
                <asp:ListItem Text="Placed" Value="Placed" />
                <asp:ListItem Text="Processing" Value="Processing" />
                <asp:ListItem Text="Delivered" Value="Delivered" />
                <asp:ListItem Text="Cancelled" Value="Cancelled" />
            </asp:DropDownList>
        </div>

        <div class="col-md-8">
            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control filter"
                placeholder="Search by OrderId / Name / Phone / City..."
                AutoPostBack="true" OnTextChanged="txtSearch_TextChanged" />
        </div>
    </div>

    <!-- Orders Table -->
    <div class="cardx p-3">
        <div class="table-responsive">

            <asp:GridView ID="gv" runat="server"
                AutoGenerateColumns="false"
                CssClass="table align-middle mb-0"
                DataKeyNames="OrderId"
                OnRowCommand="gv_RowCommand"
                OnRowUpdating="gv_RowUpdating"
                AutoGenerateEditButton="false">

                <Columns>

                    <asp:BoundField DataField="OrderId" HeaderText="Order #" />

                    <asp:TemplateField HeaderText="Customer">
                        <ItemTemplate>
                            <div class="fw-bold"><%# Eval("FullName") %></div>
                            <small class="text-muted">
                                <%# Eval("Phone") %> · <%# Eval("City") %> - <%# Eval("Pincode") %>
                            </small>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Total">
                        <ItemTemplate>
                            <span class="fw-bold">₹ <%# Eval("TotalAmount","{0:0.00}") %></span><br />
                            <small class="text-muted"><%# Eval("PaymentMode") %></small>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <%# GetStatusBadge(Eval("OrderStatus").ToString()) %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:BoundField DataField="CreatedAt" HeaderText="Date"
                        DataFormatString="{0:dd MMM yyyy, hh:mm tt}" />

                    <asp:TemplateField HeaderText="Update Status">
                        <ItemTemplate>
                            <asp:DropDownList ID="ddlRowStatus" runat="server" CssClass="form-select dd-status"
                                SelectedValue='<%# Eval("OrderStatus") %>'>
                                <asp:ListItem Text="Placed" Value="Placed" />
                                <asp:ListItem Text="Processing" Value="Processing" />
                                <asp:ListItem Text="Delivered" Value="Delivered" />
                                <asp:ListItem Text="Cancelled" Value="Cancelled" />
                            </asp:DropDownList>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Action">
                        <ItemTemplate>

                            <!-- ✅ CUSTOM COMMAND NAME (IMPORTANT) -->
                            <asp:LinkButton ID="btnUpdate" runat="server"
                                CommandName="updateorder"
                                CommandArgument='<%# Eval("OrderId") %>'
                                CssClass="btn btn-soft btn-sm"
                                CausesValidation="false">
                                Update
                            </asp:LinkButton>

                            <a class="btn btn-outline-secondary btn-sm ms-1"
                               style="border-radius:12px;font-weight:800;"
                               href='OrderDetails.aspx?id=<%# Eval("OrderId") %>'>
                                View
                            </a>

                        </ItemTemplate>
                    </asp:TemplateField>

                </Columns>

            </asp:GridView>

        </div>
    </div>

</div>

</asp:Content>

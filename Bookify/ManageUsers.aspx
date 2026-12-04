<%@ Page Title="Manage Users" Language="C#" MasterPageFile="~/Bookify.master"
    AutoEventWireup="true" CodeFile="ManageUsers.aspx.cs" Inherits="ManageUsers" %>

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
        transition:.2s;
    }
    .btn-role{ background: rgba(99,102,241,0.18); color:#1f2a7a; }
    .btn-role:hover{ transform:translateY(-1px); background: rgba(99,102,241,0.26); }

    .btn-block{ background: rgba(255,0,0,0.12); color:#a40000; }
    .btn-unblock{ background: rgba(34,197,94,0.18); color:#166534; }

    .badge-soft{
        padding:7px 11px;
        border-radius:999px;
        font-weight:900;
        font-size:.82rem;
        display:inline-block;
        border:1px solid rgba(20,20,43,0.08);
    }
    .b-admin{ background: rgba(236,72,153,0.14); color:#7b0b35; }
    .b-user{ background: rgba(135,206,235,0.24); color:#0e3f55; }

    .b-active{ background: rgba(34,197,94,0.18); color:#166534; }
    .b-inactive{ background: rgba(255,0,0,0.12); color:#a40000; }
</style>

<div class="container py-4">

    <div class="hero d-flex justify-content-between align-items-center flex-wrap gap-2">
        <div>
            <h3>Manage Users</h3>
            <div class="text-muted">Roles, security and user blocking control.</div>
        </div>
        <a href="AdminDashboard.aspx" class="btn btn-outline-dark" style="border-radius:14px;font-weight:800;">
            ← Dashboard
        </a>
    </div>

    <asp:Label ID="lblMsg" runat="server"></asp:Label>

    <!-- Search -->
    <div class="row g-3 mb-3">
        <div class="col-md-12">
            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control filter"
                placeholder="Search user by name/email..."
                AutoPostBack="true" OnTextChanged="txtSearch_TextChanged" />
        </div>
    </div>

    <!-- Users Grid -->
    <div class="cardx p-3">
        <div class="table-responsive">
            <asp:GridView ID="gv" runat="server" AutoGenerateColumns="false"
                CssClass="table align-middle mb-0"
                DataKeyNames="Id"
                OnRowCommand="gv_RowCommand">
                <Columns>

                    <asp:BoundField DataField="Id" HeaderText="ID" />

                    <asp:TemplateField HeaderText="User">
                        <ItemTemplate>
                            <div class="fw-bold"><%# Eval("FullName") %></div>
                            <small class="text-muted"><%# Eval("Email") %></small>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Role">
                        <ItemTemplate>
                            <%# GetRoleBadge(Eval("Role").ToString()) %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <%# GetActiveBadge(Convert.ToBoolean(Eval("IsActive"))) %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:BoundField DataField="CreatedAt" HeaderText="Created"
                        DataFormatString="{0:dd MMM yyyy}" />

                    <asp:TemplateField HeaderText="Update Role">
                        <ItemTemplate>
                            <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-select"
                                Style="border-radius:12px;"
                                SelectedValue='<%# Eval("Role") %>'>
                                <asp:ListItem Text="User" Value="User" />
                                <asp:ListItem Text="Admin" Value="Admin" />
                            </asp:DropDownList>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Action">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnSaveRole" runat="server"
                                CommandName="saverole"
                                CommandArgument='<%# Eval("Id") %>'
                                CssClass="btn btn-soft btn-role btn-sm">
                                Save Role
                            </asp:LinkButton>

                            <asp:LinkButton ID="btnToggle" runat="server"
                                CommandName="toggle"
                                CommandArgument='<%# Eval("Id") %>'
                                CssClass='<%# Convert.ToBoolean(Eval("IsActive")) ? "btn btn-soft btn-block btn-sm ms-1" : "btn btn-soft btn-unblock btn-sm ms-1" %>'
                                OnClientClick="return confirm('Are you sure?');">
                                <%# Convert.ToBoolean(Eval("IsActive")) ? "Block" : "Unblock" %>
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>

                </Columns>
            </asp:GridView>
        </div>
    </div>

</div>

</asp:Content>

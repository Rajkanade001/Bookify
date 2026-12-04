<%@ Page Title="My Donations" Language="C#" MasterPageFile="~/Bookify.master"
    AutoEventWireup="true" CodeFile="MyDonations.aspx.cs" Inherits="MyDonations" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    body{ background:#fbfbff; }
    .cardx{
        background: rgba(255,255,255,0.92);
        border:1px solid rgba(20,20,43,0.08);
        border-radius:24px;
        box-shadow:0 18px 55px rgba(20,20,43,0.08);
        padding:18px;
    }
    .badge-soft{
        padding:7px 12px;border-radius:999px;font-weight:700;font-size:.85rem;
    }
    .b-pending{ background: rgba(255,182,193,0.25); color:#6b1134; }
    .b-approved{ background: rgba(34,197,94,0.18); color:#166534; }
    .b-rejected{ background: rgba(255,0,0,0.12); color:#a40000; }
</style>

<div class="container py-4">

    <div class="d-flex justify-content-between mb-3">
        <h3 class="fw-bold mb-0">My Donations</h3>
        <a href="DonateBook.aspx" class="btn btn-sm btn-primary" style="border-radius:14px;">+ Donate New</a>
    </div>

    <div class="cardx">
        <asp:Repeater ID="rptDonations" runat="server">
            <HeaderTemplate>
                <table class="table align-middle mb-0">
                    <thead>
                        <tr>
                            <th>Book</th>
                            <th>Condition</th>
                            <th>Status</th>
                            <th>Date</th>
                            <th>Admin Note</th>
                        </tr>
                    </thead>
                    <tbody>
            </HeaderTemplate>

            <ItemTemplate>
                <tr>
                    <td class="fw-semibold"><%# Eval("BookTitle") %></td>
                    <td><%# Eval("BookCondition") %></td>
                    <td><%# GetBadge(Eval("Status").ToString()) %></td>
                    <td><%# Eval("CreatedAt","{0:dd MMM yyyy}") %></td>
                    <td class="text-muted"><%# Eval("AdminNote") %></td>
                </tr>
            </ItemTemplate>

            <FooterTemplate>
                    </tbody>
                </table>
            </FooterTemplate>
        </asp:Repeater>
    </div>

</div>

</asp:Content>

<%@ Page Title="My Listings"
    Language="C#"
    MasterPageFile="~/Bookify.master"
    AutoEventWireup="true"
    CodeFile="MyExchanges.aspx.cs"
    Inherits="MyExchanges" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<div class="container py-5">

    <h2 class="fw-bold mb-4">
        <i class="bi bi-arrow-left-right"></i> My Exchange Listings
    </h2>

    <asp:Repeater ID="rptMyListings" runat="server">
        <ItemTemplate>

            <div class="card shadow-sm mb-4 border-0" style="border-radius:18px;">
                <div class="row g-0">

                    <div class="col-md-3">
                        <img src='<%# Eval("ImageUrl") %>'
                             class="img-fluid rounded-start"
                             style="height:100%; object-fit:cover;" />
                    </div>

                    <div class="col-md-9">
                        <div class="card-body">

                            <h5 class="fw-bold">
                                <%# Eval("BookTitle") %>
                            </h5>

                            <p class="text-muted mb-1">
                                Author: <%# Eval("Author") %>
                            </p>

                            <p class="text-muted mb-1">
                                Condition: <%# Eval("Condition") %>
                            </p>

                            <p class="text-muted mb-1">
                                Category: <%# Eval("Category") ?? "N/A" %>
                            </p>

                            <span class='badge <%# GetBadgeClass(Eval("Status")) %>'>
                                <%# Eval("Status") %>
                            </span>

                            <div class="mt-3">
                                <a href='ExchangeDetails.aspx?id=<%# Eval("Id") %>'
                                   class="btn btn-outline-primary btn-sm">
                                    View Requests
                                </a>
                            </div>

                        </div>
                    </div>

                </div>
            </div>

        </ItemTemplate>
    </asp:Repeater>

</div>

</asp:Content>
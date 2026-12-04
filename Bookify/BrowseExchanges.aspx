<%@ Page Language="C#" AutoEventWireup="true"
    CodeFile="BrowseExchanges.aspx.cs"
    Inherits="BrowseExchanges"
    MasterPageFile="~/Bookify.master" %>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">

<style>
.exchange-card{
    background:white;
    border-radius:20px;
    padding:20px;
    box-shadow:0 20px 40px rgba(0,0,0,.08);
    transition:.3s;
    animation:fadeUp .5s ease;
}
.exchange-card:hover{
    transform:translateY(-8px);
}
@keyframes fadeUp{
    from{opacity:0; transform:translateY(30px);}
    to{opacity:1; transform:translateY(0);}
}
.book-img{
    height:200px;
    object-fit:cover;
    border-radius:15px;
}
.condition-badge{
    position:absolute;
    top:15px;
    left:15px;
}
.expiry-text{
    font-size:13px;
    color:#ef4444;
}
</style>

<div class="container mt-5">

    <h3 class="mb-4">Browse Exchange Listings</h3>

    <asp:Repeater ID="rptListings" runat="server">
        <ItemTemplate>

            <div class="col-md-4 mb-4 d-inline-block">

                <div class="exchange-card position-relative">

                    <!-- Condition Badge -->
                    <span class="badge bg-primary condition-badge">
                        <%# Eval("Condition") %>
                    </span>

                    <img src='<%# Eval("ImageUrl") %>'
                         class="img-fluid book-img w-100 mb-3" />

                    <h5><%# Eval("BookTitle") %></h5>
                    <p class="text-muted mb-1">
                        By <%# Eval("Author") %>
                    </p>

                    <p class="small text-muted">
                        Owner: <%# Eval("OwnerName") %>
                    </p>

                    <p class="expiry-text">
                        Expires: <%# Eval("ExpiryDate","{0:dd MMM yyyy HH:mm}") %>
                    </p>

                    <a href='RequestExchange.aspx?Id=<%# Eval("Id") %>'
                       class="btn btn-outline-primary w-100 mt-2">
                        Send Request
                    </a>

                </div>

            </div>

        </ItemTemplate>
    </asp:Repeater>

</div>

</asp:Content>
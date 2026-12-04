<%@ Page Language="C#" AutoEventWireup="true"
    CodeFile="ExchangeDetails.aspx.cs"
    Inherits="ExchangeDetails"
    MasterPageFile="~/Bookify.master" %>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">

<style>
.compare-card{
    background:white;
    border-radius:20px;
    padding:20px;
    box-shadow:0 20px 40px rgba(0,0,0,.08);
    transition:.3s;
    animation:fadeUp .5s ease;
}
.compare-card:hover{
    transform:translateY(-6px);
}
@keyframes fadeUp{
    from{opacity:0; transform:translateY(30px);}
    to{opacity:1; transform:translateY(0);}
}
.offer-img{
    height:180px;
    object-fit:cover;
    border-radius:12px;
}
.accept-btn{
    background:#10b981;
    border:none;
    border-radius:8px;
}
.reject-btn{
    background:#ef4444;
    border:none;
    border-radius:8px;
}
</style>

<div class="container mt-5">

    <h3 class="mb-4">Exchange Requests</h3>

    <asp:Label ID="lblMsg" runat="server"></asp:Label>

    <asp:Repeater ID="rptRequests" runat="server"
        OnItemCommand="rptRequests_ItemCommand">

        <ItemTemplate>
            <div class="compare-card mb-4">
                <div class="row">

                    <div class="col-md-4">
                        <img src='<%# Eval("OfferedImageUrl") %>'
                             class="img-fluid offer-img" />
                    </div>

                    <div class="col-md-5">
                        <h5><%# Eval("OfferedBookTitle") %></h5>
                        <p>Author: <%# Eval("OfferedAuthor") %></p>
                        <p>Condition: <%# Eval("OfferedCondition") %></p>
                        <p>Status:
                            <span class="badge bg-secondary">
                                <%# Eval("RequestStatus") %>
                            </span>
                        </p>
                    </div>

                    <div class="col-md-3 d-flex align-items-center">

                        <asp:Button runat="server"
                            Text="Accept"
                            CssClass="btn accept-btn me-2"
                            CommandName="Accept"
                            CommandArgument='<%# Eval("Id") %>' />

                        <asp:Button runat="server"
                            Text="Reject"
                            CssClass="btn reject-btn"
                            CommandName="Reject"
                            CommandArgument='<%# Eval("Id") %>' />

                    </div>

                </div>
            </div>
        </ItemTemplate>

    </asp:Repeater>

</div>

</asp:Content>
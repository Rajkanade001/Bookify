<%@ Page Language="C#" AutoEventWireup="true"
    CodeFile="MyExchangeRequests.aspx.cs"
    Inherits="MyExchangeRequests"
    MasterPageFile="~/Bookify.master" %>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">

<style>
.request-card{
    background:white;
    border-radius:18px;
    padding:20px;
    box-shadow:0 15px 35px rgba(0,0,0,.08);
    transition:.3s;
    animation:fadeUp .6s ease;
}
.request-card:hover{
    transform:translateY(-5px);
}
@keyframes fadeUp{
    from{opacity:0; transform:translateY(30px);}
    to{opacity:1; transform:translateY(0);}
}
.status-pending{background:#fbbf24;}
.status-accepted{background:#10b981;}
.status-rejected{background:#ef4444;}
.status-auto{background:#6b7280;}
.book-img{
    height:140px;
    object-fit:cover;
    border-radius:12px;
}
</style>

<div class="container mt-5">
    <h3 class="mb-4">My Exchange Requests</h3>

    <asp:Repeater ID="rptMyRequests" runat="server">
        <ItemTemplate>
            <div class="request-card mb-4">
                <div class="row">

                    <!-- Owner's Book -->
                    <div class="col-md-3">
                        <img src='<%# Eval("ImageUrl") %>'
                             class="img-fluid book-img"/>
                    </div>

                    <div class="col-md-6">
                        <h5>Requested For: <%# Eval("BookTitle") %></h5>
                        <p>Owner: <%# Eval("OwnerName") %></p>
                        <p>Your Offered Book:
                           <strong><%# Eval("OfferedBookTitle") %></strong>
                        </p>
                        <p>Condition: <%# Eval("OfferedCondition") %></p>
                    </div>

                    <!-- Status -->
                    <div class="col-md-3 d-flex align-items-center">
                        <span class='badge p-2 <%# GetStatusClass(Eval("RequestStatus").ToString()) %>'>
                            <%# Eval("RequestStatus") %>
                        </span>
                    </div>

                </div>
            </div>
        </ItemTemplate>
    </asp:Repeater>

</div>

</asp:Content>
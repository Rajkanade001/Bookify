<%@ Page Title="My Cart" Language="C#" MasterPageFile="~/Bookify.master"
    AutoEventWireup="true" CodeFile="Cart.aspx.cs" Inherits="Cart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    body { background:#fbfbff; }

    .cart-box{
        background: rgba(255,255,255,0.92);
        border:1px solid rgba(20,20,43,0.08);
        border-radius:24px;
        box-shadow:0 18px 55px rgba(20,20,43,0.08);
    }

    .cart-img{
        height:90px;
        border-radius:14px;
        box-shadow:0 8px 20px rgba(0,0,0,0.12);
        background:#fff;
    }

    .qty-dd{
        width:80px;
        border-radius:12px;
    }

    .btn-soft{
        border-radius:14px;
        font-weight:600;
        padding:10px 14px;
        border:0;
    }

    .btn-soft-danger{
        background: rgba(255,0,0,0.12);
        color:#a40000;
    }

    .btn-soft-primary{
        background: rgba(186,85,211,0.18);
        color:#4b1966;
    }

    .total-box{
        background: rgba(255,255,255,0.85);
        border-radius:20px;
        padding:20px;
        border:1px solid rgba(20,20,43,0.08);
    }
</style>

<div class="container py-4">

    <div class="d-flex justify-content-between mb-3">
        <a href="Books.aspx" class="btn btn-soft btn-soft-primary">← Continue Shopping</a>
    </div>

    <asp:Panel ID="pnlEmpty" runat="server" Visible="false"
        CssClass="cart-box p-4 text-center">
        <h4 class="fw-bold mb-2">Your cart is empty 😕</h4>
        <p class="mb-0">Add some books to continue.</p>
    </asp:Panel>

    <asp:Panel ID="pnlCart" runat="server">

        <div class="cart-box p-3 mb-3">
            <asp:Repeater ID="rptCart" runat="server" OnItemCommand="rptCart_ItemCommand">
                <HeaderTemplate>
                    <table class="table align-middle mb-0">
                        <thead>
                            <tr>
                                <th>Book</th>
                                <th>Price</th>
                                <th>Qty</th>
                                <th>Total</th>
                                <th></th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>

                <ItemTemplate>
                    <tr>
                        <td>
                            <div class="d-flex gap-3 align-items-center">
                                <img src='<%# Eval("ImageUrl") %>' class="cart-img" />
                                <div>
                                    <div class="fw-bold"><%# Eval("Title") %></div>
                                    <small class="text-muted">by <%# Eval("Author") %></small>
                                </div>
                            </div>
                        </td>

                        <td>₹ <%# Eval("Price","{0:0.00}") %></td>

                        <td>
                            <asp:DropDownList ID="ddlQty" runat="server"
                                CssClass="form-select qty-dd"
                                SelectedValue='<%# Eval("Quantity") %>'>
                                <asp:ListItem>1</asp:ListItem>
                                <asp:ListItem>2</asp:ListItem>
                                <asp:ListItem>3</asp:ListItem>
                                <asp:ListItem>4</asp:ListItem>
                                <asp:ListItem>5</asp:ListItem>
                            </asp:DropDownList>
                        </td>

                        <td>₹ <%# Eval("ItemTotal","{0:0.00}") %></td>

                        <td>
                            <asp:LinkButton ID="btnUpdate" runat="server"
                                CommandName="update"
                                CommandArgument='<%# Eval("CartId") %>'
                                CssClass="btn btn-soft btn-soft-primary btn-sm">
                                Update
                            </asp:LinkButton>

                            <asp:LinkButton ID="btnRemove" runat="server"
                                CommandName="remove"
                                CommandArgument='<%# Eval("CartId") %>'
                                CssClass="btn btn-soft btn-soft-danger btn-sm ms-1">
                                Remove
                            </asp:LinkButton>
                        </td>
                    </tr>
                </ItemTemplate>

                <FooterTemplate>
                        </tbody>
                    </table>
                </FooterTemplate>
            </asp:Repeater>
        </div>

        <div class="total-box text-end">
            <h5 class="fw-bold">Grand Total:
                ₹ <asp:Label ID="lblTotal" runat="server"></asp:Label>
            </h5>

            <a href="Checkout.aspx" class="btn btn-soft btn-soft-primary mt-2">
                Proceed to Checkout →
            </a>
        </div>

    </asp:Panel>

</div>

</asp:Content>

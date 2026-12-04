<%@ Page Language="C#" AutoEventWireup="true"
    CodeFile="Exchange.aspx.cs"
    Inherits="Exchange"
    MasterPageFile="~/Bookify.master" %>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">

<style>
.exchange-hero{
    background:linear-gradient(120deg,#6366f1,#ec4899);
    padding:70px 0;
    color:white;
    text-align:center;
}

.exchange-card{
    background:white;
    border-radius:20px;
    padding:40px;
    margin-top:-50px;
    box-shadow:0 25px 50px rgba(0,0,0,.12);
    animation:fadeUp .6s ease;
}

@keyframes fadeUp{
    from{opacity:0; transform:translateY(40px);}
    to{opacity:1; transform:translateY(0);}
}

.btn-primary-premium{
    background:#6366f1;
    border:none;
    padding:10px 25px;
    border-radius:10px;
}

.btn-primary-premium:hover{
    background:#4f46e5;
}
</style>

<!-- HERO -->
<div class="exchange-hero">
    <h2>List Your Book For Exchange</h2>
    <p>Allow multiple users to request your book</p>
</div>

<div class="container">
    <div class="exchange-card">

        <asp:Label ID="lblMsg" runat="server"></asp:Label>

        <div class="mb-3">
            <label>Book Title</label>
            <asp:TextBox ID="txtTitle" runat="server"
                CssClass="form-control"/>
        </div>

        <div class="mb-3">
            <label>Author</label>
            <asp:TextBox ID="txtAuthor" runat="server"
                CssClass="form-control"/>
        </div>

        <div class="mb-3">
            <label>Condition</label>
            <asp:DropDownList ID="ddlCondition"
                runat="server"
                CssClass="form-select">
                <asp:ListItem>New</asp:ListItem>
                <asp:ListItem>Like New</asp:ListItem>
                <asp:ListItem>Used</asp:ListItem>
            </asp:DropDownList>
        </div>

        <div class="mb-3">
            <label>Image URL (Google)</label>
            <asp:TextBox ID="txtImage" runat="server"
                CssClass="form-control"/>
        </div>

        <div class="mb-3">
            <label>Description</label>
            <asp:TextBox ID="txtDesc"
                runat="server"
                TextMode="MultiLine"
                CssClass="form-control"/>
        </div>

        <asp:Button ID="btnSubmit"
            runat="server"
            Text="Create Exchange Listing"
            CssClass="btn btn-primary-premium"
            OnClick="btnSubmit_Click"/>

    </div>
</div>

</asp:Content>
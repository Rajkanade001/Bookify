<%@ Page Language="C#" AutoEventWireup="true"
    CodeFile="RequestExchange.aspx.cs"
    Inherits="RequestExchange"
    MasterPageFile="~/Bookify.master" %>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">

<style>
.request-card{
    background:white;
    border-radius:20px;
    padding:35px;
    box-shadow:0 20px 40px rgba(0,0,0,.08);
    animation:fadeUp .6s ease;
}
@keyframes fadeUp{
    from{opacity:0; transform:translateY(40px);}
    to{opacity:1; transform:translateY(0);}
}
.request-hero{
    background:linear-gradient(120deg,#7c3aed,#ec4899);
    padding:60px 0;
    text-align:center;
    color:white;
}
.btn-premium{
    background:#7c3aed;
    border:none;
    border-radius:10px;
}
.btn-premium:hover{
    background:#6d28d9;
}
.preview-img{
    height:150px;
    object-fit:cover;
    border-radius:10px;
}
</style>

<div class="request-hero">
    <h2>Send Exchange Request</h2>
    <p>Offer your book in exchange</p>
</div>

<div class="container mt-5">
    <div class="request-card">

        <asp:Label ID="lblMsg" runat="server"></asp:Label>

        <div class="mb-3">
            <label>Your Book Title</label>
            <asp:TextBox ID="txtTitle" runat="server"
                CssClass="form-control" />
        </div>

        <div class="mb-3">
            <label>Author</label>
            <asp:TextBox ID="txtAuthor" runat="server"
                CssClass="form-control" />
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
            <asp:TextBox ID="txtImage"
                runat="server"
                CssClass="form-control"
                AutoPostBack="true"
                OnTextChanged="txtImage_TextChanged"/>
        </div>

        <asp:Image ID="imgPreview"
            runat="server"
            CssClass="preview-img mb-3"
            Visible="false" />

        <div class="mb-3">
            <label>Description</label>
            <asp:TextBox ID="txtDesc"
                runat="server"
                TextMode="MultiLine"
                CssClass="form-control" />
        </div>

        <asp:Button ID="btnSubmit"
            runat="server"
            Text="Send Exchange Request"
            CssClass="btn btn-premium"
            OnClick="btnSubmit_Click"/>

    </div>
</div>

</asp:Content>
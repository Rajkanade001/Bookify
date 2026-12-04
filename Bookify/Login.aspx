<%@ Page Language="C#"
    AutoEventWireup="true"
    CodeFile="Login.aspx.cs"
    Inherits="Login"
    MasterPageFile="~/Bookify.master" %>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">

<style>
    .auth-bg{
        min-height:100vh;
        background:#eef2f5;
        display:flex;
        align-items:center;
        justify-content:center;
        padding:30px;
    }

    .auth-card{
        width:1100px;
        background:#fff;
        border-radius:14px;
        overflow:hidden;
        display:flex;
        box-shadow:0 30px 70px rgba(0,0,0,.15);
        animation:cardIn .8s ease;
    }

    @keyframes cardIn{
        from{opacity:0; transform:translateY(30px)}
        to{opacity:1; transform:translateY(0)}
    }

    /* LEFT FORM */
    .auth-left{
        flex:1;
        padding:55px;
    }

    .logo{
        display:flex;
        align-items:center;
        gap:10px;
        margin-bottom:35px;
        font-weight:600;
    }

    .logo img{height:34px}

    .auth-left h2{
        font-weight:700;
        margin-bottom:6px;
    }

    .auth-left p{
        color:#6b7280;
        margin-bottom:30px;
    }

    .form-label{
        font-size:14px;
        font-weight:500;
        margin-bottom:6px;
    }

    .form-control{
        border-radius:8px;
        padding:10px 12px;
    }

    .form-control:focus{
        border-color:#ec4899;
        box-shadow:0 0 0 .15rem rgba(236,72,153,.25);
    }

    .btn-pink{
        background:linear-gradient(90deg,#ec4899,#f472b6);
        border:none;
        color:#fff;
        padding:11px;
        border-radius:8px;
        margin-top:8px;
    }

    .btn-pink:hover{
        box-shadow:0 12px 28px rgba(236,72,153,.45);
    }

    .auth-note{
        font-size:13px;
        color:#6b7280;
        margin-top:18px;
        text-align:center;
    }

    /* RIGHT IMAGE */
    .auth-right{
        flex:1;
        background:url('https://images.unsplash.com/photo-1524995997946-a1c2e315a42f')
                   center/cover no-repeat;
        animation:imgIn 1s ease;
    }

    @keyframes imgIn{
        from{opacity:0; transform:translateX(40px)}
        to{opacity:1; transform:translateX(0)}
    }

    @media(max-width:991px){
        .auth-card{flex-direction:column}
        .auth-right{height:260px}
    }
</style>

<div class="auth-bg">
    <div class="auth-card">

        <!-- LEFT -->
        <div class="auth-left">

            <div class="logo">
                <img src="https://cdn-icons-png.flaticon.com/512/29/29302.png" />
                Bookify
            </div>

            <h2>Welcome back</h2>
            <p>Login to continue exploring books.</p>

            <asp:Label ID="lblMsg" runat="server"></asp:Label>

            <div class="mb-3">
                <label class="form-label">Email address</label>
                <asp:TextBox ID="txtEmail" runat="server"
                    CssClass="form-control"
                    placeholder="you@example.com" />
            </div>

            <div class="mb-3">
                <label class="form-label">Password</label>
                <asp:TextBox ID="txtPassword" runat="server"
                    CssClass="form-control"
                    TextMode="Password" />
            </div>

            <asp:Button ID="btnLogin" runat="server"
                Text="Login"
                CssClass="btn btn-pink w-100"
                OnClick="Login_Click" />

            <div class="auth-note">
                Don’t have an account?
                <a href="Register.aspx" style="color:#ec4899;text-decoration:none;">Register</a>
            </div>

        </div>

        <!-- RIGHT -->
        <div class="auth-right"></div>

    </div>
</div>

</asp:Content>

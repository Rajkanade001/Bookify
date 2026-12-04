using System;

public partial class Bookify : System.Web.UI.MasterPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        bool isLoggedIn = Session["UserId"] != null;
        bool isAdmin = Session["UserRole"] != null &&
                       Session["UserRole"].ToString() == "Admin";

        liLogin.Visible = !isLoggedIn;
        liRegister.Visible = !isLoggedIn;

        liUserMenu.Visible = isLoggedIn;
        liCart.Visible = isLoggedIn;

        liAdmin.Visible = isAdmin;

        if (isLoggedIn)
            lblNavUser.Text = Session["UserName"].ToString();
    }

    protected void Logout_Click(object sender, EventArgs e)
    {
        Session.Clear();
        Response.Redirect("Default.aspx");
    }
}
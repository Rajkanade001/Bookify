using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class Login : Page
{
    protected void Login_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrWhiteSpace(txtEmail.Text) || string.IsNullOrWhiteSpace(txtPassword.Text))
        {
            lblMsg.Text = "<div class='alert alert-warning'>Enter email & password</div>";
            return;
        }

        string email = txtEmail.Text.Trim().ToLower();
        string hash = Security.Hash(txtPassword.Text.Trim());

        string query = @"
            SELECT Id, FullName, Email, Role
            FROM Users
            WHERE Email=@e AND PasswordHash=@p
              AND ISNULL(IsActive, 1) = 1
        ";

        SqlParameter[] prm =
        {
            new SqlParameter("@e", email),
            new SqlParameter("@p", hash)
        };

        DataTable dt = DBHelper.GetTable(query, prm);

        if (dt.Rows.Count == 0)
        {
            lblMsg.Text = "<div class='alert alert-danger'>Invalid credentials OR your account is blocked.</div>";
            return;
        }

        Session["UserId"] = dt.Rows[0]["Id"];
        Session["UserName"] = dt.Rows[0]["FullName"];
        Session["UserEmail"] = dt.Rows[0]["Email"];
        Session["UserRole"] = dt.Rows[0]["Role"];

        // ✅ Admin direct redirect
        string role = dt.Rows[0]["Role"].ToString();

        if (role.Equals("Admin", StringComparison.OrdinalIgnoreCase))
            Response.Redirect("AdminDashboard.aspx");
        else
            Response.Redirect("Default.aspx");
    }
}

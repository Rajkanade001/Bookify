using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class Register : Page
{
    protected void Register_Click(object sender, EventArgs e)
    {
        if (txtName.Text == "" || txtEmail.Text == "" ||
            txtPassword.Text == "" || txtConfirm.Text == "")
        {
            lblMsg.Text = "<div class='alert alert-warning'>All fields are required</div>";
            return;
        }

        if (txtPassword.Text != txtConfirm.Text)
        {
            lblMsg.Text = "<div class='alert alert-danger'>Passwords do not match</div>";
            return;
        }

        string check = "SELECT COUNT(*) FROM Users WHERE Email=@e";
        SqlParameter[] cprm = { new SqlParameter("@e", txtEmail.Text) };
        DataTable dt = DBHelper.GetTable(check, cprm);

        if (Convert.ToInt32(dt.Rows[0][0]) > 0)
        {
            lblMsg.Text = "<div class='alert alert-danger'>Email already exists</div>";
            return;
        }

        string hash = Security.Hash(txtPassword.Text);

        string insert = @"INSERT INTO Users
            (FullName, Email, PasswordHash, Role)
            VALUES (@n,@e,@p,'User')";

        SqlParameter[] prm =
        {
            new SqlParameter("@n", txtName.Text),
            new SqlParameter("@e", txtEmail.Text),
            new SqlParameter("@p", hash)
        };

        DBHelper.Execute(insert, prm);
        Response.Redirect("Login.aspx");
    }
}

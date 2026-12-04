using System;
using System.Configuration;
using System.Data.SqlClient;

public partial class ChangePassword : System.Web.UI.Page
{
    private readonly string cs =
        ConfigurationManager.ConnectionStrings["BookifyDB"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserId"] == null)
        {
            Response.Redirect("Login.aspx");
            return;
        }
    }

    protected void btnChange_Click(object sender, EventArgs e)
    {
        int userId = Convert.ToInt32(Session["UserId"]);

        if (txtCurrent.Text.Trim() == "" || txtNew.Text.Trim() == "" || txtConfirm.Text.Trim() == "")
        {
            lblMsg.Text = "<div class='alert alert-warning'>Please fill all fields.</div>";
            return;
        }

        if (txtNew.Text.Trim().Length < 6)
        {
            lblMsg.Text = "<div class='alert alert-warning'>New password must be at least 6 characters.</div>";
            return;
        }

        if (txtNew.Text.Trim() != txtConfirm.Text.Trim())
        {
            lblMsg.Text = "<div class='alert alert-danger'>New password and confirm password do not match.</div>";
            return;
        }

        string currentHash = Security.Hash(txtCurrent.Text.Trim());
        string newHash = Security.Hash(txtNew.Text.Trim());

        using (SqlConnection con = new SqlConnection(cs))
        {
            con.Open();

            // verify old password
            using (SqlCommand check = new SqlCommand(@"
                SELECT COUNT(*) FROM Users WHERE Id=@Id AND PasswordHash=@Old
            ", con))
            {
                check.Parameters.AddWithValue("@Id", userId);
                check.Parameters.AddWithValue("@Old", currentHash);

                int ok = Convert.ToInt32(check.ExecuteScalar());
                if (ok == 0)
                {
                    lblMsg.Text = "<div class='alert alert-danger'>Current password is incorrect.</div>";
                    return;
                }
            }

            // update
            using (SqlCommand upd = new SqlCommand(@"
                UPDATE Users SET PasswordHash=@New WHERE Id=@Id
            ", con))
            {
                upd.Parameters.AddWithValue("@New", newHash);
                upd.Parameters.AddWithValue("@Id", userId);
                upd.ExecuteNonQuery();
            }
        }

        lblMsg.Text = "<div class='alert alert-success'>✅ Password changed successfully!</div>";

        txtCurrent.Text = "";
        txtNew.Text = "";
        txtConfirm.Text = "";
    }
}

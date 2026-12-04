using System;
using System.Configuration;
using System.Data.SqlClient;

public partial class UserProfile : System.Web.UI.Page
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

        if (!IsPostBack)
            LoadProfile();
    }

    private void LoadProfile()
    {
        int userId = Convert.ToInt32(Session["UserId"]);

        using (SqlConnection con = new SqlConnection(cs))
        using (SqlCommand cmd = new SqlCommand(@"
            SELECT Id, FullName, Email, Role,
                   CASE WHEN COL_LENGTH('Users','Phone') IS NULL THEN NULL ELSE Phone END AS Phone
            FROM Users
            WHERE Id=@Id
        ", con))
        {
            cmd.Parameters.AddWithValue("@Id", userId);
            con.Open();

            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                string name = dr["FullName"].ToString();
                string email = dr["Email"].ToString();
                string role = dr["Role"].ToString();

                lblName.Text = name;
                lblEmail.Text = email;
                lblRole.Text = role;

                txtFullName.Text = name;
                txtEmail.Text = email;

                // Avatar first letter
                lblAvatar.Text = !string.IsNullOrWhiteSpace(name) ? name.Substring(0, 1).ToUpper() : "U";

                // Phone optional
                if (dr["Phone"] != DBNull.Value)
                    txtPhone.Text = dr["Phone"].ToString();
            }
        }
    }

    protected void btnUpdate_Click(object sender, EventArgs e)
    {
        int userId = Convert.ToInt32(Session["UserId"]);

        if (txtFullName.Text.Trim() == "")
        {
            lblMsg.Text = "<div class='alert alert-warning'>Full name is required.</div>";
            return;
        }

        using (SqlConnection con = new SqlConnection(cs))
        {
            con.Open();

            // If Phone column exists, update phone too, else only name
            bool phoneExists = false;
            using (SqlCommand chk = new SqlCommand("SELECT COL_LENGTH('Users','Phone')", con))
            {
                object val = chk.ExecuteScalar();
                phoneExists = (val != DBNull.Value && val != null);
            }

            SqlCommand cmd;

            if (phoneExists)
            {
                cmd = new SqlCommand("UPDATE Users SET FullName=@N, Phone=@P WHERE Id=@Id", con);
                cmd.Parameters.AddWithValue("@P", txtPhone.Text.Trim());
            }
            else
            {
                cmd = new SqlCommand("UPDATE Users SET FullName=@N WHERE Id=@Id", con);
            }

            cmd.Parameters.AddWithValue("@N", txtFullName.Text.Trim());
            cmd.Parameters.AddWithValue("@Id", userId);

            cmd.ExecuteNonQuery();
        }

        // update session name (navbar)
        Session["UserName"] = txtFullName.Text.Trim();

        lblMsg.Text = "<div class='alert alert-success'>✅ Profile updated successfully!</div>";
        LoadProfile();
    }
}

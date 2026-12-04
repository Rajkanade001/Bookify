using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class ManageUsers : System.Web.UI.Page
{
    private readonly string cs =
        ConfigurationManager.ConnectionStrings["BookifyDB"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        // ✅ Admin Security
        if (Session["UserId"] == null || Session["UserRole"] == null ||
            Session["UserRole"].ToString().ToLower() != "admin")
        {
            Response.Redirect("Default.aspx");
            return;
        }

        if (!IsPostBack)
            LoadUsers();
    }

    protected void txtSearch_TextChanged(object sender, EventArgs e)
    {
        LoadUsers();
    }

    private void LoadUsers()
    {
        string search = txtSearch.Text.Trim();

        using (SqlConnection con = new SqlConnection(cs))
        {
            string sql = @"
                SELECT Id, FullName, Email, Role,
                       ISNULL(IsActive, 1) AS IsActive,
                       ISNULL(CreatedAt, GETDATE()) AS CreatedAt
                FROM Users
                WHERE 1=1
            ";

            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;

            if (!string.IsNullOrEmpty(search))
            {
                sql += " AND (FullName LIKE @S OR Email LIKE @S) ";
                cmd.Parameters.AddWithValue("@S", "%" + search + "%");
            }

            sql += " ORDER BY Id DESC ";
            cmd.CommandText = sql;

            con.Open();
            DataTable dt = new DataTable();
            dt.Load(cmd.ExecuteReader());

            gv.DataSource = dt;
            gv.DataBind();
        }
    }

    protected void gv_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        int id = Convert.ToInt32(e.CommandArgument);

        // ✅ Prevent admin from blocking himself
        int currentAdminId = Convert.ToInt32(Session["UserId"]);
        if (id == currentAdminId && e.CommandName == "toggle")
        {
            lblMsg.Text = "<div class='alert alert-danger'>You cannot block your own admin account.</div>";
            return;
        }

        if (e.CommandName == "saverole")
        {
            GridViewRow row = ((LinkButton)e.CommandSource).NamingContainer as GridViewRow;
            DropDownList ddlRole = row.FindControl("ddlRole") as DropDownList;
            string role = ddlRole.SelectedValue;

            using (SqlConnection con = new SqlConnection(cs))
            using (SqlCommand cmd = new SqlCommand("UPDATE Users SET Role=@R WHERE Id=@Id", con))
            {
                cmd.Parameters.AddWithValue("@R", role);
                cmd.Parameters.AddWithValue("@Id", id);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            lblMsg.Text = "<div class='alert alert-success'>✅ User role updated.</div>";
            LoadUsers();
        }

        if (e.CommandName == "toggle")
        {
            using (SqlConnection con = new SqlConnection(cs))
            using (SqlCommand cmd = new SqlCommand(@"
                UPDATE Users
                SET IsActive = CASE WHEN ISNULL(IsActive,1)=1 THEN 0 ELSE 1 END
                WHERE Id=@Id
            ", con))
            {
                cmd.Parameters.AddWithValue("@Id", id);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            lblMsg.Text = "<div class='alert alert-success'>✅ User status updated.</div>";
            LoadUsers();
        }
    }

    public string GetRoleBadge(string role)
    {
        role = (role ?? "").ToLower();
        if (role == "admin")
            return "<span class='badge-soft b-admin'>Admin</span>";
        return "<span class='badge-soft b-user'>User</span>";
    }

    public string GetActiveBadge(bool active)
    {
        if (active)
            return "<span class='badge-soft b-active'>Active</span>";
        return "<span class='badge-soft b-inactive'>Blocked</span>";
    }
}

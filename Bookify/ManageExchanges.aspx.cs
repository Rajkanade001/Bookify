using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class ManageExchanges : System.Web.UI.Page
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
        {
            ddlStatus.SelectedValue = "Pending";
            LoadData();
        }
    }

    protected void ddlStatus_SelectedIndexChanged(object sender, EventArgs e)
    {
        LoadData();
    }

    protected void txtSearch_TextChanged(object sender, EventArgs e)
    {
        LoadData();
    }

    private void LoadData()
    {
        string status = ddlStatus.SelectedValue;
        string search = txtSearch.Text.Trim();

        using (SqlConnection con = new SqlConnection(cs))
        {
            string sql = @"
                SELECT e.ExchangeId,
                       e.HaveBookTitle, e.HaveBookAuthor, e.HaveBookCondition,
                       ISNULL(e.HaveBookImageUrl,'https://placehold.co/120x180?text=Bookify') AS HaveBookImageUrl,
                       e.WantBookTitle, e.WantBookAuthor,
                       e.Status, e.AdminNote, e.CreatedAt,
                       u.Email
                FROM Exchanges e
                INNER JOIN Users u ON u.Id = e.UserId
                WHERE 1=1
            ";

            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;

            if (status != "All")
            {
                sql += " AND e.Status=@Status ";
                cmd.Parameters.AddWithValue("@Status", status);
            }

            if (!string.IsNullOrEmpty(search))
            {
                sql += " AND (e.HaveBookTitle LIKE @Search OR e.WantBookTitle LIKE @Search OR u.Email LIKE @Search) ";
                cmd.Parameters.AddWithValue("@Search", "%" + search + "%");
            }

            sql += " ORDER BY e.ExchangeId DESC ";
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
        int exchangeId = Convert.ToInt32(e.CommandArgument);

        GridViewRow row = ((LinkButton)e.CommandSource).NamingContainer as GridViewRow;
        TextBox txtNote = row.FindControl("txtNote") as TextBox;
        string note = txtNote != null ? txtNote.Text.Trim() : "";

        if (e.CommandName == "approve")
            UpdateStatus(exchangeId, "Approved", note);

        if (e.CommandName == "reject")
            UpdateStatus(exchangeId, "Rejected", note);

        if (e.CommandName == "complete")
            UpdateStatus(exchangeId, "Completed", note);

        LoadData();
    }

    private void UpdateStatus(int exchangeId, string status, string note)
    {
        using (SqlConnection con = new SqlConnection(cs))
        using (SqlCommand cmd = new SqlCommand(@"
            UPDATE Exchanges SET Status=@S, AdminNote=@N WHERE ExchangeId=@Id
        ", con))
        {
            cmd.Parameters.AddWithValue("@S", status);
            cmd.Parameters.AddWithValue("@N", string.IsNullOrEmpty(note) ? (object)DBNull.Value : note);
            cmd.Parameters.AddWithValue("@Id", exchangeId);

            con.Open();
            cmd.ExecuteNonQuery();
        }

        lblMsg.Text = "<div class='alert alert-success'>✅ Exchange request updated successfully.</div>";
    }

    public string GetBadge(string status)
    {
        status = (status ?? "").ToLower();

        if (status.Contains("completed"))
            return "<span class='badge-soft b-completed'>Completed</span>";

        if (status.Contains("approved"))
            return "<span class='badge-soft b-approved'>Approved</span>";

        if (status.Contains("rejected"))
            return "<span class='badge-soft b-rejected'>Rejected</span>";

        return "<span class='badge-soft b-pending'>Pending</span>";
    }
}

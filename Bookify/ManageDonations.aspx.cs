using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class ManageDonations : System.Web.UI.Page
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
            ddlStatus.SelectedValue = "Pending"; // default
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
        string status = ddlStatus.SelectedValue;     // All / Pending / Approved / Rejected
        string search = txtSearch.Text.Trim();

        using (SqlConnection con = new SqlConnection(cs))
        {
            string sql = @"
                SELECT d.DonationId,
                       d.BookTitle,
                       d.Author,
                       d.BookCondition,
                       d.Status,
                       d.AdminNote,
                       d.CreatedAt,
                       u.Email
                FROM Donations d
                INNER JOIN Users u ON u.Id = d.UserId
                WHERE 1=1
            ";

            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;

            if (status != "All")
            {
                sql += " AND d.Status=@Status ";
                cmd.Parameters.AddWithValue("@Status", status);
            }

            if (!string.IsNullOrWhiteSpace(search))
            {
                sql += " AND (d.BookTitle LIKE @Search OR u.Email LIKE @Search) ";
                cmd.Parameters.AddWithValue("@Search", "%" + search + "%");
            }

            sql += " ORDER BY d.DonationId DESC ";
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
        int donationId = Convert.ToInt32(e.CommandArgument);

        // Get row and admin note textbox
        GridViewRow row = ((LinkButton)e.CommandSource).NamingContainer as GridViewRow;
        TextBox txtNote = row.FindControl("txtNote") as TextBox;
        string note = txtNote != null ? txtNote.Text.Trim() : "";

        if (e.CommandName == "approve")
        {
            UpdateStatus(donationId, "Approved", note);
        }
        else if (e.CommandName == "reject")
        {
            UpdateStatus(donationId, "Rejected", note);
        }

        LoadData();
    }

    // ✅ FINAL METHOD: Donation approve -> auto insert into Books
    private void UpdateStatus(int donationId, string status, string note)
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            con.Open();

            // 1) Update donation status + admin note
            using (SqlCommand cmd = new SqlCommand(@"
                UPDATE Donations 
                SET Status=@S, AdminNote=@N 
                WHERE DonationId=@Id
            ", con))
            {
                cmd.Parameters.AddWithValue("@S", status);
                cmd.Parameters.AddWithValue("@N", string.IsNullOrEmpty(note) ? (object)DBNull.Value : note);
                cmd.Parameters.AddWithValue("@Id", donationId);
                cmd.ExecuteNonQuery();
            }

            // ✅ 2) If Approved -> Insert into Books (only once)
            if (status.Equals("Approved", StringComparison.OrdinalIgnoreCase))
            {
                using (SqlCommand ins = new SqlCommand(@"
                    INSERT INTO Books
                    (Title, Author, Description, Price, CategoryId, ImageUrl, Stock, IsActive, IsDonated, DonationId)
                    SELECT 
                        d.BookTitle,
                        ISNULL(NULLIF(d.Author,''),'Unknown'),
                        d.Description,
                        0,
                        ISNULL(d.CategoryId, 1),
                        d.ImageUrl,
                        1,
                        1,
                        1,
                        d.DonationId
                    FROM Donations d
                    WHERE d.DonationId=@Did
                      AND NOT EXISTS (SELECT 1 FROM Books WHERE DonationId=@Did)
                ", con))
                {
                    ins.Parameters.AddWithValue("@Did", donationId);
                    ins.ExecuteNonQuery();
                }
            }
        }

        lblMsg.Text = "<div class='alert alert-success'>✅ Donation updated successfully.</div>";
    }

    // ✅ Status Badge HTML
    public string GetBadge(string status)
    {
        status = (status ?? "").ToLower();

        if (status.Contains("approved"))
            return "<span class='badge-soft b-approved'>Approved</span>";

        if (status.Contains("rejected"))
            return "<span class='badge-soft b-rejected'>Rejected</span>";

        return "<span class='badge-soft b-pending'>Pending</span>";
    }
}

using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

public partial class MyDonations : System.Web.UI.Page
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
            LoadDonations();
    }

    private void LoadDonations()
    {
        int userId = Convert.ToInt32(Session["UserId"]);

        using (SqlConnection con = new SqlConnection(cs))
        using (SqlCommand cmd = new SqlCommand(@"
            SELECT DonationId, BookTitle, BookCondition, Status, AdminNote, CreatedAt
            FROM Donations
            WHERE UserId=@UserId
            ORDER BY DonationId DESC
        ", con))
        {
            cmd.Parameters.AddWithValue("@UserId", userId);
            con.Open();

            DataTable dt = new DataTable();
            dt.Load(cmd.ExecuteReader());

            rptDonations.DataSource = dt;
            rptDonations.DataBind();
        }
    }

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

using System;
using System.Configuration;
using System.Data.SqlClient;

public partial class AdminDashboard : System.Web.UI.Page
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
            LoadStats();
    }

    private void LoadStats()
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            con.Open();

            lblUsers.Text = GetCount(con, "SELECT COUNT(*) FROM Users");
            lblBooks.Text = GetCount(con, "SELECT COUNT(*) FROM Books");
            lblOrders.Text = GetCount(con, "SELECT COUNT(*) FROM Orders");

            // Revenue
            using (SqlCommand cmd = new SqlCommand("SELECT ISNULL(SUM(TotalAmount),0) FROM Orders", con))
            {
                decimal revenue = Convert.ToDecimal(cmd.ExecuteScalar());
                lblRevenue.Text = revenue.ToString("0.00");
            }

            // Pending donations
            using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM Donations WHERE Status='Pending'", con))
            {
                lblPendingDonations.Text = cmd.ExecuteScalar().ToString();
            }

            // Pending exchanges
            using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM Exchanges WHERE Status='Pending'", con))
            {
                lblPendingExchanges.Text = cmd.ExecuteScalar().ToString();
            }
        }
    }

    private string GetCount(SqlConnection con, string sql)
    {
        using (SqlCommand cmd = new SqlCommand(sql, con))
        {
            return cmd.ExecuteScalar().ToString();
        }
    }
}

using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

public partial class MyOrders : System.Web.UI.Page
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
            LoadOrders();
    }

    private void LoadOrders()
    {
        int userId = Convert.ToInt32(Session["UserId"]);

        using (SqlConnection con = new SqlConnection(cs))
        using (SqlCommand cmd = new SqlCommand(@"
            SELECT OrderId, TotalAmount, OrderStatus, PaymentMode, CreatedAt
            FROM Orders
            WHERE UserId=@UserId
            ORDER BY OrderId DESC
        ", con))
        {
            cmd.Parameters.AddWithValue("@UserId", userId);
            con.Open();

            DataTable dt = new DataTable();
            dt.Load(cmd.ExecuteReader());

            if (dt.Rows.Count == 0)
            {
                pnlEmpty.Visible = true;
                pnlOrders.Visible = false;
                return;
            }

            pnlEmpty.Visible = false;
            pnlOrders.Visible = true;

            rptOrders.DataSource = dt;
            rptOrders.DataBind();
        }
    }

    // ✅ premium badge for order status
    public string GetStatusBadge(string status)
    {
        status = (status ?? "").ToLower();

        if (status.Contains("completed"))
            return "<span class='badge-soft badge-completed'>Completed</span>";

        if (status.Contains("cancel"))
            return "<span class='badge-soft badge-cancelled'>Cancelled</span>";

        return "<span class='badge-soft badge-placed'>Placed</span>";
    }
}

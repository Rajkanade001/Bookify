using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class ManageOrders : System.Web.UI.Page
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
            ddlStatus.SelectedValue = "All";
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
                SELECT OrderId, UserId, FullName, Phone, City, Pincode,
                       TotalAmount, OrderStatus, PaymentMode, CreatedAt
                FROM Orders
                WHERE 1=1
            ";

            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;

            if (status != "All")
            {
                sql += " AND OrderStatus=@Status ";
                cmd.Parameters.AddWithValue("@Status", status);
            }

            if (!string.IsNullOrWhiteSpace(search))
            {
                sql += @"
                    AND (
                        CAST(OrderId AS NVARCHAR) LIKE @S OR
                        FullName LIKE @S OR
                        Phone LIKE @S OR
                        City LIKE @S
                    )
                ";
                cmd.Parameters.AddWithValue("@S", "%" + search + "%");
            }

            sql += " ORDER BY OrderId DESC ";
            cmd.CommandText = sql;

            con.Open();

            DataTable dt = new DataTable();
            dt.Load(cmd.ExecuteReader());

            gv.DataSource = dt;
            gv.DataBind();
        }
    }

    // ✅ stops GridView default update error
    protected void gv_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        // do nothing
    }

    protected void gv_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName != "updateorder") return;

        int orderId = Convert.ToInt32(e.CommandArgument);

        GridViewRow row = ((LinkButton)e.CommandSource).NamingContainer as GridViewRow;
        DropDownList ddlRowStatus = row.FindControl("ddlRowStatus") as DropDownList;

        if (ddlRowStatus == null)
        {
            lblMsg.Text = "<div class='alert alert-danger'>Status dropdown not found.</div>";
            return;
        }

        string newStatus = ddlRowStatus.SelectedValue;

        using (SqlConnection con = new SqlConnection(cs))
        using (SqlCommand cmd = new SqlCommand("UPDATE Orders SET OrderStatus=@S WHERE OrderId=@Id", con))
        {
            cmd.Parameters.AddWithValue("@S", newStatus);
            cmd.Parameters.AddWithValue("@Id", orderId);

            con.Open();
            cmd.ExecuteNonQuery();
        }

        lblMsg.Text = "<div class='alert alert-success'>✅ Order #" + orderId + " updated to <b>" + newStatus + "</b>.</div>";

        LoadData();
    }

    public string GetStatusBadge(string status)
    {
        string s = (status ?? "").ToLower();

        if (s.Contains("delivered"))
            return "<span class='badge-soft b-delivered'>Delivered</span>";

        if (s.Contains("cancel"))
            return "<span class='badge-soft b-cancelled'>Cancelled</span>";

        if (s.Contains("process"))
            return "<span class='badge-soft b-processing'>Processing</span>";

        return "<span class='badge-soft b-placed'>Placed</span>";
    }
}

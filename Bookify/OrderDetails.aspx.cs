using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

public partial class OrderDetails : System.Web.UI.Page
{
    private readonly string cs =
        ConfigurationManager.ConnectionStrings["BookifyDB"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        // Must be logged in
        if (Session["UserId"] == null)
        {
            Response.Redirect("Login.aspx");
            return;
        }

        // Order id required
        if (Request.QueryString["id"] == null)
        {
            Response.Redirect("MyOrders.aspx");
            return;
        }

        if (!IsPostBack)
            LoadInvoice();
    }

    private void LoadInvoice()
    {
        int userId = Convert.ToInt32(Session["UserId"]);
        int orderId = Convert.ToInt32(Request.QueryString["id"]);

        // ✅ Admin check
        int isAdmin = 0;
        if (Session["UserRole"] != null &&
            Session["UserRole"].ToString().ToLower() == "admin")
        {
            isAdmin = 1;
        }

        using (SqlConnection con = new SqlConnection(cs))
        {
            con.Open();

            // ✅ 1) Load Order Header
            using (SqlCommand cmd = new SqlCommand(@"
                SELECT OrderId, FullName, Phone, AddressLine, City, Pincode,
                       TotalAmount, PaymentMode, OrderStatus, CreatedAt
                FROM Orders
                WHERE OrderId=@OrderId
                  AND (UserId=@UserId OR @IsAdmin=1)
            ", con))
            {
                cmd.Parameters.AddWithValue("@OrderId", orderId);
                cmd.Parameters.AddWithValue("@UserId", userId);
                cmd.Parameters.AddWithValue("@IsAdmin", isAdmin);

                SqlDataReader dr = cmd.ExecuteReader();

                if (!dr.Read())
                {
                    dr.Close();

                    // If admin -> go back to ManageOrders
                    if (isAdmin == 1)
                        Response.Redirect("ManageOrders.aspx");
                    else
                        Response.Redirect("MyOrders.aspx");

                    return;
                }

                // Bind Labels
                lblOrderId.Text = dr["OrderId"].ToString();
                lblDate.Text = Convert.ToDateTime(dr["CreatedAt"]).ToString("dd MMM yyyy, hh:mm tt");
                lblPay.Text = dr["PaymentMode"].ToString();
                lblStatus.Text = dr["OrderStatus"].ToString();

                // Shipping block (HTML)
                string name = Server.HtmlEncode(dr["FullName"].ToString());
                string phone = Server.HtmlEncode(dr["Phone"].ToString());
                string address = Server.HtmlEncode(dr["AddressLine"].ToString());
                string city = Server.HtmlEncode(dr["City"].ToString());
                string pin = Server.HtmlEncode(dr["Pincode"].ToString());

                lblShip.Text =
                    "<div class='fw-bold'>" + name + "</div>" +
                    "<div>" + phone + "</div>" +
                    "<div>" + address + "</div>" +
                    "<div>" + city + " - " + pin + "</div>";

                decimal total = Convert.ToDecimal(dr["TotalAmount"]);
                lblTotal.Text = total.ToString("0.00");
                lblSub.Text = total.ToString("0.00");

                dr.Close();
            }

            // ✅ 2) Load Order Items
            using (SqlCommand itemCmd = new SqlCommand(@"
                SELECT Title, Price, Quantity, (Price * Quantity) AS ItemTotal
                FROM OrderItems
                WHERE OrderId=@OrderId
            ", con))
            {
                itemCmd.Parameters.AddWithValue("@OrderId", orderId);

                DataTable dt = new DataTable();
                dt.Load(itemCmd.ExecuteReader());

                rptItems.DataSource = dt;
                rptItems.DataBind();
            }
        }
    }
}

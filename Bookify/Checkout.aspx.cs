using System;
using System.Configuration;
using System.Data.SqlClient;

public partial class Checkout : System.Web.UI.Page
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
        {
            BindTotals();
        }
    }

    private void BindTotals()
    {
        int userId = Convert.ToInt32(Session["UserId"]);
        decimal totalAmount = GetCartTotal(userId);

        lblSubTotal.Text = totalAmount.ToString("0.00");
        lblGrandTotal.Text = totalAmount.ToString("0.00");

        if (totalAmount == 0)
        {
            ddlPayment.Enabled = false;
        }
        else
        {
            ddlPayment.Enabled = true;
        }
    }

    protected void btnPlaceOrder_Click(object sender, EventArgs e)
    {
        int userId = Convert.ToInt32(Session["UserId"]);

        if (txtFullName.Text.Trim() == "" || txtPhone.Text.Trim() == "" ||
            txtAddress.Text.Trim() == "" || txtCity.Text.Trim() == "" || txtPincode.Text.Trim() == "")
        {
            lblMsg.Text = "<div class='alert alert-warning'>Please fill complete address.</div>";
            return;
        }

        decimal totalAmount = GetCartTotal(userId);

        string paymentMode = ddlPayment.SelectedValue;

        if (totalAmount == 0)
        {
            paymentMode = "Free";
        }
        else
        {
            if (paymentMode == "0" || paymentMode == "")
            {
                lblMsg.Text = "<div class='alert alert-warning'>Please select payment method.</div>";
                return;
            }
        }

        using (SqlConnection con = new SqlConnection(cs))
        {
            con.Open();
            SqlTransaction tr = con.BeginTransaction();

            try
            {
                int newOrderId = 0;

                using (SqlCommand cmd = new SqlCommand(@"
                    INSERT INTO Orders(UserId, FullName, Phone, AddressLine, City, Pincode, TotalAmount, PaymentMode, OrderStatus, CreatedAt)
                    OUTPUT INSERTED.OrderId
                    VALUES(@UserId, @FullName, @Phone, @Address, @City, @Pincode, @Total, @Pay, 'Placed', GETDATE())
                ", con, tr))
                {
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    cmd.Parameters.AddWithValue("@FullName", txtFullName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Phone", txtPhone.Text.Trim());
                    cmd.Parameters.AddWithValue("@Address", txtAddress.Text.Trim());
                    cmd.Parameters.AddWithValue("@City", txtCity.Text.Trim());
                    cmd.Parameters.AddWithValue("@Pincode", txtPincode.Text.Trim());
                    cmd.Parameters.AddWithValue("@Total", totalAmount);
                    cmd.Parameters.AddWithValue("@Pay", paymentMode);

                    newOrderId = Convert.ToInt32(cmd.ExecuteScalar());
                }

                using (SqlCommand cmd = new SqlCommand(@"
                    INSERT INTO OrderItems(OrderId, BookId, Title, Price, Quantity)
                    SELECT @OrderId, b.BookId, b.Title, b.Price, c.Quantity
                    FROM Cart c
                    INNER JOIN Books b ON b.BookId = c.BookId
                    WHERE c.UserId=@UserId
                ", con, tr))
                {
                    cmd.Parameters.AddWithValue("@OrderId", newOrderId);
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    cmd.ExecuteNonQuery();
                }

                using (SqlCommand cmd = new SqlCommand("DELETE FROM Cart WHERE UserId=@UserId", con, tr))
                {
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    cmd.ExecuteNonQuery();
                }

                tr.Commit();

                Response.Redirect("OrderSuccess.aspx?id=" + newOrderId);
            }
            catch
            {
                try { tr.Rollback(); } catch { }
                lblMsg.Text = "<div class='alert alert-danger'>Order failed. Please try again.</div>";
            }
        }
    }

    private decimal GetCartTotal(int userId)
    {
        using (SqlConnection con = new SqlConnection(cs))
        using (SqlCommand cmd = new SqlCommand(@"
            SELECT ISNULL(SUM(b.Price * c.Quantity), 0)
            FROM Cart c
            INNER JOIN Books b ON b.BookId = c.BookId
            WHERE c.UserId=@U
        ", con))
        {
            cmd.Parameters.AddWithValue("@U", userId);
            con.Open();
            return Convert.ToDecimal(cmd.ExecuteScalar());
        }
    }
}

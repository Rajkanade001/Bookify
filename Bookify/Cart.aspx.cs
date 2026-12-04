using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

public partial class Cart : System.Web.UI.Page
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

        // ✅ Handle add to cart from Books.aspx link
        if (!IsPostBack)
        {
            if (Request.QueryString["action"] != null &&
                Request.QueryString["action"].ToString() == "add" &&
                Request.QueryString["id"] != null)
            {
                int bookId = Convert.ToInt32(Request.QueryString["id"]);
                AddToCart(bookId);
                Response.Redirect("Cart.aspx"); // clean URL
                return;
            }

            LoadCart();
        }
    }

    private void AddToCart(int bookId)
    {
        int userId = Convert.ToInt32(Session["UserId"]);

        using (SqlConnection con = new SqlConnection(cs))
        {
            con.Open();

            // Check already exists
            using (SqlCommand checkCmd = new SqlCommand(
                "SELECT CartId FROM Cart WHERE UserId=@U AND BookId=@B", con))
            {
                checkCmd.Parameters.AddWithValue("@U", userId);
                checkCmd.Parameters.AddWithValue("@B", bookId);

                object existing = checkCmd.ExecuteScalar();

                if (existing != null)
                {
                    using (SqlCommand upd = new SqlCommand(
                        "UPDATE Cart SET Quantity = Quantity + 1 WHERE UserId=@U AND BookId=@B", con))
                    {
                        upd.Parameters.AddWithValue("@U", userId);
                        upd.Parameters.AddWithValue("@B", bookId);
                        upd.ExecuteNonQuery();
                    }
                }
                else
                {
                    using (SqlCommand ins = new SqlCommand(
                        "INSERT INTO Cart(UserId, BookId, Quantity) VALUES(@U, @B, 1)", con))
                    {
                        ins.Parameters.AddWithValue("@U", userId);
                        ins.Parameters.AddWithValue("@B", bookId);
                        ins.ExecuteNonQuery();
                    }
                }
            }
        }
    }

    private void LoadCart()
    {
        int userId = Convert.ToInt32(Session["UserId"]);

        using (SqlConnection con = new SqlConnection(cs))
        using (SqlCommand cmd = new SqlCommand(@"
            SELECT c.CartId, b.Title, b.Author, b.Price,
                   ISNULL(b.ImageUrl,'https://placehold.co/120x180?text=Bookify') AS ImageUrl,
                   c.Quantity,
                   (b.Price * c.Quantity) AS ItemTotal
            FROM Cart c
            INNER JOIN Books b ON b.BookId = c.BookId
            WHERE c.UserId=@UserId
        ", con))
        {
            cmd.Parameters.AddWithValue("@UserId", userId);
            con.Open();

            DataTable dt = new DataTable();
            dt.Load(cmd.ExecuteReader());

            if (dt.Rows.Count == 0)
            {
                pnlCart.Visible = false;
                pnlEmpty.Visible = true;
                return;
            }

            pnlCart.Visible = true;
            pnlEmpty.Visible = false;

            rptCart.DataSource = dt;
            rptCart.DataBind();

            decimal total = 0;
            foreach (DataRow r in dt.Rows)
                total += Convert.ToDecimal(r["ItemTotal"]);

            lblTotal.Text = total.ToString("0.00");
        }
    }

    protected void rptCart_ItemCommand(object source,
        System.Web.UI.WebControls.RepeaterCommandEventArgs e)
    {
        int cartId = Convert.ToInt32(e.CommandArgument);

        if (e.CommandName == "remove")
        {
            using (SqlConnection con = new SqlConnection(cs))
            using (SqlCommand cmd = new SqlCommand("DELETE FROM Cart WHERE CartId=@Id", con))
            {
                cmd.Parameters.AddWithValue("@Id", cartId);
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }
        else if (e.CommandName == "update")
        {
            var ddl = (System.Web.UI.WebControls.DropDownList)e.Item.FindControl("ddlQty");
            int qty = Convert.ToInt32(ddl.SelectedValue);

            using (SqlConnection con = new SqlConnection(cs))
            using (SqlCommand cmd = new SqlCommand("UPDATE Cart SET Quantity=@Qty WHERE CartId=@Id", con))
            {
                cmd.Parameters.AddWithValue("@Qty", qty);
                cmd.Parameters.AddWithValue("@Id", cartId);
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        LoadCart();
    }
}

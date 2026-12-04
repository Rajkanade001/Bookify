using System;
using System.Configuration;
using System.Data.SqlClient;

public partial class BookDetails : System.Web.UI.Page
{
    private readonly string cs = ConfigurationManager.ConnectionStrings["BookifyDB"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Qty dropdown fill
            ddlQty.Items.Clear();
            for (int i = 1; i <= 10; i++)
                ddlQty.Items.Add(i.ToString());

            if (Request.QueryString["id"] == null)
                Response.Redirect("Books.aspx");

            LoadBook();
        }
    }

    private void LoadBook()
    {
        int bookId = Convert.ToInt32(Request.QueryString["id"]);

        using (SqlConnection con = new SqlConnection(cs))
        using (SqlCommand cmd = new SqlCommand(@"
            SELECT b.BookId, b.Title, b.Author, b.Description, b.Price, b.ImageUrl, c.CategoryName
            FROM Books b
            INNER JOIN Categories c ON c.CategoryId = b.CategoryId
            WHERE b.BookId=@BookId AND b.IsActive=1
        ", con))
        {
            cmd.Parameters.AddWithValue("@BookId", bookId);

            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();

            if (dr.Read())
            {
                lblTitle.Text = dr["Title"].ToString();
                lblAuthor.Text = "by " + dr["Author"].ToString();
                lblCategory.Text = dr["CategoryName"].ToString();
                lblPrice.Text = "₹ " + Convert.ToDecimal(dr["Price"]).ToString("0.00");

                string desc = dr["Description"] == DBNull.Value ? "No description available." : dr["Description"].ToString();
                lblDesc.Text = Server.HtmlEncode(desc).Replace("\n", "<br/>");

                string img = dr["ImageUrl"] == DBNull.Value || string.IsNullOrWhiteSpace(dr["ImageUrl"].ToString())
                    ? "https://placehold.co/420x650?text=Bookify"
                    : dr["ImageUrl"].ToString();

                imgBook.ImageUrl = img;

                // Store book id for cart
                ViewState["BookId"] = bookId;
            }
            else
            {
                Response.Redirect("Books.aspx");
            }
        }
    }

    protected void btnAddToCart_Click(object sender, EventArgs e)
    {
        // Authentication check (session-based)
        if (Session["UserId"] == null)
        {
            Response.Redirect("Login.aspx");
            return;
        }

        int userId = Convert.ToInt32(Session["UserId"]);
        int bookId = Convert.ToInt32(ViewState["BookId"]);
        int qty = Convert.ToInt32(ddlQty.SelectedValue);

        using (SqlConnection con = new SqlConnection(cs))
        {
            con.Open();

            // Check if exists
            using (SqlCommand checkCmd = new SqlCommand("SELECT Quantity FROM Cart WHERE UserId=@UserId AND BookId=@BookId", con))
            {
                checkCmd.Parameters.AddWithValue("@UserId", userId);
                checkCmd.Parameters.AddWithValue("@BookId", bookId);

                object existingQty = checkCmd.ExecuteScalar();

                if (existingQty != null)
                {
                    // Update qty
                    using (SqlCommand updateCmd = new SqlCommand("UPDATE Cart SET Quantity = Quantity + @Qty WHERE UserId=@UserId AND BookId=@BookId", con))
                    {
                        updateCmd.Parameters.AddWithValue("@Qty", qty);
                        updateCmd.Parameters.AddWithValue("@UserId", userId);
                        updateCmd.Parameters.AddWithValue("@BookId", bookId);
                        updateCmd.ExecuteNonQuery();
                    }
                }
                else
                {
                    // Insert
                    using (SqlCommand insertCmd = new SqlCommand("INSERT INTO Cart(UserId, BookId, Quantity) VALUES(@UserId, @BookId, @Qty)", con))
                    {
                        insertCmd.Parameters.AddWithValue("@UserId", userId);
                        insertCmd.Parameters.AddWithValue("@BookId", bookId);
                        insertCmd.Parameters.AddWithValue("@Qty", qty);
                        insertCmd.ExecuteNonQuery();
                    }
                }
            }
        }

        lblMsg.Text = "✅ Added to cart successfully!";
    }
}

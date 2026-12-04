using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class Books : System.Web.UI.Page
{
    private readonly string cs =
        ConfigurationManager.ConnectionStrings["BookifyDB"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadCategories();
            ddlType.SelectedValue = "All";
            ddlSort.SelectedValue = "Latest";
            LoadBooks();
        }
    }

    private void LoadCategories()
    {
        ddlCategory.Items.Clear();
        ddlCategory.Items.Add(new ListItem("All Categories", "0"));

        using (SqlConnection con = new SqlConnection(cs))
        using (SqlCommand cmd = new SqlCommand("SELECT CategoryId, CategoryName FROM Categories WHERE IsActive=1 ORDER BY CategoryName", con))
        {
            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            while (dr.Read())
            {
                ddlCategory.Items.Add(new ListItem(dr["CategoryName"].ToString(), dr["CategoryId"].ToString()));
            }
        }
    }

    private void LoadBooks()
    {
        int categoryId = Convert.ToInt32(ddlCategory.SelectedValue);
        string type = ddlType.SelectedValue;       // All / Paid / Donated
        string sort = ddlSort.SelectedValue;       // Latest / PriceLow / PriceHigh
        string search = txtSearch.Text.Trim();

        using (SqlConnection con = new SqlConnection(cs))
        {
            string sql = @"
                SELECT b.BookId, b.Title, b.Author, b.Price,
                       ISNULL(NULLIF(b.ImageUrl,''),'https://placehold.co/250x360?text=Bookify') AS ImageUrl,
                       c.CategoryName,
                       ISNULL(b.IsDonated,0) AS IsDonated
                FROM Books b
                INNER JOIN Categories c ON c.CategoryId = b.CategoryId
                WHERE b.IsActive=1
            ";

            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;

            // Category filter
            if (categoryId > 0)
            {
                sql += " AND b.CategoryId=@Cat ";
                cmd.Parameters.AddWithValue("@Cat", categoryId);
            }

            // Type filter
            if (type == "Paid")
            {
                sql += " AND ISNULL(b.IsDonated,0)=0 ";
            }
            else if (type == "Donated")
            {
                sql += " AND ISNULL(b.IsDonated,0)=1 ";
            }

            // Search filter
            if (!string.IsNullOrWhiteSpace(search))
            {
                sql += " AND (b.Title LIKE @S OR b.Author LIKE @S) ";
                cmd.Parameters.AddWithValue("@S", "%" + search + "%");
            }

            // Sort
            if (sort == "PriceLow")
                sql += " ORDER BY b.Price ASC, b.BookId DESC ";
            else if (sort == "PriceHigh")
                sql += " ORDER BY b.Price DESC, b.BookId DESC ";
            else
                sql += " ORDER BY b.BookId DESC ";

            cmd.CommandText = sql;

            con.Open();
            DataTable dt = new DataTable();
            dt.Load(cmd.ExecuteReader());

            rptBooks.DataSource = dt;
            rptBooks.DataBind();
        }
    }

    // Events
    protected void ddlCategory_SelectedIndexChanged(object sender, EventArgs e)
    {
        LoadBooks();
    }

    protected void ddlType_SelectedIndexChanged(object sender, EventArgs e)
    {
        LoadBooks();
    }

    protected void ddlSort_SelectedIndexChanged(object sender, EventArgs e)
    {
        LoadBooks();
    }

    protected void txtSearch_TextChanged(object sender, EventArgs e)
    {
        LoadBooks();
    }
}

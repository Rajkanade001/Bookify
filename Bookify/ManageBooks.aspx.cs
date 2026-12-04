using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class ManageBooks : System.Web.UI.Page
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
            LoadCategories();
            LoadFilterCategories();
            LoadGrid();
        }
    }

    private void LoadCategories()
    {
        ddlCategory.Items.Clear();
        ddlCategory.Items.Add(new ListItem("Select Category", "0"));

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

    private void LoadFilterCategories()
    {
        ddlFilterCategory.Items.Clear();
        ddlFilterCategory.Items.Add(new ListItem("All Categories", "0"));

        using (SqlConnection con = new SqlConnection(cs))
        using (SqlCommand cmd = new SqlCommand("SELECT CategoryId, CategoryName FROM Categories WHERE IsActive=1 ORDER BY CategoryName", con))
        {
            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            while (dr.Read())
            {
                ddlFilterCategory.Items.Add(new ListItem(dr["CategoryName"].ToString(), dr["CategoryId"].ToString()));
            }
        }
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        if (txtTitle.Text.Trim() == "" || txtAuthor.Text.Trim() == "" ||
            ddlCategory.SelectedValue == "0" || txtPrice.Text.Trim() == "" || txtStock.Text.Trim() == "")
        {
            lblMsg.Text = "<div class='alert alert-warning'>Please fill all required fields.</div>";
            return;
        }

        decimal price;
        int stock;
        if (!decimal.TryParse(txtPrice.Text.Trim(), out price) || !int.TryParse(txtStock.Text.Trim(), out stock))
        {
            lblMsg.Text = "<div class='alert alert-danger'>Invalid Price/Stock values.</div>";
            return;
        }

        int bookId = 0;
        int.TryParse(hfBookId.Value, out bookId);

        using (SqlConnection con = new SqlConnection(cs))
        {
            con.Open();

            if (bookId == 0)
            {
                // INSERT
                using (SqlCommand cmd = new SqlCommand(@"
                    INSERT INTO Books(Title, Author, Description, Price, CategoryId, ImageUrl, Stock, IsActive)
                    VALUES(@T,@A,@D,@P,@C,@I,@S,@Active)
                ", con))
                {
                    cmd.Parameters.AddWithValue("@T", txtTitle.Text.Trim());
                    cmd.Parameters.AddWithValue("@A", txtAuthor.Text.Trim());
                    cmd.Parameters.AddWithValue("@D", txtDesc.Text.Trim());
                    cmd.Parameters.AddWithValue("@P", price);
                    cmd.Parameters.AddWithValue("@C", Convert.ToInt32(ddlCategory.SelectedValue));
                    cmd.Parameters.AddWithValue("@I", txtImg.Text.Trim());
                    cmd.Parameters.AddWithValue("@S", stock);
                    cmd.Parameters.AddWithValue("@Active", ddlActive.SelectedValue == "1");

                    cmd.ExecuteNonQuery();
                }

                lblMsg.Text = "<div class='alert alert-success'>✅ Book added successfully.</div>";
            }
            else
            {
                // UPDATE
                using (SqlCommand cmd = new SqlCommand(@"
                    UPDATE Books
                    SET Title=@T, Author=@A, Description=@D, Price=@P, CategoryId=@C,
                        ImageUrl=@I, Stock=@S, IsActive=@Active
                    WHERE BookId=@Id
                ", con))
                {
                    cmd.Parameters.AddWithValue("@T", txtTitle.Text.Trim());
                    cmd.Parameters.AddWithValue("@A", txtAuthor.Text.Trim());
                    cmd.Parameters.AddWithValue("@D", txtDesc.Text.Trim());
                    cmd.Parameters.AddWithValue("@P", price);
                    cmd.Parameters.AddWithValue("@C", Convert.ToInt32(ddlCategory.SelectedValue));
                    cmd.Parameters.AddWithValue("@I", txtImg.Text.Trim());
                    cmd.Parameters.AddWithValue("@S", stock);
                    cmd.Parameters.AddWithValue("@Active", ddlActive.SelectedValue == "1");
                    cmd.Parameters.AddWithValue("@Id", bookId);

                    cmd.ExecuteNonQuery();
                }

                lblMsg.Text = "<div class='alert alert-success'>✅ Book updated successfully.</div>";
            }
        }

        ClearForm();
        LoadGrid();
    }

    protected void btnClear_Click(object sender, EventArgs e)
    {
        ClearForm();
        lblMsg.Text = "";
    }

    private void ClearForm()
    {
        hfBookId.Value = "0";
        txtTitle.Text = "";
        txtAuthor.Text = "";
        txtDesc.Text = "";
        txtPrice.Text = "";
        txtStock.Text = "10";
        txtImg.Text = "";
        ddlCategory.SelectedValue = "0";
        ddlActive.SelectedValue = "1";
        btnSave.Text = "Save Book";
    }

    private void LoadGrid()
    {
        int catId = Convert.ToInt32(ddlFilterCategory.SelectedValue);
        string status = ddlFilterStatus.SelectedValue;
        string search = txtSearch.Text.Trim();

        using (SqlConnection con = new SqlConnection(cs))
        {
            string sql = @"
                SELECT b.BookId, b.Title, b.Author, b.Price, b.Stock, b.IsActive,
                       ISNULL(NULLIF(b.ImageUrl,''),'https://placehold.co/120x180?text=Bookify') AS ImageUrl,
                       c.CategoryName
                FROM Books b
                INNER JOIN Categories c ON c.CategoryId=b.CategoryId
                WHERE 1=1
            ";

            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;

            if (catId > 0)
            {
                sql += " AND b.CategoryId=@Cat ";
                cmd.Parameters.AddWithValue("@Cat", catId);
            }

            if (status != "All")
            {
                sql += " AND b.IsActive=@Active ";
                cmd.Parameters.AddWithValue("@Active", status == "1");
            }

            if (!string.IsNullOrEmpty(search))
            {
                sql += " AND (b.Title LIKE @S OR b.Author LIKE @S) ";
                cmd.Parameters.AddWithValue("@S", "%" + search + "%");
            }

            sql += " ORDER BY b.BookId DESC ";
            cmd.CommandText = sql;

            con.Open();
            DataTable dt = new DataTable();
            dt.Load(cmd.ExecuteReader());

            gv.DataSource = dt;
            gv.DataBind();
        }
    }

    protected void ddlFilterCategory_SelectedIndexChanged(object sender, EventArgs e)
    {
        LoadGrid();
    }

    protected void ddlFilterStatus_SelectedIndexChanged(object sender, EventArgs e)
    {
        LoadGrid();
    }

    protected void txtSearch_TextChanged(object sender, EventArgs e)
    {
        LoadGrid();
    }

    protected void gv_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        int bookId = Convert.ToInt32(e.CommandArgument);

        if (e.CommandName == "editrow")
        {
            LoadBookIntoForm(bookId);
        }
        else if (e.CommandName == "toggle")
        {
            ToggleActive(bookId);
            LoadGrid();
        }
    }

    private void LoadBookIntoForm(int bookId)
    {
        using (SqlConnection con = new SqlConnection(cs))
        using (SqlCommand cmd = new SqlCommand(@"
            SELECT BookId, Title, Author, Description, Price, CategoryId, ImageUrl, Stock, IsActive
            FROM Books
            WHERE BookId=@Id
        ", con))
        {
            cmd.Parameters.AddWithValue("@Id", bookId);
            con.Open();

            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                hfBookId.Value = dr["BookId"].ToString();
                txtTitle.Text = dr["Title"].ToString();
                txtAuthor.Text = dr["Author"].ToString();
                txtDesc.Text = dr["Description"].ToString();
                txtPrice.Text = Convert.ToDecimal(dr["Price"]).ToString("0.00");
                txtStock.Text = dr["Stock"].ToString();
                txtImg.Text = dr["ImageUrl"].ToString();
                ddlCategory.SelectedValue = dr["CategoryId"].ToString();
                ddlActive.SelectedValue = Convert.ToBoolean(dr["IsActive"]) ? "1" : "0";

                btnSave.Text = "Update Book";
            }
        }
    }

    private void ToggleActive(int bookId)
    {
        using (SqlConnection con = new SqlConnection(cs))
        using (SqlCommand cmd = new SqlCommand(@"
            UPDATE Books SET IsActive = CASE WHEN IsActive=1 THEN 0 ELSE 1 END
            WHERE BookId=@Id
        ", con))
        {
            cmd.Parameters.AddWithValue("@Id", bookId);
            con.Open();
            cmd.ExecuteNonQuery();
        }

        lblMsg.Text = "<div class='alert alert-success'>✅ Book status toggled.</div>";
    }

    public string GetActiveBadge(bool active)
    {
        if (active)
            return "<span class='badge-soft b-active'>Active</span>";
        else
            return "<span class='badge-soft b-inactive'>Inactive</span>";
    }
}

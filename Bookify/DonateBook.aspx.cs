using System;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI.WebControls;

public partial class DonateBook : System.Web.UI.Page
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
            LoadCategories();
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

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        int userId = Convert.ToInt32(Session["UserId"]);

        if (txtTitle.Text.Trim() == "" || ddlCondition.SelectedValue == "")
        {
            lblMsg.Text = "<div class='alert alert-warning'>Please enter Title and select Condition.</div>";
            return;
        }

        string finalImageUrl = "";

        // ✅ Upload file if provided
        if (fuImage.HasFile)
        {
            string ext = Path.GetExtension(fuImage.FileName).ToLower();
            if (ext != ".jpg" && ext != ".jpeg" && ext != ".png" && ext != ".webp")
            {
                lblMsg.Text = "<div class='alert alert-danger'>Only JPG/PNG/WebP allowed.</div>";
                return;
            }

            string folder = Server.MapPath("~/Uploads/Donations/");
            if (!Directory.Exists(folder))
                Directory.CreateDirectory(folder);

            string fileName = "don_" + Guid.NewGuid().ToString("N") + ext;
            fuImage.SaveAs(Path.Combine(folder, fileName));

            finalImageUrl = "Uploads/Donations/" + fileName;
        }
        else if (!string.IsNullOrWhiteSpace(txtImageUrl.Text))
        {
            finalImageUrl = txtImageUrl.Text.Trim();
        }

        int categoryId = Convert.ToInt32(ddlCategory.SelectedValue);

        using (SqlConnection con = new SqlConnection(cs))
        using (SqlCommand cmd = new SqlCommand(@"
            INSERT INTO Donations(UserId, BookTitle, Author, CategoryId, BookCondition, Description, ImageUrl, Status)
            VALUES(@UserId, @Title, @Author, @CatId, @Cond, @Desc, @Img, 'Pending')
        ", con))
        {
            cmd.Parameters.AddWithValue("@UserId", userId);
            cmd.Parameters.AddWithValue("@Title", txtTitle.Text.Trim());
            cmd.Parameters.AddWithValue("@Author", txtAuthor.Text.Trim());
            cmd.Parameters.AddWithValue("@CatId", categoryId == 0 ? (object)DBNull.Value : categoryId);
            cmd.Parameters.AddWithValue("@Cond", ddlCondition.SelectedValue);
            cmd.Parameters.AddWithValue("@Desc", txtDesc.Text.Trim());
            cmd.Parameters.AddWithValue("@Img", string.IsNullOrEmpty(finalImageUrl) ? (object)DBNull.Value : finalImageUrl);

            con.Open();
            cmd.ExecuteNonQuery();
        }

        lblMsg.Text = "<div class='alert alert-success'>✅ Donation request submitted! Waiting for admin approval.</div>";

        txtTitle.Text = "";
        txtAuthor.Text = "";
        ddlCategory.SelectedValue = "0";
        ddlCondition.SelectedValue = "";
        txtDesc.Text = "";
        txtImageUrl.Text = "";
    }
}

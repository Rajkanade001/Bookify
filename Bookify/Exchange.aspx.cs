using System;
using System.Data.SqlClient;

public partial class Exchange : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserId"] == null)
            Response.Redirect("Login.aspx");
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        DateTime expiry = DateTime.Now.AddHours(48);

        string query = @"INSERT INTO ExchangeListings
                        (OwnerId, BookTitle, Author, Condition,
                         ImageUrl, Description, ExpiryDate)
                        VALUES (@u,@t,@a,@c,@i,@d,@exp)";

        SqlParameter[] prm =
        {
            new SqlParameter("@u", Session["UserId"]),
            new SqlParameter("@t", txtTitle.Text),
            new SqlParameter("@a", txtAuthor.Text),
            new SqlParameter("@c", ddlCondition.SelectedValue),
            new SqlParameter("@i", txtImage.Text),
            new SqlParameter("@d", txtDesc.Text),
            new SqlParameter("@exp", expiry)
        };

        DBHelper.Execute(query, prm);

        lblMsg.Text = "<div class='alert alert-success'>Listing Created Successfully</div>";
    }
}
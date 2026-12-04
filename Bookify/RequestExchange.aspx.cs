using System;
using System.Data;
using System.Data.SqlClient;

public partial class RequestExchange : System.Web.UI.Page
{
    int listingId;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserId"] == null)
            Response.Redirect("Login.aspx");

        if (Request.QueryString["Id"] == null)
            Response.Redirect("Default.aspx");

        listingId = Convert.ToInt32(Request.QueryString["Id"]);

        if (!IsPostBack)
        {
            CheckListingStatus();
        }
    }

    void CheckListingStatus()
    {
        string query = "SELECT Status FROM ExchangeListings WHERE Id=@id";

        DataTable dt = DBHelper.GetTable(query,
            new SqlParameter[]
            {
                new SqlParameter("@id", listingId)
            });

        if (dt.Rows.Count == 0)
        {
            lblMsg.Text = "<div class='alert alert-danger'>Invalid Listing</div>";
            btnSubmit.Enabled = false;
            return;
        }

        string status = dt.Rows[0]["Status"].ToString();

        if (status != "Open")
        {
            lblMsg.Text = "<div class='alert alert-warning'>This exchange is no longer available.</div>";
            btnSubmit.Enabled = false;
        }
    }

    protected void txtImage_TextChanged(object sender, EventArgs e)
    {
        imgPreview.ImageUrl = txtImage.Text;
        imgPreview.Visible = true;
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        // Double check listing status (Security)
        string statusQuery = "SELECT Status FROM ExchangeListings WHERE Id=@id";

        DataTable dtStatus = DBHelper.GetTable(statusQuery,
            new SqlParameter[]
            {
                new SqlParameter("@id", listingId)
            });

        if (dtStatus.Rows.Count == 0 ||
            dtStatus.Rows[0]["Status"].ToString() != "Open")
        {
            lblMsg.Text = "<div class='alert alert-warning'>Exchange is closed.</div>";
            return;
        }

        // Prevent owner requesting own listing
        string ownerCheck = "SELECT OwnerId FROM ExchangeListings WHERE Id=@id";

        DataTable dtOwner = DBHelper.GetTable(ownerCheck,
            new SqlParameter[]
            {
                new SqlParameter("@id", listingId)
            });

        if (dtOwner.Rows.Count > 0 &&
            dtOwner.Rows[0]["OwnerId"].ToString() == Session["UserId"].ToString())
        {
            lblMsg.Text = "<div class='alert alert-danger'>You cannot request your own listing.</div>";
            return;
        }

        // Prevent duplicate request
        string checkQuery = @"SELECT * FROM ExchangeRequests
                              WHERE ListingId=@l AND RequesterId=@u";

        DataTable checkDt = DBHelper.GetTable(checkQuery,
            new SqlParameter[]
            {
                new SqlParameter("@l", listingId),
                new SqlParameter("@u", Session["UserId"])
            });

        if (checkDt.Rows.Count > 0)
        {
            lblMsg.Text = "<div class='alert alert-warning'>You already sent a request.</div>";
            return;
        }

        // Insert request
        string insert = @"INSERT INTO ExchangeRequests
                          (ListingId, RequesterId,
                           OfferedBookTitle, OfferedAuthor,
                           OfferedCondition, OfferedImageUrl,
                           OfferedDescription)
                          VALUES (@l,@u,@t,@a,@c,@i,@d)";

        SqlParameter[] prm =
        {
            new SqlParameter("@l", listingId),
            new SqlParameter("@u", Session["UserId"]),
            new SqlParameter("@t", txtTitle.Text),
            new SqlParameter("@a", txtAuthor.Text),
            new SqlParameter("@c", ddlCondition.SelectedValue),
            new SqlParameter("@i", txtImage.Text),
            new SqlParameter("@d", txtDesc.Text)
        };

        DBHelper.Execute(insert, prm);

        lblMsg.Text = "<div class='alert alert-success'>Exchange Request Sent Successfully</div>";
        btnSubmit.Enabled = false;
    }
}
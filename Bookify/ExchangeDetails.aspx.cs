using System;
using System.Data;
using System.Data.SqlClient;

public partial class ExchangeDetails : System.Web.UI.Page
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
            LoadRequests();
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

        if (dt.Rows.Count > 0)
        {
            string status = dt.Rows[0]["Status"].ToString();

            if (status == "Matched")
                lblMsg.Text = "<div class='alert alert-success'>This exchange has been matched.</div>";

            if (status == "Expired")
                lblMsg.Text = "<div class='alert alert-danger'>This exchange has expired.</div>";
        }
    }

    void LoadRequests()
    {
        string query = "SELECT * FROM ExchangeRequests WHERE ListingId=@id";

        rptRequests.DataSource = DBHelper.GetTable(query,
            new SqlParameter[]
            {
                new SqlParameter("@id", listingId)
            });

        rptRequests.DataBind();
    }

    protected void rptRequests_ItemCommand(object source,
        System.Web.UI.WebControls.RepeaterCommandEventArgs e)
    {
        int requestId = Convert.ToInt32(e.CommandArgument);

        // Prevent action if already matched
        string check = "SELECT Status FROM ExchangeListings WHERE Id=@id";

        DataTable dt = DBHelper.GetTable(check,
            new SqlParameter[]
            {
                new SqlParameter("@id", listingId)
            });

        if (dt.Rows.Count > 0 &&
            dt.Rows[0]["Status"].ToString() == "Matched")
        {
            lblMsg.Text = "<div class='alert alert-warning'>Exchange already matched.</div>";
            return;
        }

        if (e.CommandName == "Accept")
            AcceptRequest(requestId);

        if (e.CommandName == "Reject")
            RejectRequest(requestId);

        LoadRequests();
    }

    void AcceptRequest(int requestId)
    {
        DBHelper.Execute(
            "UPDATE ExchangeRequests SET RequestStatus='Accepted' WHERE Id=@id",
            new SqlParameter[] { new SqlParameter("@id", requestId) });

        DBHelper.Execute(
            @"UPDATE ExchangeRequests
              SET RequestStatus='Auto-Rejected'
              WHERE ListingId=@lid AND Id!=@id",
            new SqlParameter[]
            {
                new SqlParameter("@lid", listingId),
                new SqlParameter("@id", requestId)
            });

        DBHelper.Execute(
            "UPDATE ExchangeListings SET Status='Matched' WHERE Id=@lid",
            new SqlParameter[] { new SqlParameter("@lid", listingId) });

        lblMsg.Text = "<div class='alert alert-success'>Exchange Matched Successfully</div>";
    }

    void RejectRequest(int requestId)
    {
        DBHelper.Execute(
            "UPDATE ExchangeRequests SET RequestStatus='Rejected' WHERE Id=@id",
            new SqlParameter[] { new SqlParameter("@id", requestId) });

        lblMsg.Text = "<div class='alert alert-warning'>Request Rejected</div>";
    }
}
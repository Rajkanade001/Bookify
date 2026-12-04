using System;
using System.Data;
using System.Data.SqlClient;

public partial class MyExchangeRequests : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserId"] == null)
            Response.Redirect("Login.aspx");

        if (!IsPostBack)
        {
            LoadMyRequests();
        }
    }

    void LoadMyRequests()
    {
        string query = @"
        SELECT er.Id,
               er.OfferedBookTitle,
               er.OfferedCondition,
               er.RequestStatus,
               el.BookTitle,
               el.ImageUrl,
               u.FullName AS OwnerName
        FROM ExchangeRequests er
        INNER JOIN ExchangeListings el
            ON er.ListingId = el.Id
        INNER JOIN Users u
            ON el.OwnerId = u.Id
        WHERE er.RequesterId = @u
        ORDER BY er.CreatedDate DESC";

        SqlParameter[] prm =
        {
        new SqlParameter("@u", Session["UserId"])
    };

        rptMyRequests.DataSource = DBHelper.GetTable(query, prm);
        rptMyRequests.DataBind();
    }

    public string GetStatusClass(string status)
    {
        switch (status)
        {
            case "Pending":
                return "status-pending";
            case "Accepted":
                return "status-accepted";
            case "Rejected":
                return "status-rejected";
            case "Auto-Rejected":
                return "status-auto";
            default:
                return "status-auto";
        }
    }
}
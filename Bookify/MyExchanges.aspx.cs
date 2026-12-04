using System;
using System.Data;
using System.Data.SqlClient;

public partial class MyExchanges : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserId"] == null)
        {
            Response.Redirect("Login.aspx");
            return;
        }

        if (!IsPostBack)
        {
            LoadMyListings();
        }
    }

    void LoadMyListings()
    {
        string query = @"
            SELECT Id,
                   BookTitle,
                   Author,
                   Condition,
                   ImageUrl,
                   Category,
                   Status
            FROM ExchangeListings
            WHERE OwnerId = @uid
            ORDER BY CreatedDate DESC";

        SqlParameter[] prm =
        {
            new SqlParameter("@uid", Session["UserId"])
        };

        rptMyListings.DataSource = DBHelper.GetTable(query, prm);
        rptMyListings.DataBind();
    }

    // 🔥 Badge Color Logic
    protected string GetBadgeClass(object statusObj)
    {
        if (statusObj == null)
            return "bg-secondary";

        string status = statusObj.ToString();

        if (status == "Matched")
            return "bg-success";
        else if (status == "Open")
            return "bg-warning text-dark";
        else if (status == "Completed")
            return "bg-primary";
        else if (status == "Expired")
            return "bg-danger";
        else
            return "bg-secondary";
    }
}
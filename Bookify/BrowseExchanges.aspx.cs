using System;
using System.Data;
using System.Data.SqlClient;

public partial class BrowseExchanges : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            UpdateExpiredListings();
            LoadListings();
        }
    }

    void UpdateExpiredListings()
    {
        string query = @"UPDATE ExchangeListings
                         SET Status='Expired'
                         WHERE ExpiryDate < GETDATE()
                         AND Status='Open'";

        DBHelper.Execute(query, null);
    }

    void LoadListings()
    {
        string query = @"
            SELECT el.Id,
                   el.BookTitle,
                   el.Author,
                   el.Condition,
                   el.ImageUrl,
                   el.ExpiryDate,
                   u.FullName AS OwnerName
            FROM ExchangeListings el
            INNER JOIN Users u
                ON el.OwnerId = u.Id
            WHERE el.Status='Open'
            ORDER BY el.CreatedDate DESC";

        rptListings.DataSource = DBHelper.GetTable(query, null);
        rptListings.DataBind();
    }
}
using System;

public partial class OrderSuccess : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.QueryString["id"] == null)
            Response.Redirect("Books.aspx");

        lblOrderId.Text = Request.QueryString["id"].ToString();
    }
}

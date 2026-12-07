<%@ Application Language="C#" %>

<script runat="server">

    // Staff-only pages. Everything starting with "Admin-" / "admin-" is staff-only,
    // plus these pages that don't follow that naming.
    static readonly string[] StaffPages = { "chart.aspx", "orderstatus.aspx" };

    static bool IsStaffPage(string path)
    {
        string file = VirtualPathUtility.GetFileName(path).ToLowerInvariant();
        return file.StartsWith("admin-") || Array.IndexOf(StaffPages, file) >= 0;
    }

    // Runs on every request once the session is available, whichever master page
    // a page ends up using, so no staff page can be opened without a staff login.
    void Application_PostAcquireRequestState(object sender, EventArgs e)
    {
        HttpContext ctx = HttpContext.Current;
        HttpSessionState session = ctx.Session;

        // "Sign Out" in the staff menu links to indexBags.aspx?signout=staff
        if (session != null && ctx.Request.QueryString["signout"] == "staff")
        {
            session.Remove("IsAdmin");
        }

        if (!IsStaffPage(ctx.Request.Path))
        {
            return;
        }

        bool isAdmin = session != null && session["IsAdmin"] is bool && (bool)session["IsAdmin"];
        if (!isAdmin)
        {
            ctx.Response.Redirect("~/indexBags.aspx", false);
            ctx.ApplicationInstance.CompleteRequest();
        }
    }

</script>

using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PlakEvi
{
    public partial class Logout : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Tüm oturum bilgilerini temizle
            Session.Abandon();
            Session.Clear();

            // Ana sayfaya geri gönder
            Response.Redirect("Default.aspx");
        }
    }
}
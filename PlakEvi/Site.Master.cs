using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PlakEvi
{
    public partial class Site : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Sayfa her yüklendiğinde kontrol et: Biri giriş yapmış mı?
            if (Session["Rol"] != null)
            {
                // Giriş yapılmışsa:
                linkGiris.Visible = false;  // Giriş linkini gizle
                linkCikis.Visible = true;   // Çıkış linkini göster

                // Eğer giren kişi ADMIN ise:
                if (Session["Rol"].ToString() == "Admin")
                {
                    linkYonetim.Visible = true; // Yönetim panelini aç
                }
            }
            else
            {
                // Kimse girmemişse (Misafir):
                linkGiris.Visible = true;
                linkCikis.Visible = false;
                linkYonetim.Visible = false;
            }
        }
    }
}
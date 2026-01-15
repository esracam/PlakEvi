using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;          // Veri tabloları için
using System.Data.OleDb;    // Access bağlantısı için
using System.Configuration; // Web.config okumak için

namespace PlakEvi
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                UrunleriGetir();
            }
        }

        void UrunleriGetir()
        {
            // Web.config dosyasından bağlantı yolunu al
            string yol = ConfigurationManager.ConnectionStrings["BaglantiCumlesi"].ConnectionString;

            using (OleDbConnection baglanti = new OleDbConnection(yol))
            {
                // Tüm ürünleri çek
                // (Stokta olmayanları da çekiyoruz ki 'Tükendi' olarak gösterebilelim)
                string sorgu = "SELECT * FROM Urunler";

                OleDbDataAdapter da = new OleDbDataAdapter(sorgu, baglanti);
                DataTable dt = new DataTable();

                try
                {
                    da.Fill(dt);
                    // Verileri Repeater'a bağla
                    rpUrunler.DataSource = dt;
                    rpUrunler.DataBind();
                }
                catch (Exception ex)
                {
                    // Hata olursa ekrana yazdır (Veritabanı bulunamazsa vs.)
                    Response.Write("Hata: " + ex.Message);
                }
            }
        }
    }
}
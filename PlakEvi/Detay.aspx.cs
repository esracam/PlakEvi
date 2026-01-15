using System;
using System.Collections.Generic; // Listeler için gerekli
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.OleDb;      // Access için gerekli
using System.Configuration;   // Web.config okumak için

namespace PlakEvi
{
    public partial class Detay : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Sayfa açıldığında URL'de id var mı diye bakıyoruz (örn: Detay.aspx?id=5)
            if (Request.QueryString["id"] != null)
            {
                // Sadece sayfa ilk kez yükleniyorsa veriyi çek (PostBack'te tekrar çekme)
                if (!IsPostBack)
                {
                    int id = Convert.ToInt32(Request.QueryString["id"]);
                    VeriCek(id);
                }
            }
            else
            {
                // ID yoksa ana sayfaya at
                Response.Redirect("Default.aspx");
            }
        }

        // --- VERİTABANINDAN ÜRÜN BİLGİSİNİ ÇEKME ---
        void VeriCek(int id)
        {
            string yol = ConfigurationManager.ConnectionStrings["BaglantiCumlesi"].ConnectionString;

            using (OleDbConnection baglanti = new OleDbConnection(yol))
            {
                baglanti.Open();
                string sorgu = "SELECT * FROM Urunler WHERE UrunID=@p1";
                OleDbCommand komut = new OleDbCommand(sorgu, baglanti);
                komut.Parameters.AddWithValue("@p1", id);

                OleDbDataReader oku = komut.ExecuteReader();
                if (oku.Read())
                {
                    // Gelen verileri ekrandaki kutulara (Label) yazıyoruz
                    lblAd.Text = oku["UrunAdi"].ToString();
                    lblFiyat.Text = oku["Fiyat"].ToString();
                    lblKategori.Text = oku["Kategori"].ToString();
                    imgUrun.ImageUrl = "Resimler/" + oku["Resim"].ToString();

                    // --- STOK KONTROLÜ (YENİ EKLENEN KISIM) ---
                    int stokSayisi = Convert.ToInt32(oku["Stok"]);

                    // Stok bilgisini yazdır
                    lblStok.Text = stokSayisi.ToString();

                    if (stokSayisi <= 0)
                    {
                        // STOK BİTMİŞSE:
                        btnSepet.Enabled = false; // Butona tıklamayı engelle
                        btnSepet.Text = "🚫 TÜKENDİ"; // Yazıyı değiştir
                        btnSepet.CssClass = "btn btn-secondary btn-lg px-5 me-2"; // Rengi gri yap

                        lblStok.Text = "TÜKENDİ"; // Stok sayısını gizle, tükendi yaz
                        lblStok.ForeColor = System.Drawing.Color.Red; // Yazıyı kırmızı yap
                    }
                    else
                    {
                        // STOK VARSA (Normal Durum):
                        btnSepet.Enabled = true;
                        btnSepet.Text = "🛒 Sepete Ekle";
                        btnSepet.CssClass = "btn btn-primary btn-lg px-5 me-2"; // Normal rengine dönsün

                        lblStok.ForeColor = System.Drawing.Color.Black;
                    }
                }
                else
                {
                    // Böyle bir ürün yoksa ana sayfaya dön
                    Response.Redirect("Default.aspx");
                }
            }
        }

        // --- SEPETE EKLE BUTONU TIKLANINCA ---
        protected void btnSepet_Click(object sender, EventArgs e)
        {
            // 1. Ürün bilgilerini sayfadan topla
            SepetUrun yeniUrun = new SepetUrun();
            yeniUrun.ID = Convert.ToInt32(Request.QueryString["id"]);
            yeniUrun.UrunAdi = lblAd.Text;
            yeniUrun.Fiyat = Convert.ToDouble(lblFiyat.Text); // Fiyatı sayıya çevir
            yeniUrun.Adet = 1; // Varsayılan 1 adet
            yeniUrun.Resim = imgUrun.ImageUrl;

            // 2. Sepet listesini hazırla
            List<SepetUrun> sepet;

            // Eğer Session boşsa yeni liste yap, doluysa var olanı al
            if (Session["Sepet"] == null)
            {
                sepet = new List<SepetUrun>();
            }
            else
            {
                sepet = (List<SepetUrun>)Session["Sepet"];
            }

            // 3. Ürünü listeye ekle
            sepet.Add(yeniUrun);

            // 4. Listeyi tekrar Session'a (hafızaya) kaydet
            Session["Sepet"] = sepet;

            // 5. Sepetim sayfasına git
            Response.Redirect("Sepetim.aspx");
        }
    }
}
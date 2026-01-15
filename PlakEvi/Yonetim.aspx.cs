using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.OleDb;
using System.Configuration;

namespace PlakEvi
{
    public partial class Yonetim : System.Web.UI.Page
    {
        // Veritabanı yolunu alıyoruz
        string yol = ConfigurationManager.ConnectionStrings["BaglantiCumlesi"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Güvenlik: Admin değilse giriş sayfasına at
            if (Session["Rol"] == null || Session["Rol"].ToString() != "Admin")
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                lblKullanici.Text = "Yönetici: " + Session["Kullanici"];
                Listele();
            }
        }

        // --- LİSTELEME METODU ---
        void Listele(string aranan = "")
        {
            using (OleDbConnection baglanti = new OleDbConnection(yol))
            {
                string sorgu = "SELECT * FROM Urunler";
                if (!string.IsNullOrEmpty(aranan)) sorgu += " WHERE UrunAdi LIKE '%" + aranan + "%'";
                sorgu += " ORDER BY UrunID DESC";

                OleDbDataAdapter da = new OleDbDataAdapter(sorgu, baglanti);
                DataTable dt = new DataTable();
                try
                {
                    da.Fill(dt);
                    gridUrunler.DataSource = dt;
                    gridUrunler.DataBind();
                }
                catch (Exception ex) { lblDurum.Text = "Hata: " + ex.Message; }
            }
        }

        // --- KAYDET BUTONU (Hem Ekleme Hem Güncelleme Yapar) ---
        protected void btnKaydet_Click(object sender, EventArgs e)
        {
            using (OleDbConnection baglanti = new OleDbConnection(yol))
            {
                try
                {
                    baglanti.Open();
                    string komutSatiri = "";

                    // Eğer Gizli ID kutusu boşsa -> YENİ KAYIT EKLE
                    if (string.IsNullOrEmpty(hfUrunID.Value))
                    {
                        komutSatiri = "INSERT INTO Urunler (UrunAdi, Kategori, Fiyat, Stok, Resim) VALUES (@p1, @p2, @p3, @p4, @p5)";
                    }
                    // Eğer Gizli ID kutusu doluysa -> GÜNCELLE (Edit)
                    else
                    {
                        komutSatiri = "UPDATE Urunler SET UrunAdi=@p1, Kategori=@p2, Fiyat=@p3, Stok=@p4, Resim=@p5 WHERE UrunID=" + hfUrunID.Value;
                    }

                    OleDbCommand cmd = new OleDbCommand(komutSatiri, baglanti);
                    cmd.Parameters.AddWithValue("@p1", txtAd.Text);
                    cmd.Parameters.AddWithValue("@p2", ddlKategori.SelectedValue);
                    cmd.Parameters.AddWithValue("@p3", txtFiyat.Text);
                    cmd.Parameters.AddWithValue("@p4", txtStok.Text);
                    cmd.Parameters.AddWithValue("@p5", txtResim.Text);

                    cmd.ExecuteNonQuery();

                    lblDurum.Text = string.IsNullOrEmpty(hfUrunID.Value) ? "✅ Yeni Ürün Eklendi!" : "✅ Ürün Güncellendi!";
                    lblDurum.CssClass = "text-success fw-bold";

                    Temizle(); // Formu temizle
                    Listele(); // Listeyi yenile
                }
                catch (Exception ex)
                {
                    lblDurum.Text = "Hata: " + ex.Message;
                    lblDurum.CssClass = "text-danger fw-bold";
                }
            }
        }

        // --- DÜZENLE (SEÇ) BUTONU TIKLANINCA ---
        protected void gridUrunler_SelectedIndexChanged(object sender, EventArgs e)
        {
            // Tabloda seçilen satırı bul
            GridViewRow satir = gridUrunler.SelectedRow;

            // 1. ID'yi alıp gizli kutuya sakla
            string id = gridUrunler.DataKeys[satir.RowIndex].Value.ToString();
            hfUrunID.Value = id;

            // 2. Tablodaki bilgileri soldaki kutulara doldur
            // Hücre numaraları (Cells[1], Cells[2]...) sütun sırasına göredir.
            txtResim.Text = Server.HtmlDecode(satir.Cells[1].Text); // Resim Adı
            txtAd.Text = Server.HtmlDecode(satir.Cells[2].Text);    // Ürün Adı
            ddlKategori.SelectedValue = Server.HtmlDecode(satir.Cells[3].Text); // Kategori

            // Fiyatın yanındaki "TL" yazısını temizle
            string fiyat = satir.Cells[4].Text.Replace("₺", "").Replace("TL", "").Trim();
            txtFiyat.Text = fiyat;

            txtStok.Text = Server.HtmlDecode(satir.Cells[5].Text); // Stok

            // 3. Butonu "Güncelle" moduna çevir
            btnKaydet.Text = "🔄 Güncelle";
            btnKaydet.CssClass = "btn btn-warning";
            btnIptal.Visible = true; // Vazgeç butonunu göster

            lblDurum.Text = "Düzenleniyor: " + txtAd.Text;
        }

        // --- SİLME İŞLEMİ ---
        protected void gridUrunler_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int id = Convert.ToInt32(gridUrunler.DataKeys[e.RowIndex].Value);
            using (OleDbConnection baglanti = new OleDbConnection(yol))
            {
                baglanti.Open();
                new OleDbCommand("DELETE FROM Urunler WHERE UrunID=" + id, baglanti).ExecuteNonQuery();
            }
            Listele();
            Temizle();
        }

        // --- VAZGEÇ / TEMİZLE BUTONU ---
        protected void btnIptal_Click(object sender, EventArgs e)
        {
            Temizle();
        }

        // Formu temizleyen yardımcı metod
        void Temizle()
        {
            txtAd.Text = ""; txtFiyat.Text = ""; txtStok.Text = ""; txtResim.Text = "";
            hfUrunID.Value = ""; // Gizli ID'yi sıfırla

            btnKaydet.Text = "💾 Kaydet";
            btnKaydet.CssClass = "btn btn-success";
            btnIptal.Visible = false;

            gridUrunler.SelectedIndex = -1; // Seçimi kaldır
            lblDurum.Text = "";
        }

        protected void btnAra_Click(object sender, EventArgs e) { Listele(txtAra.Text); }
        protected void btnHepsi_Click(object sender, EventArgs e) { txtAra.Text = ""; Listele(); }
    }
}
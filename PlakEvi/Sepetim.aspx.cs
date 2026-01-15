using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
// Veritabanı için gerekli kütüphaneler
using System.Data.OleDb;
using System.Configuration;

namespace PlakEvi
{
    public partial class Sepetim : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                SepetiGetir();
            }
        }

        void SepetiGetir()
        {
            // Session'da sepet var mı ve içi dolu mu?
            if (Session["Sepet"] != null)
            {
                List<SepetUrun> sepet = (List<SepetUrun>)Session["Sepet"];

                if (sepet.Count > 0)
                {
                    gridSepet.DataSource = sepet;
                    gridSepet.DataBind();

                    // Genel Toplam Hesaplama
                    double toplam = 0;
                    foreach (var urun in sepet)
                    {
                        toplam += urun.ToplamTutar;
                    }
                    lblGenelToplam.Text = toplam.ToString("N2"); // Ondalıklı göster

                    lblBosMesaj.Visible = false;
                    divToplam.Visible = true;
                    gridSepet.Visible = true;
                }
                else
                {
                    SepetBosGorunumu();
                }
            }
            else
            {
                SepetBosGorunumu();
            }
        }

        void SepetBosGorunumu()
        {
            gridSepet.Visible = false;
            divToplam.Visible = false;
            lblBosMesaj.Visible = true;
        }

        // Sepetten Ürün Silme
        protected void gridSepet_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            List<SepetUrun> sepet = (List<SepetUrun>)Session["Sepet"];
            sepet.RemoveAt(e.RowIndex);
            Session["Sepet"] = sepet;
            SepetiGetir();
        }

        // --- İŞTE EKSİK OLAN KISIM BURASIYDI ---
        protected void btnTamamla_Click(object sender, EventArgs e)
        {
            if (Session["Sepet"] != null)
            {
                List<SepetUrun> sepet = (List<SepetUrun>)Session["Sepet"];
                string yol = ConfigurationManager.ConnectionStrings["BaglantiCumlesi"].ConnectionString;

                using (OleDbConnection baglanti = new OleDbConnection(yol))
                {
                    baglanti.Open();

                    foreach (var urun in sepet)
                    {
                        // Stok düşme sorgusu
                        string sorgu = "UPDATE Urunler SET Stok = Stok - @adet WHERE UrunID = @id";
                        OleDbCommand komut = new OleDbCommand(sorgu, baglanti);

                        komut.Parameters.AddWithValue("@adet", urun.Adet);
                        komut.Parameters.AddWithValue("@id", urun.ID);

                        komut.ExecuteNonQuery();
                    }
                }

                // Sepeti temizle
                Session["Sepet"] = null;
                Session.Remove("Sepet");

                // Mesaj ver ve yönlendir
                Response.Write("<script>alert('Siparişiniz alındı! Teşekkür ederiz.'); window.location='Default.aspx';</script>");
            }
        }
    }
}
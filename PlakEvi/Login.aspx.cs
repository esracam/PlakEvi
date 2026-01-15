using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.OleDb; // Access kütüphanesi
using System.Configuration; // Web.config okumak için

namespace PlakEvi
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnGiris_Click(object sender, EventArgs e)
        {
            string yol = ConfigurationManager.ConnectionStrings["BaglantiCumlesi"].ConnectionString;

            using (OleDbConnection baglanti = new OleDbConnection(yol))
            {
                try
                {
                    baglanti.Open();
                    // Kullanıcıyı sorgula (SQL Injection önlemli parametreli sorgu)
                    string sorgu = "SELECT * FROM Kullanicilar WHERE KullaniciAdi=@p1 AND Sifre=@p2";
                    OleDbCommand komut = new OleDbCommand(sorgu, baglanti);

                    komut.Parameters.AddWithValue("@p1", txtKullanici.Text);
                    komut.Parameters.AddWithValue("@p2", txtSifre.Text);

                    OleDbDataReader oku = komut.ExecuteReader();

                    if (oku.Read())
                    {
                        // Giriş Başarılı!
                        // Bilgileri Session'a (oturum hafızasına) atıyoruz
                        Session["Kullanici"] = oku["AdSoyad"].ToString();
                        Session["Rol"] = oku["Rol"].ToString(); // Admin mi Üye mi?

                        // Yönetim paneline yönlendir
                        Response.Redirect("Yonetim.aspx");
                    }
                    else
                    {
                        lblHata.Text = "Hatalı kullanıcı adı veya şifre!";
                    }
                }
                catch (Exception ex)
                {
                    lblHata.Text = "Hata: " + ex.Message;
                }
            }
        }
    }
}
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace PlakEvi
{
    public class SepetUrun
    {
        public int ID { get; set; }
        public string UrunAdi { get; set; }
        public double Fiyat { get; set; }
        public int Adet { get; set; }
        public string Resim { get; set; }

        // Toplam tutarı (Fiyat x Adet) otomatik hesaplayan özellik
        public double ToplamTutar { get { return Fiyat * Adet; } }
    }
}
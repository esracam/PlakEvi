<%@ Page Title="Hakkımızda" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Hakkimizda.aspx.cs" Inherits="PlakEvi.Hakkimizda" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div class="container py-5">
        <div class="row align-items-center">
            <div class="col-md-6">
                <h1 class="display-4 fw-bold mb-4" style="color: #2c3e50;">Müziğin Analog Ruhu</h1>
                <p class="lead text-muted">
                    2026 yılında kurulan <strong>PlakEvi</strong>, dijital gürültüden uzaklaşıp gerçek sesin sıcaklığına sığınmak isteyenler için bir liman.
                </p>
                <p>
                    Unutulmaya yüz tutmuş kasetleri, tozlu raflarda bekleyen nadide plakları ve o eşsiz "çıtırtı" sesini tekrar hayatımıza kazandırıyoruz. Biz sadece ürün satmıyoruz; 
                    geçmişin güzel anılarını, dokunulabilir müzik kültürünü yaşatıyoruz.
                </p>
                <p>
                    <em>"Müzik ruhun gıdasıysa, analog müzik şölen yemeğidir."</em>
                </p>
                <br />
                <a href="Default.aspx" class="btn btn-warning btn-lg shadow">Koleksiyonu Keşfet</a>
            </div>
            
            <div class="col-md-6">
                <div class="card shadow-lg border-0">
                    <img src="https://images.unsplash.com/photo-1461360370896-922624d12aa1?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80" 
                         class="card-img-top rounded" alt="Plak Dükkanı">
                </div>
            </div>
        </div>

        <div class="row mt-5 text-center">
            <div class="col-md-4">
                <h3 style="color: #d4af37;">📜 Tarihçe</h3>
                <p>Eski usul esnaflık geleneğini modern teknolojiyle buluşturuyoruz.</p>
            </div>
            <div class="col-md-4">
                <h3 style="color: #d4af37;">💿 Orijinal Ürünler</h3>
                <p>Tüm plak ve kasetlerimiz test edilmiş, orijinal dönem baskılarıdır.</p>
            </div>
            <div class="col-md-4">
                <h3 style="color: #d4af37;">📦 Güvenli Kargo</h3>
                <p>Kırılmaya karşı özel korumalı paketleme ile anılarınızı koruyoruz.</p>
            </div>
        </div>
    </div>

</asp:Content>
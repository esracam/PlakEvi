<%@ Page Title="İletişim" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Iletisim.aspx.cs" Inherits="PlakEvi.Iletisim" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container py-5">
        <div class="text-center mb-5">
            <h1 class="fw-bold" style="color: #3e2723;">Bize Ulaşın</h1>
            <p class="text-muted">Aradığınız nadir bir plak mı var? Kampüsümüze bekleriz <3</p>
        </div>

        <div class="row">
            <div class="col-md-6 mb-4">
                <div class="card shadow border-0 p-4">
                    <h3 class="mb-3" style="color: #3e2723;">Bize Mesaj Gönderin!</h3>
                    
                    <div class="mb-3">
                        <label>Adınız Soyadınız:</label>
                        <asp:TextBox ID="txtAd" runat="server" CssClass="form-control" placeholder="Örn: Esra Çam"></asp:TextBox>
                    </div>
                    
                    <div class="mb-3">
                        <label>E-posta Adresiniz:</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="ornek@mail.com"></asp:TextBox>
                    </div>
                    
                    <div class="mb-3">
                        <label>Mesajınız:</label>
                        <asp:TextBox ID="txtMesaj" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="5" placeholder="Sorunuzu buraya yazın..."></asp:TextBox>
                    </div>

                    <asp:Button ID="btnGonder" runat="server" Text="Gönder" CssClass="btn btn-dark w-100" OnClientClick="return alert('Mesajınız alınmıştır!');" />
                </div>
            </div>

            <div class="col-md-6">
                <div class="card bg-dark text-white shadow border-0 p-4 mb-3" style="background-color: #3e2723 !important;">
                    <h4>📍 Adresimiz</h4>
                    <p>
                        <strong>Piri Reis Üniversitesi (Deniz Kampüsü)</strong><br />
                        Postane Mahallesi, Eflatun Sk. No:8<br />
                        34940 Tuzla / İSTANBUL
                    </p>
                    
                    <h4 class="mt-3">📞 Telefon</h4>
                    <p>+90 (216) 581 00 50</p>
                    
                    <h4 class="mt-3">📧 E-posta</h4>
                    <p>bilgi@pirireis.edu.tr</p>
                </div>

                <div class="card shadow border-0 overflow-hidden">
                    <iframe 
                        src="https://maps.google.com/maps?q=Piri+Reis+%C3%9Cniversitesi+Tuzla&t=&z=15&ie=UTF8&iwloc=&output=embed" 
                        width="100%" 
                        height="300" 
                        style="border:0;" 
                        allowfullscreen="" 
                        loading="lazy">
                    </iframe>
                </div>
            </div>
        </div>
    </div>

</asp:Content>
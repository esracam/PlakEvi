<%@ Page Title="Ürün Detayı" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Detay.aspx.cs" Inherits="PlakEvi.Detay" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div class="container mt-5">
        <div class="card shadow-lg border-0" style="overflow: hidden;">
            <div class="row g-0">
                <div class="col-md-5 d-flex align-items-center justify-content-center bg-light p-4">
                    <asp:Image ID="imgUrun" runat="server" CssClass="img-fluid rounded shadow-sm" style="max-height: 400px; border: 5px solid #fff;" />
                </div>
                
                <div class="col-md-7">
                    <div class="card-body p-5">
                        <span class="badge bg-secondary mb-3 fs-6">
                            <asp:Label ID="lblKategori" runat="server"></asp:Label>
                        </span>
                        
                        <h1 class="card-title fw-bold mb-3" style="color: #3e2723; font-family: 'Playfair Display', serif;">
                            <asp:Label ID="lblAd" runat="server"></asp:Label>
                        </h1>
                        
                        <h2 class="mb-4" style="color: #4e342e;">
                            <asp:Label ID="lblFiyat" runat="server" Font-Bold="true"></asp:Label> TL
                        </h2>

                        <p class="card-text text-muted mb-4 fs-5" style="line-height: 1.6;">
                            Bu eşsiz parça koleksiyonunuz için özenle seçildi. 
                            Retro dünyasının en nadide örneklerinden biri.
                            <br /><br />
                            <strong>Stok Durumu:</strong> <asp:Label ID="lblStok" runat="server"></asp:Label> adet.
                        </p>

                        <div class="d-grid gap-2 d-md-block">
                            <asp:Button ID="btnSepet" runat="server" Text="🛒 Sepete Ekle" CssClass="btn btn-primary btn-lg px-5 me-2" OnClick="btnSepet_Click" />
                            
                            <a href="Default.aspx" class="btn btn-outline-dark btn-lg">← Alışverişe Dön</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

</asp:Content>
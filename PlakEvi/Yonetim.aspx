<%@ Page Title="Yönetim Paneli" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Yonetim.aspx.cs" Inherits="PlakEvi.Yonetim" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* ÖZEL LATTE BUTON RENGİ */
        .btn-latte {
            background-color: #8d6e63; /* Sütlü Kahve Rengi */
            border-color: #8d6e63;
            color: white !important; /* Yazı kesinlikle beyaz */
        }
        .btn-latte:hover {
            background-color: #6d4c41; /* Üzerine gelince azıcık koyulaşsın */
            color: white !important;
        }

        /* SİL BUTONU İÇİN DAHA YUMUŞAK BİR KIRMIZI (KİREMİT RENGİ) */
        .btn-soft-danger {
            background-color: #c62828;
            border-color: #c62828;
            color: white !important;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div class="row">
        <div class="col-12 d-flex justify-content-between align-items-center mb-4 border-bottom pb-2">
            <h2 style="color: #3e2723;">Yönetim Paneli</h2>
            <asp:Label ID="lblKullanici" runat="server" CssClass="text-muted small"></asp:Label>
        </div>

        <div class="col-md-4">
            <div class="card shadow-sm mb-4 border-0">
                <div class="card-header text-white" style="background-color: #3e2723;">
                    <h5 class="m-0">Ürün İşlemleri</h5>
                </div>
                <div class="card-body">
                    <asp:Label ID="lblDurum" runat="server" CssClass="d-block mb-3 fw-bold"></asp:Label>

                    <asp:HiddenField ID="hfUrunID" runat="server" />

                    <div class="mb-2">
                        <label>Ürün Adı:</label>
                        <asp:TextBox ID="txtAd" runat="server" CssClass="form-control"></asp:TextBox>
                    </div>
                    
                    <div class="mb-2">
                        <label>Kategori:</label>
                        <asp:DropDownList ID="ddlKategori" runat="server" CssClass="form-select">
                            <asp:ListItem>Plak</asp:ListItem>
                            <asp:ListItem>Kaset</asp:ListItem>
                            <asp:ListItem>Cihaz</asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <div class="mb-2">
                        <label>Fiyat (TL):</label>
                        <asp:TextBox ID="txtFiyat" runat="server" CssClass="form-control" TextMode="Number"></asp:TextBox>
                    </div>

                    <div class="mb-2">
                        <label>Stok Adedi:</label>
                        <asp:TextBox ID="txtStok" runat="server" CssClass="form-control" TextMode="Number"></asp:TextBox>
                    </div>

                    <div class="mb-3">
                        <label>Resim Adı (örn: plak.jpg):</label>
                        <asp:TextBox ID="txtResim" runat="server" CssClass="form-control"></asp:TextBox>
                        <small class="text-muted" style="font-size: 0.8rem;">Dosya uzantısını (.jpg) unutmayın.</small>
                    </div>

                    <div class="d-grid gap-2">
                        <asp:Button ID="btnKaydet" runat="server" Text="💾 Kaydet" CssClass="btn btn-success" OnClick="btnKaydet_Click" />
                        <asp:Button ID="btnIptal" runat="server" Text="❌ Vazgeç" CssClass="btn btn-secondary" OnClick="btnIptal_Click" Visible="false" />
                    </div>
                </div>
            </div>
        </div>

        <div class="col-md-8">
            <div class="card shadow-sm mb-3 border-0">
                <div class="card-body p-2 bg-light rounded">
                    <div class="input-group">
                        <asp:TextBox ID="txtAra" runat="server" CssClass="form-control" placeholder="Ürün adı ara..."></asp:TextBox>
                        <asp:Button ID="btnAra" runat="server" Text="🔍 Ara" CssClass="btn btn-dark" OnClick="btnAra_Click" />
                        <asp:Button ID="btnHepsi" runat="server" Text="Tümü" CssClass="btn btn-outline-secondary" OnClick="btnHepsi_Click" />
                    </div>
                </div>
            </div>

            <div class="table-responsive shadow-sm">
                <asp:GridView ID="gridUrunler" runat="server" CssClass="table table-striped table-hover bg-white border mb-0"
                    AutoGenerateColumns="False" 
                    DataKeyNames="UrunID" 
                    OnRowDeleting="gridUrunler_RowDeleting"
                    OnSelectedIndexChanged="gridUrunler_SelectedIndexChanged"
                    EmptyDataText="Görüntülenecek ürün yok.">
                    
                    <Columns>
                        <asp:BoundField DataField="UrunID" HeaderText="ID" ReadOnly="True" />
                        
                        <asp:BoundField DataField="Resim" HeaderText="Dosya" ItemStyle-CssClass="text-muted small" />

                        <asp:BoundField DataField="UrunAdi" HeaderText="Ürün Adı" />
                        <asp:BoundField DataField="Kategori" HeaderText="Kategori" />
                        <asp:BoundField DataField="Fiyat" HeaderText="Fiyat" DataFormatString="{0:C}" />
                        <asp:BoundField DataField="Stok" HeaderText="Stok" />
                        
                        <%-- DÜZENLEME BUTONU: Emojisiz, Latte Rengi --%>
                        <asp:CommandField ShowSelectButton="True" SelectText="Düzenle" ControlStyle-CssClass="btn btn-latte btn-sm text-decoration-none" HeaderText="İşlem" />

                        <%-- SİLME BUTONU: Emojisiz, Yumuşak Kırmızı --%>
                        <asp:CommandField ShowDeleteButton="True" DeleteText="Sil" ControlStyle-CssClass="btn btn-soft-danger btn-sm text-decoration-none" HeaderText="" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

</asp:Content>
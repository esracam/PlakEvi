<%@ Page Title="Ana Sayfa" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="PlakEvi.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div class="text-center mb-5">
        <h1 class="display-4 fw-bold" style="color: #3e2723;">Nostaljinin Ritmini Yakala</h1>
        <p class="lead text-muted">Eşsiz plaklar, kasetler ve retro cihazlar burada sizi bekliyor.</p>
    </div>

    <div class="row">
        <asp:Repeater ID="rpUrunler" runat="server">
            <ItemTemplate>
                <div class="col-md-4 mb-4">
                    
                    <div class="card h-100 shadow-sm" style='<%# Convert.ToInt32(Eval("Stok")) <= 0 ? "opacity: 0.6; background-color: #fcfbf4;" : "" %>'>
                        
                        <img src='Resimler/<%# Eval("Resim") %>' class="card-img-top p-3" alt="Ürün Resmi" style="height: 250px; object-fit: contain;">
                        
                        <div class="card-body">
                            <h5 class="card-title" style="color: #3e2723; font-weight: bold;"><%# Eval("UrunAdi") %></h5>
                            
                            <span class="badge bg-secondary mb-2"><%# Eval("Kategori") %></span>

                            <%# Convert.ToInt32(Eval("Stok")) <= 0 
                                ? "<span class='badge bg-danger'>TÜKENDİ</span>" 
                                : "<span class='badge bg-success'>Stokta Var</span>" %>
                            
                            <h4 class="text-success mt-2"><%# Eval("Fiyat") %> TL</h4>
                        </div>
                        
                        <div class="card-footer bg-white border-top-0">
                            <a href='<%# Convert.ToInt32(Eval("Stok")) > 0 ? "Detay.aspx?id=" + Eval("UrunID") : "#" %>' 
                               class='<%# Convert.ToInt32(Eval("Stok")) > 0 ? "btn btn-outline-dark w-100" : "btn btn-secondary w-100 disabled" %>'>
                               
                               <%# Convert.ToInt32(Eval("Stok")) > 0 ? "İncele" : "Tükendi" %>
                            </a>
                        </div>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>

</asp:Content>
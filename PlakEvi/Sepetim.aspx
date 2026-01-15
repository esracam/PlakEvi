<%@ Page Title="Sepetim" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Sepetim.aspx.cs" Inherits="PlakEvi.Sepetim" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div class="container py-5">
        <h2 class="mb-4" style="color:#3e2723;">🛒 Alışveriş Sepetiniz</h2>
        
        <asp:Label ID="lblBosMesaj" runat="server" Visible="false" CssClass="alert alert-warning w-100 d-block">
            Sepetinizde ürün bulunmamaktadır. <a href="Default.aspx">Alışverişe Başla</a>
        </asp:Label>

        <asp:GridView ID="gridSepet" runat="server" AutoGenerateColumns="False" CssClass="table table-hover shadow-sm bg-white" 
            OnRowDeleting="gridSepet_RowDeleting" GridLines="None">
            <Columns>
                <%-- Ürün Resmi --%>
                <asp:ImageField DataImageUrlField="Resim" HeaderText="Ürün" ControlStyle-Width="80px" ControlStyle-Height="80px" ControlStyle-CssClass="rounded" />
                
                <%-- Ürün Adı --%>
                <asp:BoundField DataField="UrunAdi" HeaderText="Ürün Adı" HeaderStyle-CssClass="fw-bold" />
                
                <%-- Adet --%>
                <asp:BoundField DataField="Adet" HeaderText="Adet" />
                
                <%-- Fiyat --%>
                <asp:BoundField DataField="Fiyat" HeaderText="Birim Fiyat" DataFormatString="{0:C}" />
                
                <%-- Toplam --%>
                <asp:BoundField DataField="ToplamTutar" HeaderText="Toplam" DataFormatString="{0:C}" ItemStyle-CssClass="fw-bold text-success" />
                
                <%-- Sepetten Çıkar Butonu --%>
                <asp:CommandField ShowDeleteButton="True" DeleteText="❌ Kaldır" ControlStyle-CssClass="btn btn-sm btn-outline-danger border-0" />
            </Columns>
        </asp:GridView>

        <div class="row mt-4" id="divToplam" runat="server">
            <div class="col-md-6">
                <a href="Default.aspx" class="btn btn-outline-dark">← Alışverişe Devam Et</a>
            </div>
            <div class="col-md-6 text-end">
                <h4>Genel Toplam: <asp:Label ID="lblGenelToplam" runat="server" CssClass="text-success fw-bold"></asp:Label> TL</h4>
                <br />
                
                <asp:Button ID="btnTamamla" runat="server" Text="✅ Siparişi Tamamla" CssClass="btn btn-success btn-lg" OnClick="btnTamamla_Click" />
            </div>
        </div>
    </div>

</asp:Content>
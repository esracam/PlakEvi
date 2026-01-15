<%@ Page Title="Giriş Yap" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="PlakEvi.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="row justify-content-center mt-5">
        <div class="col-md-4">
            <div class="card shadow">
                <div class="card-header bg-dark text-white text-center">
                    <h4>Yönetici Girişi</h4>
                </div>
                <div class="card-body p-4">
                    <asp:Label ID="lblHata" runat="server" CssClass="text-danger fw-bold d-block mb-3 text-center"></asp:Label>

                    <div class="mb-3">
                        <label>Kullanıcı Adı</label>
                        <asp:TextBox ID="txtKullanici" runat="server" CssClass="form-control" placeholder="admin"></asp:TextBox>
                    </div>
                    <div class="mb-3">
                        <label>Şifre</label>
                        <asp:TextBox ID="txtSifre" runat="server" CssClass="form-control" TextMode="Password" placeholder="****"></asp:TextBox>
                    </div>
                    
                    <asp:Button ID="btnGiris" runat="server" Text="Giriş Yap" CssClass="btn btn-warning w-100" OnClick="btnGiris_Click" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>
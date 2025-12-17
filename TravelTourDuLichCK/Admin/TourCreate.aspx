<%@ Page Language="C#" AutoEventWireup="true"
    MasterPageFile="~/Site.master"
    CodeBehind="TourCreate.aspx.cs"
    Inherits="TravelTourDuLichCK.Admin.TourCreate" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">

<style>

    body {
        font-family: 'Poppins', sans-serif !important;
    }

    /* Container */
    .form-box {
        width: 540px;
        background: rgba(255,255,255,0.15);
        padding: 30px;
        border-radius: 18px;
        margin-top: 25px;
        backdrop-filter: blur(12px);
        box-shadow: 0 10px 30px rgba(0,0,0,0.25);
        border: 1px solid rgba(255,255,255,0.3);
        animation: fadeIn .4s ease;
        color: white;
    }

    /* Title */
    .title {
        font-size: 26px;
        font-weight: 700;
        margin-bottom: 15px;
        background: linear-gradient(90deg, #00ffe7, #00b7ff);
        -webkit-background-clip: text;
        color: transparent;
        text-shadow: 0 0 12px rgba(0,255,255,0.3);
    }

    /* Labels */
    .form-box label {
        font-weight: 600;
        margin-top: 12px;
        display: block;
        color: #eaffff;
        letter-spacing: 0.3px;
    }

    /* Inputs */
    .form-box input[type="text"],
    .form-box textarea {
        width: 100%;
        padding: 10px;
        margin-top: 5px;
        border-radius: 8px;
        border: 1px solid rgba(255,255,255,0.25);
        background: rgba(255,255,255,0.1);
        color: #eaffff;
        font-size: 15px;
        outline: none;
        transition: .2s;
    }
    .form-box input[type="text"]:focus,
    .form-box textarea:focus {
        border-color: #00eaff;
        box-shadow: 0 0 8px rgba(0,255,255,0.35);
    }

    /* Buttons */
    .btn {
        padding: 12px 22px;
        border-radius: 8px;
        border: none;
        cursor: pointer;
        font-weight: 600;
        font-size: 15px;
        margin-top: 15px;
        margin-right: 10px;
        transition: 0.25s;
    }

    .btn-save {
        background: linear-gradient(135deg, #00d0ff, #008cff);
        color: white;
        box-shadow: 0 4px 12px rgba(0,145,255,0.35);
    }
    .btn-save:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 16px rgba(0,175,255,0.45);
    }

    .btn-back {
        background: rgba(255,255,255,0.2);
        color: #eaffff;
        border: 1px solid rgba(255,255,255,0.35);
    }
    .btn-back:hover {
        background: rgba(255,255,255,0.3);
        transform: translateY(-2px);
    }

    /* Fade animation */
    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(10px); }
        to   { opacity: 1; transform: translateY(0); }
    }

</style>

</asp:Content>



<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="form-box">

        <h2 class="title">🆕 Thêm Tour Mới</h2>

        <label>Tiêu đề Tour</label>
        <asp:TextBox ID="txtTieuDe" runat="server"></asp:TextBox>

        <label>Mô tả ngắn</label>
        <asp:TextBox ID="txtMoTaNgan" runat="server"></asp:TextBox>

        <label>Mô tả chi tiết</label>
        <asp:TextBox ID="txtMoTaChiTiet" TextMode="MultiLine"
            Rows="6" runat="server"></asp:TextBox>

        <label>Giá cơ bản (VNĐ)</label>
        <asp:TextBox ID="txtGia" runat="server"></asp:TextBox>

        <br />

        <asp:Button ID="btnSave" CssClass="btn btn-save"
            Text="💾 Lưu Tour" runat="server"
            OnClick="btnSave_Click" />

        <asp:Button ID="btnBack" CssClass="btn btn-back"
            Text="↩ Quay lại" runat="server"
            OnClick="btnBack_Click" />

    </div>

</asp:Content>

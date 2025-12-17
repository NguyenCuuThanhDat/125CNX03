<%@ Page Language="C#" AutoEventWireup="true"
    MasterPageFile="~/Site.master"
    CodeBehind="TourEdit.aspx.cs"
    Inherits="TravelTourDuLichCK.Admin.TourEdit" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">

    <style>
        .form-box {
            background: #fff;
            padding: 25px;
            width: 500px;
            border-radius: 8px;
            margin-top: 20px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.15);
        }

        .form-box label {
            font-weight: bold;
            display: block;
            margin-top: 10px;
        }

        .form-box input[type="text"],
        .form-box textarea {
            width: 100%;
            padding: 8px;
            margin-top: 4px;
            border-radius: 4px;
            border: 1px solid #ccc;
        }

        .btn {
            padding: 10px 18px;
            border-radius: 4px;
            border: none;
            cursor: pointer;
            margin-right: 10px;
        }

        .btn-update { background:#27ae60; color:white; font-weight:bold; }
        .btn-back   { background:#7f8c8d; color:white; }
        .btn-update:hover { background:#1e8449; }
        .btn-back:hover   { background:#626e70; }
    </style>

</asp:Content>


<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="form-box">

        <h2>✏️ Sửa Tour</h2>

        <asp:HiddenField ID="hdfId" runat="server" />

        <label>Tiêu đề</label>
        <asp:TextBox ID="txtTieuDe" runat="server"></asp:TextBox>

        <label>Mô tả ngắn</label>
        <asp:TextBox ID="txtMoTaNgan" runat="server"></asp:TextBox>

        <label>Mô tả chi tiết</label>
        <asp:TextBox ID="txtMoTaChiTiet" TextMode="MultiLine" Rows="6"
            runat="server"></asp:TextBox>

        <label>Giá cơ bản</label>
        <asp:TextBox ID="txtGia" runat="server"></asp:TextBox>

        <label>Kích hoạt</label>
        <asp:CheckBox ID="chkActive" runat="server" />

        <br />

        <asp:Button ID="btnUpdate" CssClass="btn btn-update"
            Text="Cập nhật" runat="server"
            OnClick="btnUpdate_Click" />

        <asp:Button ID="btnBack" CssClass="btn btn-back"
            Text="Quay lại" runat="server"
            OnClick="btnBack_Click" />

    </div>

</asp:Content>

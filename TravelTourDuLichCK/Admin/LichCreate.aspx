<%@ Page Language="C#" AutoEventWireup="true"
    MasterPageFile="~/Site.master"
    CodeBehind="LichCreate.aspx.cs"
    Inherits="TravelTourDuLichCK.Admin.LichCreate" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">

    <style>
        body {
            font-family: 'Poppins', sans-serif !important;
        }

        /* Hộp form kiểu glass */
        .form-box {
            width: 450px;
            padding: 28px;
            margin-top: 25px;
            border-radius: 18px;

            background: rgba(255,255,255,0.08);
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);

            box-shadow: 0 8px 25px rgba(0,0,0,0.25);
            border: 1px solid rgba(255,255,255,0.15);
            color: #eaffff;
            animation: fadeIn .35s ease;
        }

        /* Tiêu đề đẹp */
        .form-title {
            font-size: 26px;
            font-weight: 700;
            background: linear-gradient(90deg, #00eaff, #00ffc6);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 20px;
            text-shadow: 0 0 12px rgba(0,255,255,0.35);
        }

        /* Label */
        .form-box label {
            font-weight: 600;
            display: block;
            margin-top: 10px;
            color: #c8ffff;
        }

        /* Input */
        .form-box input[type="text"],
        .form-box input[type="date"] {
            width: 100%;
            padding: 10px 12px;
            margin-top: 6px;
            margin-bottom: 18px;

            border-radius: 10px;
            border: 1px solid rgba(0,255,255,0.35);
            background: rgba(255,255,255,0.1);
            color: #eaffff;

            transition: .25s;
        }

        .form-box input:focus {
            outline: none;
            border-color: #00ffc6;
            box-shadow: 0 0 8px rgba(0,255,255,0.5);
        }

        /* Button cơ bản */
        .btn {
            padding: 12px 20px;
            border-radius: 10px;
            border: none;
            cursor: pointer;
            font-weight: 600;
            transition: .25s;
        }

        /* Nút lưu */
        .btn-save {
            background: linear-gradient(135deg, #00ffc6, #00c6ff);
            color: #00353f;
            box-shadow: 0 4px 15px rgba(0,255,255,0.45);
        }
        .btn-save:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 22px rgba(0,255,255,0.65);
        }

        /* Nút quay lại */
        .btn-back {
            background: rgba(255,255,255,0.15);
            color: #d8ffff;
            border: 1px solid rgba(255,255,255,0.2);
        }
        .btn-back:hover {
            background: rgba(255,255,255,0.25);
            transform: translateY(-2px);
        }

        /* Hiệu ứng fade */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }

    </style>

</asp:Content>


<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="form-box">

        <h2 class="form-title">🗓️ Thêm lịch khởi hành</h2>

        <asp:HiddenField ID="hdfTour" runat="server" />

        <label>Ngày khởi hành</label>
        <asp:TextBox ID="txtNgay" TextMode="Date" runat="server"></asp:TextBox>

        <label>Tổng số chỗ</label>
        <asp:TextBox ID="txtTong" runat="server"></asp:TextBox>

        <label>Giá mỗi người</label>
        <asp:TextBox ID="txtGia" runat="server"></asp:TextBox>

        <asp:Button ID="btnSave" CssClass="btn btn-save"
            Text="Lưu lịch" runat="server"
            OnClick="btnSave_Click" />

        <asp:Button ID="btnBack" CssClass="btn btn-back"
            Text="Quay lại" runat="server"
            OnClick="btnBack_Click" />

    </div>

</asp:Content>

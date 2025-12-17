<%@ Page Language="C#" AutoEventWireup="true"
    MasterPageFile="~/Site.master"
    CodeBehind="LichEdit.aspx.cs"
    Inherits="TravelTourDuLichCK.Admin.LichEdit" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">

    <style>

        /* Container */
        .form-box {
            background: #ffffff;
            padding: 28px;
            width: 480px;
            border-radius: 14px;
            margin-top: 25px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.12);
            border: 1px solid #e8e8e8;
            transition: 0.3s;
        }

        .form-box:hover {
            box-shadow: 0 10px 30px rgba(0,0,0,0.18);
        }

        /* Title */
        .form-box h2 {
            margin-top: 0;
            margin-bottom: 15px;
            background: linear-gradient(90deg, #00b4d8, #0077b6);
            -webkit-background-clip: text;
            color: transparent;
            font-weight: 700;
        }

        /* Labels */
        .form-box label {
            font-weight: 600;
            margin-top: 12px;
            display: block;
            color: #2c3e50;
        }

        /* Input */
        .form-box input[type="text"],
        .form-box input[type="date"] {
            width: 100%;
            padding: 10px 12px;
            margin-top: 4px;
            margin-bottom: 15px;
            border-radius: 6px;
            border: 1px solid #ccc;
            font-size: 15px;
            transition: border 0.2s;
        }

        .form-box input:focus {
            border-color: #00a8e8;
            outline: none;
            box-shadow: 0 0 6px rgba(0, 168, 232, 0.4);
        }

        /* Buttons */
        .btn {
            padding: 11px 20px;
            border: none;
            margin-right: 10px;
            border-radius: 6px;
            cursor: pointer;
            font-size: 15px;
            font-weight: 600;
        }

        .btn-update {
            background: linear-gradient(135deg, #06d6a0, #1b9c7c);
            color: white;
        }
        .btn-update:hover {
            background: linear-gradient(135deg, #04b985, #16856a);
        }

        .btn-back {
            background: #b0b2b5;
            color: white;
        }
        .btn-back:hover {
            background: #8f9295;
        }

    </style>

</asp:Content>


<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="form-box">

        <h2>📝 Sửa lịch khởi hành</h2>

        <asp:HiddenField ID="hdfId" runat="server" />

        <label>Ngày khởi hành</label>
        <asp:TextBox ID="txtNgay" TextMode="Date" runat="server"></asp:TextBox>

        <label>Tổng số chỗ</label>
        <asp:TextBox ID="txtTong" runat="server"></asp:TextBox>

        <label>Số chỗ trống</label>
        <asp:TextBox ID="txtTrong" runat="server"></asp:TextBox>

        <label>Giá mỗi người (đ)</label>
        <asp:TextBox ID="txtGia" runat="server"></asp:TextBox>

        <asp:Button ID="btnUpdate" CssClass="btn btn-update"
            Text="Cập nhật" runat="server" OnClick="btnUpdate_Click" />

        <asp:Button ID="btnBack" CssClass="btn btn-back"
            Text="Quay lại" runat="server" OnClick="btnBack_Click" />

    </div>

</asp:Content>

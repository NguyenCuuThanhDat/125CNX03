<%@ Page Language="C#" AutoEventWireup="true"
    MasterPageFile="~/Site.master"
    CodeBehind="BookingCreate.aspx.cs"
    Inherits="TravelTourDuLichCK.Customer.BookingCreate" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">

    <style>

        body {
            font-family: 'Poppins', sans-serif !important;
            color: #2c3e50;
        }

        /* MAIN BOX */
        .box {
            background: #ffffff;
            padding: 30px;
            width: 520px;
            border-radius: 18px;
            margin-top: 25px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.12);
            border: 1px solid #ececec;
            animation: fadeIn 0.3s ease;
        }

        /* TITLE */
        h2 {
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 15px;
            background: linear-gradient(90deg, #007bff, #00d4ff);
            -webkit-background-clip: text;
            color: transparent;
            text-shadow: 0 0 12px rgba(0, 160, 255, 0.25);
        }

        .info-label {
            font-size: 16px;
            margin-bottom: 8px;
            color: #34495e;
        }

        .info-value {
            font-weight: 600;
            color: #0077b6;
        }

        /* TEXTBOX */
        .box input[type="text"] {
            width: 140px;
            padding: 10px;
            border-radius: 8px;
            border: 1px solid #b5d3e7;
            margin-top: 4px;
            font-size: 15px;
            transition: 0.25s ease;
            outline: none;
        }
        .box input[type="text"]:focus {
            border-color: #0099ff;
            box-shadow: 0 0 6px rgba(0,150,255,0.35);
        }

        /* BUTTON */
        .btn-book {
            margin-top: 10px;
            padding: 12px 20px;
            border-radius: 10px;
            font-size: 16px;
            font-weight: 600;
            background: linear-gradient(135deg, #00e38c, #00b474);
            color: white;
            border: none;
            cursor: pointer;
            transition: 0.25s ease;
            box-shadow: 0 5px 14px rgba(0,255,200,0.35);
        }
        .btn-book:hover {
            background: linear-gradient(135deg, #00c777, #009c61);
            box-shadow: 0 6px 18px rgba(0,255,180,0.45);
            transform: scale(1.04);
        }

        /* MESSAGE */
        #lblMessage {
            font-size: 15px;
            font-weight: 600;
            margin-top: 10px;
        }

        /* ANIMATION */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }

    </style>

</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="box">

        <h2>🧾 ĐẶT TOUR</h2>

        <asp:HiddenField ID="hdfLich" runat="server" />

        <p class="info-label">
            <b>Tour:</b>
            <span class="info-value"><asp:Label ID="lblTour" runat="server"></asp:Label></span>
        </p>

        <p class="info-label">
            <b>Ngày khởi hành:</b>
            <span class="info-value"><asp:Label ID="lblNgay" runat="server"></asp:Label></span>
        </p>

        <p class="info-label">
            <b>Giá mỗi người:</b>
            <span class="info-value"><asp:Label ID="lblGia" runat="server"></asp:Label></span>
        </p>

        <p class="info-label">
            <b>Số chỗ trống:</b>
            <span class="info-value"><asp:Label ID="lblTrong" runat="server"></asp:Label></span>
        </p>

        <hr />

        <label class="info-label">Số người muốn đặt:</label>
        <asp:TextBox ID="txtSoNguoi" runat="server"></asp:TextBox>

        <br /><br />

        <asp:Button ID="btnDat" CssClass="btn-book"
            Text="Đặt tour ngay ✈"
            runat="server"
            OnClick="btnDat_Click" />

        <br /><br />

        <asp:Label ID="lblMessage" ForeColor="Red" runat="server"></asp:Label>

    </div>

</asp:Content>

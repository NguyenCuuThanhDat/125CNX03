<%@ Page Language="C#" AutoEventWireup="true"
    MasterPageFile="~/Site.master"
    CodeBehind="PaymentCustomer.aspx.cs"
    Inherits="TravelTourDuLichCK.Customer.PaymentCustomer" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">

    <style>

        body {
            font-family: 'Poppins', sans-serif !important;
            color: #2c3e50;
        }

        /* MAIN BOX */
        .pay-box {
            width: 520px;
            background: #ffffff;
            padding: 30px;
            border-radius: 20px;
            margin-top: 30px;
            box-shadow: 0 12px 35px rgba(0,0,0,0.12);
            border: 1px solid #ececec;
            animation: fadeIn 0.35s ease;
        }

        .title-payment {
            font-size: 28px;
            font-weight: 700;
            background: linear-gradient(90deg, #007bff, #00e0ff);
            -webkit-background-clip: text;
            color: transparent;
            margin-bottom: 20px;
            text-shadow: 0 0 10px rgba(0,180,255,0.25);
        }

        /* INFO TEXT */
        .info-row {
            font-size: 16px;
            margin-bottom: 10px;
        }

        .info-label {
            font-weight: 600;
            display: inline-block;
            width: 140px;
            color: #34495e;
        }

        .info-value {
            font-weight: 600;
            color: #0077b6;
        }

        hr {
            margin: 25px 0;
            border-top: 1px solid #e1e1e1;
        }

        /* FORM INPUT */
        .input-box {
            width: 100%;
            margin-bottom: 18px;
        }

        .pay-input,
        .pay-select {
            width: 100%;
            padding: 12px;
            border-radius: 10px;
            border: 1px solid #b5d3e7;
            font-size: 15px;
            transition: 0.25s ease;
            outline: none;
        }

        .pay-input:focus,
        .pay-select:focus {
            border-color: #0099ff;
            box-shadow: 0 0 8px rgba(0,150,255,0.3);
        }

        /* BUTTON */
        .btn-pay {
            width: 100%;
            padding: 14px;
            border-radius: 12px;
            font-size: 17px;
            font-weight: 600;
            background: linear-gradient(135deg, #00e38c, #00b474);
            color: #fff;
            border: none;
            cursor: pointer;
            transition: 0.25s;
            box-shadow: 0 5px 14px rgba(0,255,200,0.35);
        }

        .btn-pay:hover {
            background: linear-gradient(135deg, #00ca79, #009c61);
            transform: scale(1.03);
            box-shadow: 0 6px 18px rgba(0,255,180,0.45);
        }

        /* MESSAGE */
        #lblMessage {
            font-size: 15px;
            font-weight: 600;
            color: #d63031 !important;
            margin-top: 12px;
        }

        /* ANIMATION */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(15px); }
            to { opacity: 1; transform: translateY(0); }
        }

    </style>

</asp:Content>


<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="pay-box">

        <h2 class="title-payment">💳 Thanh toán đơn đặt tour</h2>

        <asp:HiddenField ID="hdfMaDatTour" runat="server" />

        <!-- TOUR INFO -->
        <div class="info-row">
            <span class="info-label">Tour:</span>
            <span class="info-value"><asp:Label ID="lblTour" runat="server"></asp:Label></span>
        </div>

        <div class="info-row">
            <span class="info-label">Khởi hành:</span>
            <span class="info-value"><asp:Label ID="lblNgay" runat="server"></asp:Label></span>
        </div>

        <div class="info-row">
            <span class="info-label">Số người:</span>
            <span class="info-value"><asp:Label ID="lblSoNguoi" runat="server"></asp:Label></span>
        </div>

        <div class="info-row">
            <span class="info-label">Tổng tiền:</span>
            <span class="info-value"><asp:Label ID="lblTongTien" runat="server"></asp:Label></span>
        </div>

        <div class="info-row">
            <span class="info-label">Trạng thái:</span>
            <span class="info-value"><asp:Label ID="lblTrangThai" runat="server"></asp:Label></span>
        </div>

        <hr />

        <!-- PAYMENT FORM -->
        <h3 style="margin-bottom:10px; font-weight:700;">Thông tin thanh toán</h3>

        <div class="input-box">
            <label>Hình thức thanh toán</label>
            <asp:DropDownList ID="ddlHinhThuc" CssClass="pay-select" runat="server">
                <asp:ListItem Text="Tiền mặt" Value="Cash"></asp:ListItem>
                <asp:ListItem Text="Chuyển khoản" Value="Bank"></asp:ListItem>
            </asp:DropDownList>
        </div>

        <div class="input-box">
            <label>Số tiền thanh toán</label>
            <asp:TextBox ID="txtSoTien" CssClass="pay-input" runat="server"></asp:TextBox>
        </div>

        <asp:Button ID="btnPay" Text="Thanh toán ngay" CssClass="btn-pay"
            runat="server" OnClick="btnPay_Click" />

        <asp:Label ID="lblMessage" runat="server"></asp:Label>

    </div>

</asp:Content>

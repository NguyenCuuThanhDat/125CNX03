<%@ Page Language="C#" AutoEventWireup="true"
    MasterPageFile="~/Site.master"
    CodeBehind="ExportXML.aspx.cs"
    Inherits="TravelTourDuLichCK.Admin.ExportXML" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">

    <style>

        /* Container căn giữa */
        .center-container {
            display: flex;
            justify-content: center;
            align-items: flex-start;
            padding-top: 40px;
        }

        /* Card chính */
        .xml-panel {
            width: 520px;
            padding: 35px;
            border-radius: 20px;
            background: rgba(255,255,255,0.10);
            backdrop-filter: blur(10px);
            box-shadow: 0 10px 30px rgba(0,0,0,0.25);
            color: #eaffff;
        }

        /* Tiêu đề */
        .panel-title {
            font-size: 30px;
            font-weight: 700;
            text-align: center;
            margin-bottom: 25px;
            background: linear-gradient(90deg, #4ef3ff, #22e0ff, #00ffa6);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            text-shadow: 0 0 15px rgba(0,255,255,0.4);
        }

        /* Nhóm nút */
        .group-title {
            margin-top: 20px;
            margin-bottom: 10px;
            font-size: 17px;
            font-weight: bold;
            color: #b6ffff;
            text-shadow: 0 0 5px #00eaff;
        }

        /* Button */
        .xml-btn {
            width: 100%;
            padding: 12px;
            font-size: 15px;
            margin-bottom: 12px;
            border-radius: 8px;
            border: none;
            cursor: pointer;
            font-weight: bold;
            color: #07343c;
            background: linear-gradient(135deg, #71f7ff, #27e0ff);
            transition: 0.25s;
            text-shadow: 0 0 4px rgba(255,255,255,0.4);
        }

        .xml-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 0 15px rgba(0,255,255,0.6);
        }

        /* Label message */
        #lblMsg {
            display: block;
            margin-top: 20px;
            font-size: 16px;
            font-weight: bold;
            color: #7affc1 !important;
            text-align: center;
            text-shadow: 0 0 6px rgba(0,255,170,0.5);
        }

    </style>

</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="center-container">

        <div class="xml-panel">

            <div class="panel-title">📤 Xuất dữ liệu XML</div>

            <!-- Nhóm 1 -->
            <div class="group-title">📁 Xuất thông tin danh mục</div>

            <asp:Button ID="btnTour"
                runat="server"
                CssClass="xml-btn"
                Text="🌍 Xuất danh sách Tour"
                OnClick="btnTour_Click" />

            <asp:Button ID="btnLich"
                runat="server"
                CssClass="xml-btn"
                Text="📅 Xuất Lịch khởi hành"
                OnClick="btnLich_Click" />

            <!-- Nhóm 2 -->
            <div class="group-title">📝 Xuất dữ liệu giao dịch</div>

            <asp:Button ID="btnBooking"
                runat="server"
                CssClass="xml-btn"
                Text="🧾 Xuất Đặt Tour"
                OnClick="btnBooking_Click" />

            <asp:Label ID="lblMsg" runat="server"></asp:Label>

        </div>

    </div>

</asp:Content>

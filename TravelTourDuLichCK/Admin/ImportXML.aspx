<%@ Page Language="C#" AutoEventWireup="true"
    MasterPageFile="~/Site.master"
    CodeBehind="ImportXML.aspx.cs"
    Inherits="TravelTourDuLichCK.Admin.ImportXML" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">

    <style>

        /* Container căn giữa toàn bộ */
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
            background: rgba(255,255,255,0.08);
            backdrop-filter: blur(12px);
            box-shadow: 0 8px 30px rgba(0,0,0,0.25);
            color: #eaffff;
        }

        /* Tiêu đề */
        .panel-title {
            font-size: 30px;
            font-weight: 700;
            text-align: center;
            margin-bottom: 25px;
            background: linear-gradient(90deg, #00eaff, #00ffc6);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            text-shadow: 0 0 10px rgba(0,255,255,0.4);
        }

        /* Nhóm dữ liệu */
        .group-title {
            margin-top: 20px;
            font-size: 17px;
            font-weight: bold;
            color: #b9ffff;
            text-shadow: 0 0 5px #00eaff;
        }

        /* Label */
        label {
            margin-top: 8px;
            display: block;
            font-weight: bold;
            color: #d9ffff;
        }

        /* Nút submit */
        .xml-btn {
            width: 100%;
            padding: 12px;
            margin-top: 12px;
            background: linear-gradient(135deg, #00ffc6, #00e0ff);
            border: none;
            border-radius: 8px;
            color: #00353f;
            font-weight: bold;
            cursor: pointer;
            font-size: 15px;
            transition: 0.25s;
            text-shadow: 0 0 4px rgba(255,255,255,0.4);
        }

        .xml-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 0 15px rgba(0,255,255,0.65);
        }

        /* Thông báo */
        #lblMessage {
            display:block;
            margin-top:20px;
            text-align:center;
            font-weight:bold;
            color:#7affc1 !important;
            text-shadow:0 0 6px rgba(0,255,170,0.5);
        }

    </style>

</asp:Content>


<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="center-container">

        <div class="xml-panel">

            <div class="panel-title">📥 Nhập dữ liệu XML</div>

            <!-- Nhóm 1: Tour -->
            <div class="group-title">🏝️ Import Tour</div>

            <label>Chọn file XML Tour:</label>
            <asp:FileUpload ID="fileTour" runat="server" />

            <asp:Button ID="btnImportTour"
                runat="server"
                CssClass="xml-btn"
                Text="📦 Nhập Tour từ XML"
                OnClick="btnImportTour_Click" />

            <!-- Nhóm 2: Lịch Tour -->
            <div class="group-title">📅 Import Lịch Tour</div>

            <label>Chọn file XML Lịch Tour:</label>
            <asp:FileUpload ID="fileLich" runat="server" />

            <asp:Button ID="btnImportLich"
                runat="server"
                CssClass="xml-btn"
                Text="🗓️ Nhập Lịch Tour từ XML"
                OnClick="btnImportLich_Click" />

            <!-- Nhóm 3: Booking -->
            <div class="group-title">🧾 Import Đặt Tour</div>

            <label>Chọn file XML Booking:</label>
            <asp:FileUpload ID="fileBooking" runat="server" />

            <asp:Button ID="btnImportBooking"
                runat="server"
                CssClass="xml-btn"
                Text="🧳 Nhập Booking từ XML"
                OnClick="btnImportBooking_Click" />

            <asp:Label ID="lblMessage" runat="server"></asp:Label>

        </div>

    </div>

</asp:Content>

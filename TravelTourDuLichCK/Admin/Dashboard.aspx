<%@ Page Language="C#" AutoEventWireup="true"
    MasterPageFile="~/Site.master"
    CodeBehind="Dashboard.aspx.cs"
    Inherits="TravelTourDuLichCK.Admin.Dashboard" %>

<%@ Register Assembly="System.Web.DataVisualization"
    Namespace="System.Web.UI.DataVisualization.Charting"
    TagPrefix="asp" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">

    <!-- STYLE MỚI CHO DASHBOARD -->
    <style>
        .dashboard-title {
            color: #e0faff;
            font-weight: 600;
            margin-bottom: 25px;
            text-shadow: 0 0 10px rgba(0,255,255,0.4);
        }

        /* CARD THỐNG KÊ */
        .stat-card {
            background: rgba(255,255,255,0.08);
            border-radius: 16px;
            padding: 25px;
            width: 260px;
            backdrop-filter: blur(10px);
            box-shadow: 0 0 18px rgba(0,255,255,0.15);
            margin-right: 25px;
            display: inline-block;
            color: #eaffff;
            transition: all .2s ease;
        }

        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 0 25px rgba(0,255,255,0.35);
        }

        .stat-title {
            font-size: 16px;
            font-weight: 500;
            opacity: .85;
        }

        .stat-value {
            font-size: 32px;
            font-weight: 700;
            color: #00ffe7;
            margin-top: 8px;
            text-shadow: 0 0 8px rgba(0,255,255,0.4);
        }

        /* CARD CHỨA GRID & CHART */
        .card-box {
            background: rgba(255,255,255,0.07);
            padding: 25px;
            border-radius: 16px;
            margin-top: 35px;
            box-shadow: 0 0 18px rgba(0,0,0,0.25);
            backdrop-filter: blur(8px);
            color: white;
        }

        /* GRIDVIEW */
        .dashboard-grid {
            width: 100%;
            color: #eaffff;
            border-collapse: collapse;
        }

        .dashboard-grid th {
            padding: 12px;
            background: rgba(0, 255, 255, 0.15);
            border-bottom: 2px solid rgba(0,255,255,0.4);
            font-weight: 600;
        }

        .dashboard-grid td {
            padding: 10px;
            border-bottom: 1px solid rgba(255,255,255,0.1);
        }

        /* Heading nhỏ */
        .section-title {
            font-size: 22px;
            font-weight: 600;
            color: #aefcff;
            margin-bottom: 15px;
            text-shadow: 0 0 10px rgba(0,255,255,0.3);
        }
    </style>

</asp:Content>



<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <h1 class="dashboard-title">📊 Dashboard Quản Trị</h1>

    <!-- 4 CARD THỐNG KÊ -->
    <div class="stat-card">
        <div class="stat-title">Tổng số Tour</div>
        <div class="stat-value"><asp:Label ID="lblTour" runat="server" /></div>
    </div>

    <div class="stat-card">
        <div class="stat-title">Lịch khởi hành</div>
        <div class="stat-value"><asp:Label ID="lblLich" runat="server" /></div>
    </div>

    <div class="stat-card">
        <div class="stat-title">Đơn đặt Tour</div>
        <div class="stat-value"><asp:Label ID="lblBooking" runat="server" /></div>
    </div>

    <div class="stat-card">
        <div class="stat-title">Tổng doanh thu</div>
        <div class="stat-value"><asp:Label ID="lblRevenue" runat="server" /> đ</div>
    </div>



    <!-- TOP TOUR -->
    <div class="card-box">
        <h2 class="section-title">🔥 Top 5 Tour bán chạy nhất</h2>

        <asp:GridView ID="gvTop" runat="server" AutoGenerateColumns="False" CssClass="dashboard-grid">
            <Columns>
                <asp:BoundField DataField="TieuDe" HeaderText="Tour" />
                <asp:BoundField DataField="SoLuong" HeaderText="Số khách" />
                <asp:BoundField DataField="TongTien" HeaderText="Doanh thu" DataFormatString="{0:N0} đ" />
            </Columns>
        </asp:GridView>
    </div>



    <!-- CHART -->
    <div class="card-box">
        <h2 class="section-title">📈 Đơn đặt Tour theo tháng</h2>

        <asp:Chart 
    ID="chartBookingMonth" 
    runat="server"
    Width="1000px"
    Height="400px"
    EnableViewState="true">

            <Series>
                <asp:Series 
    Name="BookingMonth" 
    ChartType="Line"
    BorderWidth="3"
    Color="#00FFF2"
    ChartArea="Area1">
</asp:Series>

            </Series>
            <ChartAreas>
                <asp:ChartArea Name="Area1" BackColor="Transparent">
                    <AxisX LineColor="#00FFE6" LabelStyle-ForeColor="#eaffff"></AxisX>
                    <AxisY LineColor="#00FFE6" LabelStyle-ForeColor="#eaffff"></AxisY>
                </asp:ChartArea>
            </ChartAreas>
        </asp:Chart>
    </div>

</asp:Content>

<%@ Page Language="C#" AutoEventWireup="true"
    MasterPageFile="~/Site.master"
    CodeBehind="Report.aspx.cs"
    Inherits="TravelTourDuLichCK.Admin.Report" %>

<%@ Register Assembly="System.Web.DataVisualization"
    Namespace="System.Web.UI.DataVisualization.Charting"
    TagPrefix="asp" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <style>
        .section-title {
            margin-top: 25px;
            font-size: 20px;
            font-weight: bold;
        }
        .chart-box {
            margin-top: 15px;
            padding: 15px;
            background: #fff;
            border-radius: 8px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
            width: fit-content;
        }
    </style>
</asp:Content>


<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <h2>📊 Báo cáo thống kê hệ thống du lịch</h2>

    <!-- Doanh thu theo tháng -->
    <div class="section-title">1️⃣ Doanh thu theo tháng</div>
    <div class="chart-box">
        <asp:Chart ID="chartRevenue" runat="server" Width="700px" Height="350px">
            <Series>
                <asp:Series Name="Revenue" ChartType="Column"></asp:Series>
            </Series>
            <ChartAreas>
                <asp:ChartArea Name="ChartArea1"></asp:ChartArea>
            </ChartAreas>
        </asp:Chart>
    </div>

    <hr />

    <!-- Số lượt đặt theo tour -->
    <div class="section-title">2️⃣ Số lượt đặt theo tour</div>
    <div class="chart-box">
        <asp:Chart ID="chartBooking" runat="server" Width="700px" Height="350px">
            <Series>
                <asp:Series Name="Booking" ChartType="Bar"></asp:Series>
            </Series>
            <ChartAreas>
                <asp:ChartArea Name="ChartArea2"></asp:ChartArea>
            </ChartAreas>
        </asp:Chart>
    </div>

    <hr />

    <!-- Top 5 tour bán chạy -->
    <div class="section-title">3️⃣ Top 5 tour bán chạy nhất</div>
    <div class="chart-box">
        <asp:Chart ID="chartTop" runat="server" Width="700px" Height="350px">
            <Series>
                <asp:Series Name="TopTour" ChartType="Pie"></asp:Series>
            </Series>
            <ChartAreas>
                <asp:ChartArea Name="ChartArea3"></asp:ChartArea>
            </ChartAreas>
        </asp:Chart>
    </div>

</asp:Content>

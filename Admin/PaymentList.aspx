<%@ Page Language="C#" AutoEventWireup="true"
    MasterPageFile="~/Site.master"
    CodeBehind="PaymentList.aspx.cs"
    Inherits="TravelTourDuLichCK.Admin.PaymentList" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <style>
        .table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        .table th, .table td {
            padding: 10px;
            border: 1px solid #ccc;
        }
        .table th {
            background: #eaeaea;
        }
    </style>
</asp:Content>


<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <h2>💰 Danh sách thanh toán</h2>

    <asp:GridView ID="gvPayment" runat="server"
        AutoGenerateColumns="False" CssClass="table">

        <Columns>

            <asp:BoundField DataField="MaThanhToan" HeaderText="Mã" />

            <asp:BoundField DataField="MaDatTour" HeaderText="Mã đặt tour" />

            <asp:BoundField DataField="SoTien" HeaderText="Số tiền"
                DataFormatString="{0:N0} đ" />

            <asp:BoundField DataField="HinhThucThanhToan" HeaderText="Hình thức" />

            <asp:BoundField DataField="NgayThanhToan" HeaderText="Ngày"
                DataFormatString="{0:dd/MM/yyyy HH:mm}" />

            <asp:BoundField DataField="TrangThai" HeaderText="Trạng thái" />

        </Columns>

    </asp:GridView>

</asp:Content>

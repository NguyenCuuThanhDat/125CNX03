<%@ Page Language="C#" AutoEventWireup="true"
    MasterPageFile="~/Site.master"
    CodeBehind="BookingDetail.aspx.cs"
    Inherits="TravelTourDuLichCK.Admin.BookingDetail" %>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Chi tiết đơn đặt tour</h2>

    <p><b>Tour:</b> <asp:Label ID="lblTour" runat="server"></asp:Label></p>
    <p><b>Ngày khởi hành:</b> <asp:Label ID="lblNgay" runat="server"></asp:Label></p>
    <p><b>Số người:</b> <asp:Label ID="lblSoNguoi" runat="server"></asp:Label></p>
    <p><b>Tổng tiền:</b> <asp:Label ID="lblTien" runat="server"></asp:Label></p>
    <p><b>Trạng thái:</b> <asp:Label ID="lblTrangThai" runat="server"></asp:Label></p>

    <br />
    <asp:Button ID="btnBack" runat="server" Text="Quay lại" OnClick="btnBack_Click" />
</asp:Content>

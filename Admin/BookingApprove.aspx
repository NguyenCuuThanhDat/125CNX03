<%@ Page Language="C#" AutoEventWireup="true"
    MasterPageFile="~/Site.master"
    CodeBehind="BookingApprove.aspx.cs"
    Inherits="TravelTourDuLichCK.Admin.BookingApprove" %>

<asp:Content ID="MainContent" runat="server" ContentPlaceHolderID="MainContent">

    <h2>Duyệt đơn đặt tour</h2>

    <p>Bạn có chắc muốn duyệt đơn đặt tour này?</p>

    <asp:Button ID="btnApprove" runat="server" Text="Duyệt" OnClick="btnApprove_Click" CssClass="btn" />
    <asp:Button ID="btnBack" runat="server" Text="Quay lại" OnClick="btnBack_Click" />

</asp:Content>

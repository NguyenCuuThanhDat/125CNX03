<%@ Page Language="C#" AutoEventWireup="true"
    MasterPageFile="~/Site.master"
    CodeBehind="BookingCancel.aspx.cs"
    Inherits="TravelTourDuLichCK.Admin.BookingCancel" %>

<asp:Content ID="MainContent" runat="server" ContentPlaceHolderID="MainContent">

    <h2>Hủy đơn đặt tour</h2>

    <p>Bạn có chắc muốn hủy đơn này?</p>

    <asp:Button ID="btnCancel" runat="server" Text="Hủy đơn" OnClick="btnCancel_Click" CssClass="btn" />
    <asp:Button ID="btnBack" runat="server" Text="Quay lại" OnClick="btnBack_Click" />

</asp:Content>

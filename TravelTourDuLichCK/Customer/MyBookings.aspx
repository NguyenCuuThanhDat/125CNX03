<%@ Page Language="C#" AutoEventWireup="true"
    MasterPageFile="~/Site.master"
    CodeBehind="MyBookings.aspx.cs"
    Inherits="TravelTourDuLichCK.Customer.MyBookings" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <style>
        .table-box {
            background: #fff;
            padding: 18px;
            border-radius: 8px;
            margin-top: 15px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.15);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        th {
            background: #f2f2f2;
            padding: 10px;
            border-bottom: 1px solid #ddd;
            font-weight: bold;
            text-align: left;
        }

        td {
            padding: 8px;
            border-bottom: 1px solid #eee;
        }

        h2 {
            margin-bottom: 10px;
        }

        a.pay-btn {
            color: #0066cc;
            font-weight: bold;
        }
        a.pay-btn:hover {
            text-decoration: underline;
        }
    </style>
</asp:Content>



<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <h2>🧾 Danh sách Tour đã đặt</h2>

    <div class="table-box">

        <asp:GridView ID="gvBooking" runat="server"
            AutoGenerateColumns="False"
            CssClass="table">

            <Columns>

                <asp:BoundField DataField="TenTour" HeaderText="Tour" />

                <asp:BoundField DataField="NgayKhoiHanh"
                    HeaderText="Ngày"
                    DataFormatString="{0:dd/MM/yyyy}" />

                <asp:BoundField DataField="SoNguoi" HeaderText="Số người" />

                <asp:BoundField DataField="TongTien"
                    HeaderText="Tổng tiền"
                    DataFormatString="{0:N0} đ" />

                <asp:BoundField DataField="TrangThai" HeaderText="Trạng thái" />

                <asp:TemplateField HeaderText="Thanh toán">
                    <ItemTemplate>

                        <asp:HyperLink 
                            ID="lnkPay"
                            runat="server"
                            CssClass="pay-btn"
                            Text="💳 Thanh toán"
                            NavigateUrl='<%# "~/Customer/PaymentCustomer.aspx?id=" + Eval("MaDatTour") %>'
                            Visible='<%# Eval("TrangThai").ToString().Trim().ToLower() == "pending" %>' />

                        <asp:Label 
                            ID="lblNoPay"
                            runat="server"
                            Text="Đã thanh toán"
                            ForeColor="#888"
                            Visible='<%# Eval("TrangThai").ToString().Trim().ToLower() != "pending" %>' />

                    </ItemTemplate>
                </asp:TemplateField>

            </Columns>

        </asp:GridView>

    </div>

</asp:Content>

<%@ Page Language="C#" AutoEventWireup="true"
    MasterPageFile="~/Site.master"
    CodeBehind="BookingList.aspx.cs"
    Inherits="TravelTourDuLichCK.Admin.BookingList" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">

    <style>
        .page-title {
            font-size: 28px;
            font-weight: 600;
            color: #aefcff;
            margin-bottom: 25px;
            text-shadow: 0 0 8px rgba(0,255,255,0.4);
        }

        .card-box {
            background: rgba(255,255,255,0.07);
            padding: 25px;
            border-radius: 16px;
            box-shadow: 0 0 20px rgba(0,0,0,0.25);
            backdrop-filter: blur(8px);
            color: white;
        }

        .gridview-table {
            width: 100%;
            border-collapse: collapse;
            color: #eaffff;
            font-size: 15px;
        }

        .gridview-table th {
            padding: 12px;
            background: rgba(0, 255, 255, 0.16);
            border-bottom: 2px solid rgba(0,255,255,0.4);
            font-weight: 600;
            text-align: left;
        }

        .gridview-table td {
            padding: 10px;
            border-bottom: 1px solid rgba(255,255,255,0.08);
        }

        .action-btn {
            padding: 5px 10px;
            border-radius: 6px;
            text-decoration: none;
            margin-right: 6px;
            font-weight: 600;
            font-size: 13px;
        }

        .view-btn {
            background: #00eaff33;
            color: #00eaff;
            border: 1px solid #00eaff99;
        }

        .approve-btn {
            background: #28a74533;
            color: #5CFF8A;
            border: 1px solid #28a74588;
        }

        .cancel-btn {
            background: #ff4d4d33;
            color: #ff6b6b;
            border: 1px solid #ff4d4d88;
        }

        .action-btn:hover {
            opacity: .8;
            transform: translateY(-2px);
            transition: all .2s;
        }
    </style>

</asp:Content>


<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <h2 class="page-title">📄 Danh sách đặt tour</h2>

    <div class="card-box">

        <asp:GridView ID="gvBooking" AutoGenerateColumns="False" runat="server"
            CssClass="gridview-table" GridLines="None">

            <Columns>

                <asp:BoundField DataField="MaDatTour" HeaderText="Mã đặt" />
                <asp:BoundField DataField="TenTour" HeaderText="Tour" />
                <asp:BoundField DataField="NgayKhoiHanh" HeaderText="Khởi hành" />
                <asp:BoundField DataField="SoNguoi" HeaderText="Số người" />
                <asp:BoundField DataField="TongTien" HeaderText="Tổng tiền" DataFormatString="{0:N0} đ" />
                <asp:BoundField DataField="TrangThai" HeaderText="Trạng thái" />

                <asp:TemplateField HeaderText="Hành động">
                    <ItemTemplate>

                        <a class="action-btn view-btn"
                           href='<%# ResolveUrl("~/Admin/BookingDetail.aspx?id=" + Eval("MaDatTour")) %>'>
                            Xem
                        </a>

                        <a class="action-btn approve-btn"
                           href='<%# ResolveUrl("~/Admin/BookingApprove.aspx?id=" + Eval("MaDatTour")) %>'>
                            Duyệt
                        </a>

                        <a class="action-btn cancel-btn"
                           href='<%# ResolveUrl("~/Admin/BookingCancel.aspx?id=" + Eval("MaDatTour")) %>'>
                            Hủy
                        </a>

                    </ItemTemplate>
                </asp:TemplateField>

            </Columns>
        </asp:GridView>

    </div>

</asp:Content>

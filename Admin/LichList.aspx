<%@ Page Language="C#" AutoEventWireup="true"
    MasterPageFile="~/Site.master"
    CodeBehind="LichList.aspx.cs"
    Inherits="TravelTourDuLichCK.Admin.LichList" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">

    <style>

        /* Tiêu đề đẹp hơn */
        h2 {
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 20px;
            background: linear-gradient(90deg, #00eaff, #00ffc6);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            text-shadow: 0 0 12px rgba(0,255,255,0.4);
        }

        /* Nút thêm */
        .btn-add {
            padding: 12px 20px;
            font-size: 15px;
            font-weight: 600;
            border-radius: 10px;
            border: none;
            background: linear-gradient(135deg, #00ffc6, #00c6ff);
            color: #00353f;
            cursor: pointer;
            transition: .25s;
            margin-bottom: 15px;
            box-shadow: 0 4px 12px rgba(0,255,255,0.45);
        }

        .btn-add:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(0,255,255,0.65);
        }

        /* Table wrapper kiểu glass */
        .table-wrapper {
            background: rgba(255,255,255,0.08);
            padding: 20px;
            border-radius: 16px;
            backdrop-filter: blur(12px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.25);
            margin-top: 10px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            color: #eaffff;
        }

        th {
            padding: 12px;
            background: rgba(0,255,255,0.15);
            border-bottom: 1px solid rgba(255,255,255,0.1);
            font-weight: bold;
            text-align: left;
            color: #b4ffff;
        }

        td {
            padding: 10px;
            border-bottom: 1px solid rgba(255,255,255,0.05);
        }

        /* Link hành động */
        .action-edit {
            color: #00ffe7;
            font-weight: 600;
            text-decoration: none;
            transition: .3s;
        }

        .action-edit:hover {
            color: #00b7ff;
            text-shadow: 0 0 8px rgba(0,255,255,0.5);
        }

    </style>

</asp:Content>


<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <h2>🗓️ Danh sách lịch khởi hành</h2>

    <asp:Button ID="btnAdd" Text="➕ Thêm lịch"
        CssClass="btn-add" runat="server" OnClick="btnAdd_Click" />

    <div class="table-wrapper">

        <asp:GridView ID="gvLich" runat="server"
            AutoGenerateColumns="False"
            GridLines="None"
            CssClass="table"
            OnRowCommand="gvLich_RowCommand">

            <Columns>

                <asp:BoundField DataField="MaLich" HeaderText="Mã lịch" />

                <asp:BoundField DataField="NgayKhoiHanh" HeaderText="Ngày khởi hành"
                    DataFormatString="{0:dd/MM/yyyy}" />

                <asp:BoundField DataField="TongSoCho" HeaderText="Tổng chỗ" />

                <asp:BoundField DataField="SoChoTrong" HeaderText="Còn trống" />

                <asp:BoundField DataField="GiaMoiNguoi" HeaderText="Giá (đ)"
                    DataFormatString="{0:N0}" />

                <asp:TemplateField HeaderText="Thao tác">
                    <ItemTemplate>
                        <a href='LichEdit.aspx?id=<%# Eval("MaLich") %>'
                           class="action-edit">
                            ✏️ Sửa lịch
                        </a>
                    </ItemTemplate>
                </asp:TemplateField>

            </Columns>

        </asp:GridView>

    </div>

</asp:Content>

<%@ Page Language="C#" AutoEventWireup="true"
    MasterPageFile="~/Site.master"
    CodeBehind="TourList.aspx.cs"
    Inherits="TravelTourDuLichCK.Admin.TourList" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">

    <style>

        h2 {
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 20px;
            background: linear-gradient(90deg, #00eaff, #00ffc6);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            text-shadow: 0 0 10px rgba(0,255,255,0.4);
        }

        /* Button thêm Tour */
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
            box-shadow: 0 4px 12px rgba(0,255,255,0.4);
        }
        .btn-add:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(0,255,255,0.6);
        }

        /* Table wrapper */
        .table-wrapper {
            background: rgba(255,255,255,0.08);
            padding: 20px;
            border-radius: 16px;
            backdrop-filter: blur(12px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.25);
        }

        /* Bảng */
        table {
            width: 100%;
            border-collapse: collapse;
            color: #eaffff;
            margin-top: 10px;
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

        /* Link hành động có icon */
        .action-link {
            color: #00ffe7;
            font-weight: 600;
            text-decoration: none;
            margin-right: 12px;
            transition: .25s;
        }
        .action-link:hover {
            color: #00c8ff;
            text-shadow: 0 0 6px rgba(0,255,255,0.6);
        }

    </style>

</asp:Content>


<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <h2>📋 Danh sách Tour</h2>

    <asp:Button ID="btnAdd"
        Text="➕ Thêm Tour"
        CssClass="btn-add"
        runat="server"
        OnClick="btnAdd_Click" />

    <div class="table-wrapper">

        <asp:GridView ID="gvTour" runat="server"
            AutoGenerateColumns="False"
            CssClass="table"
            OnRowCommand="gvTour_RowCommand"
            GridLines="None">

            <Columns>

                <asp:BoundField DataField="MaTour" HeaderText="Mã" />

                <asp:BoundField DataField="TieuDe" HeaderText="Tiêu đề" />

                <asp:BoundField DataField="GiaCoBan" HeaderText="Giá (đ)"
                    DataFormatString="{0:N0}" />

                <asp:CheckBoxField DataField="KichHoat" HeaderText="Kích hoạt" />

                <asp:TemplateField HeaderText="Thao tác">
                    <ItemTemplate>

                        <a class="action-link"
                           href='TourEdit.aspx?id=<%# Eval("MaTour") %>'>
                            ✏️ Sửa
                        </a>

                        <a class="action-link"
                           href='TourImages.aspx?id=<%# Eval("MaTour") %>'>
                            🖼️ Ảnh
                        </a>

                        <a class="action-link"
                           href='LichList.aspx?tour=<%# Eval("MaTour") %>'>
                            📅 Lịch
                        </a>

                    </ItemTemplate>
                </asp:TemplateField>

            </Columns>

        </asp:GridView>

    </div>

</asp:Content>

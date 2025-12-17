<%@ Page Language="C#" AutoEventWireup="true"
    MasterPageFile="~/Site.master"
    CodeBehind="TourDetail.aspx.cs"
    Inherits="TravelTourDuLichCK.Customer.TourDetail" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">

    <style>

    body {
        font-family: 'Poppins', 'Nunito', sans-serif !important;
        color: #2c3e50;
    }

    /* TITLE WITH STRONG CONTRAST */
    .tour-title {
        font-size: 32px;
        font-weight: 700;
        margin-bottom: 10px;
        letter-spacing: 0.3px;
        background: linear-gradient(90deg, #007bff, #00d4ff);
        -webkit-background-clip: text;
        color: transparent;
        text-shadow: 0 0 15px rgba(0, 136, 255, 0.25);
    }

    /* MAIN CONTAINER */
    .tour-box {
        background: #ffffff;
        padding: 35px;
        border-radius: 20px;
        margin-top: 25px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.08);
        border: 1px solid #ececec;
        animation: fadeIn 0.3s ease;
    }

    /* DESCRIPTION */
    .tour-desc {
        margin-top: 10px;
        font-size: 17px;
        line-height: 1.7;
        color: #3b3b3b;
    }

    /* SECTION TITLES */
    h3 {
        margin-top: 25px;
        font-size: 22px;
        font-weight: 600;
        color: #006ea8;
        border-left: 5px solid #00b7ff;
        padding-left: 10px;
    }

    /* GALLERY */
    .gallery {
        margin-top: 15px;
    }
    .gallery img {
        width: 240px;
        height: 160px;
        object-fit: cover;
        margin: 10px;
        border-radius: 14px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.18);
        transition: 0.25s ease;
    }
    .gallery img:hover {
        transform: scale(1.06);
        box-shadow: 0 6px 16px rgba(0,0,0,0.25);
    }

    /* TABLE */
    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 15px;
        border-radius: 12px;
        overflow: hidden;
        background: white;
        box-shadow: 0 6px 16px rgba(0,0,0,0.1);
    }

    th {
        background: linear-gradient(90deg, #009ffd, #2af598);
        color: #ffffff;
        padding: 14px;
        text-align: center;
        font-size: 15px;
        font-weight: 600;
        letter-spacing: 0.4px;
    }

    td {
        padding: 14px;
        text-align: center;
        font-size: 15px;
        color: #2c3e50;
        border-bottom: 1px solid #f2f2f2;
    }

    /* BUTTON */
    .btn-book {
        padding: 10px 18px;
        border-radius: 8px;
        background: linear-gradient(135deg, #ffae00, #ff7b00);
        color: white;
        font-weight: 600;
        text-decoration: none;
        transition: all 0.25s ease;
        box-shadow: 0 4px 12px rgba(255,150,0,0.35);
    }
    .btn-book:hover {
        background: linear-gradient(135deg, #ff8800, #ff6a00);
        box-shadow: 0 5px 15px rgba(255,130,0,0.45);
        transform: scale(1.06);
    }

    /* SOLD OUT LABEL */
    .soldout {
        font-size: 15px;
        font-weight: 700;
        color: #d9534f;
        background: #ffe3e3;
        padding: 6px 12px;
        border-radius: 6px;
        display: inline-block;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(10px); }
        to { opacity: 1; transform: translateY(0); }
    }

</style>



</asp:Content>


<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="tour-box">

        <h2 class="tour-title">
            <asp:Label ID="lblTieuDe" runat="server"></asp:Label>
        </h2>

        <p class="tour-desc">
            <asp:Label ID="lblMoTa" runat="server"></asp:Label>
        </p>

        <h3>📸 Hình ảnh Tour</h3>
        <div class="gallery">
            <asp:Repeater ID="rpImages" runat="server">
                <ItemTemplate>
                    <img src="<%# Eval("DuongDanAnh") %>" />
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <h3>🗓️ Lịch khởi hành</h3>

        <asp:GridView ID="gvLich" runat="server"
            AutoGenerateColumns="False"
            CssClass="table">

            <Columns>

                <asp:BoundField DataField="NgayKhoiHanh"
                    HeaderText="Ngày"
                    DataFormatString="{0:dd/MM/yyyy}" />

                <asp:BoundField DataField="GiaMoiNguoi"
                    HeaderText="Giá"
                    DataFormatString="{0:N0} đ" />

                <asp:BoundField DataField="SoChoTrong"
                    HeaderText="Còn trống" />

                <asp:TemplateField HeaderText="Đặt tour">
                    <ItemTemplate>

                        <asp:PlaceHolder runat="server" Visible='<%# Convert.ToInt32(Eval("SoChoTrong")) > 0 %>'>
                            <a class="btn-book"
                               href='BookingCreate.aspx?lich=<%# Eval("MaLich") %>'>
                                Đặt tour
                            </a>
                        </asp:PlaceHolder>

                        <asp:PlaceHolder runat="server" Visible='<%# Convert.ToInt32(Eval("SoChoTrong")) == 0 %>'>
                            <span class="soldout">Hết chỗ</span>
                        </asp:PlaceHolder>

                    </ItemTemplate>
                </asp:TemplateField>

            </Columns>

        </asp:GridView>

    </div>

</asp:Content>

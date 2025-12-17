<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Default.aspx.cs"
    Inherits="TravelTourDuLichCK.Default" %>

<!DOCTYPE html>
<html lang="vi">
<head runat="server">
    <title>Trang chủ - Du lịch</title>

    <style>
        @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap');

        body {
            margin: 0;
            padding: 30px;
            font-family: 'Poppins', sans-serif;

            background: linear-gradient(135deg, #6EC6FF, #E3F2FD);
        }

        /* ================= PAGE WRAPPER ================= */
        .page-wrapper {
            background: #ffffff;
            border-radius: 20px;
            padding: 35px 40px;
            box-shadow: 0 18px 40px rgba(0,0,0,0.15);
        }

        /* ================= TITLE ================= */
        h2 {
            font-size: 30px;
            font-weight: 700;
            margin-bottom: 30px;
            color: #1e293b;
        }

        /* ================= TOUR GRID ================= */
        .tour-container {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
            gap: 28px;
        }

        /* ================= CARD ================= */
        .card {
            background: #ffffff;
            border-radius: 16px;
            overflow: hidden;

            box-shadow: 0 10px 28px rgba(0,0,0,0.12);
            transition: 0.25s;
        }

        .card:hover {
            transform: translateY(-6px);
            box-shadow: 0 18px 38px rgba(0,0,0,0.2);
        }

        .card img {
            width: 100%;
            height: 170px;
            object-fit: cover;
        }

        .card-body {
            padding: 16px;
        }

        .card h3 {
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 8px;
            color: #1e293b;
        }

        .card p {
            font-size: 14px;
            margin-bottom: 8px;
            color: #475569;
        }

        .price {
            font-size: 16px;
            font-weight: 700;
            color: #0284c7;
            margin-bottom: 14px;
        }

        /* ================= BUTTON ================= */
        .btn-detail {
            display: block;
            text-align: center;
            padding: 10px;
            border-radius: 10px;
            font-weight: 600;
            text-decoration: none;

            background: linear-gradient(135deg, #38bdf8, #0284c7);
            color: #ffffff;

            transition: 0.25s;
        }

        .btn-detail:hover {
            background: linear-gradient(135deg, #0ea5e9, #0369a1);
        }
    </style>

</head>
<body>
<form runat="server">

    <div class="page-wrapper">

        <h2>Danh sách Tour nổi bật</h2>

        <div class="tour-container">

            <asp:Repeater ID="rpTour" runat="server">
                <ItemTemplate>

                    <div class="card">
                        <img src='<%# Eval("AnhDaiDien") %>' />

                        <div class="card-body">
                            <h3><%# Eval("TieuDe") %></h3>

                            <p><%# Eval("MoTaNgan") %></p>

                            <div class="price">
                                <%# Eval("GiaCoBan", "{0:N0} đ") %>
                            </div>

                            <a class="btn-detail"
                               href='<%# "Customer/TourDetail.aspx?id=" + Eval("MaTour") %>'>
                                Xem chi tiết
                            </a>
                        </div>
                    </div>

                </ItemTemplate>
            </asp:Repeater>

        </div>

    </div>

</form>
</body>
</html>

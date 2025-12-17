<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Default.aspx.cs"
    Inherits="TravelTourDuLichCK.Default" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Trang chủ - Du lịch</title>

    <style>
        @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap');

        body {
            font-family: 'Poppins', sans-serif;
            margin: 0;
            padding: 25px;
            background: linear-gradient(135deg, #00d2ff, #3a7bd5);
            color: white;
        }

        /* Title */
        h2 {
            font-size: 32px;
            font-weight: 700;
            margin-bottom: 25px;

            background: linear-gradient(90deg, #00eaff, #00ffc6);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;

            text-shadow: 0 0 12px rgba(0,255,255,0.35);
        }

        /* Tour container */
        .tour-container {
            display: flex;
            flex-wrap: wrap;
            gap: 28px;
        }

        /* Tour card */
        .card {
            width: 280px;
            padding: 15px;
            border-radius: 18px;

            background: rgba(255,255,255,0.12);
            backdrop-filter: blur(10px);
            -webkit-backdrop-filter: blur(10px);

            box-shadow: 0 8px 25px rgba(0,0,0,0.25);
            border: 1px solid rgba(255,255,255,0.25);

            transition: .25s;
            color: #eaffff;
        }

        .card:hover {
            transform: translateY(-6px);
            box-shadow: 0 12px 30px rgba(0,255,255,0.35);
        }

        /* Tour image */
        .card img {
            width: 100%;
            height: 170px;
            object-fit: cover;
            border-radius: 12px;
            margin-bottom: 12px;
        }

        .card h3 {
            font-size: 18px;
            margin-bottom: 8px;
            font-weight: 600;
            color: #ffffff;
        }

        .card p {
            font-size: 14px;
            margin-bottom: 6px;
            color: #dffcff;
        }

        .price {
            font-size: 17px;
            font-weight: 700;
            color: #00ffe7;
            margin-bottom: 10px;
        }

        /* Button */
        .btn-detail {
            display: block;
            text-align: center;
            padding: 10px;
            border-radius: 10px;
            font-weight: 600;
            text-decoration: none;
            color: #00353f;

            background: linear-gradient(135deg, #00ffc6, #00c6ff);
            box-shadow: 0 4px 12px rgba(0,255,255,0.4);

            transition: .25s;
        }

        .btn-detail:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 20px rgba(0,255,255,0.55);
        }

    </style>

</head>
<body>
<form runat="server">

    <h2>✨ Danh sách Tour nổi bật</h2>

    <div class="tour-container">

        <asp:Repeater ID="rpTour" runat="server">
            <ItemTemplate>

                <div class="card">
                    <img src='<%# Eval("AnhDaiDien") %>' />

                    <h3><%# Eval("TieuDe") %></h3>

                    <p><%# Eval("MoTaNgan") %></p>

                    <p class="price"><%# Eval("GiaCoBan", "{0:N0} đ") %></p>

                    <a class="btn-detail"
                       href='<%# "Customer/TourDetail.aspx?id=" + Eval("MaTour") %>'>
                        Xem chi tiết →
                    </a>
                </div>

            </ItemTemplate>
        </asp:Repeater>

    </div>

</form>
</body>
</html>

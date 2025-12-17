<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs"
    Inherits="TravelTourDuLichCK.Auth.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Đăng nhập - TravelTourDuLichCK</title>
    <meta charset="utf-8" />

    <style>
        @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap');

        body {
            font-family: 'Poppins', sans-serif;
            margin: 0;
            height: 100vh;

            /* Background gradient */
            background: linear-gradient(135deg, #00d2ff, #3a7bd5);
            display: flex;
            justify-content: center;
            align-items: center;
        }

        /* Glass Login Box */
        .login-container {
            width: 380px;
            padding: 35px;
            border-radius: 18px;

            background: rgba(255, 255, 255, 0.12);
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);

            box-shadow: 0 8px 25px rgba(0,0,0,0.25);
            animation: fadeIn .5s ease;
            border: 1px solid rgba(255,255,255,0.25);
            color: #eaffff;
        }

        /* Title */
        h2 {
            text-align: center;
            margin-bottom: 25px;
            font-size: 24px;
            font-weight: 700;
            background: linear-gradient(90deg, #00eaff, #00ffc6);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            text-shadow: 0 0 12px rgba(0,255,255,0.35);
        }

        /* Form group */
        .form-group {
            margin-bottom: 15px;
        }

        .form-group label {
            font-weight: 600;
            color: #c6ffff;
            margin-bottom: 6px;
            display: block;
        }

        /* Input đẹp hơn */
        .form-group input {
            width: 100%;
            padding: 12px 14px;
            border-radius: 10px;
            border: 1px solid rgba(255,255,255,0.3);
            background: rgba(255,255,255,0.16);
            color: #eaffff;
            font-size: 14px;
            outline: none;
            transition: .25s;
        }

        .form-group input:focus {
            border-color: #00ffc6;
            box-shadow: 0 0 10px rgba(0,255,255,0.5);
        }

        /* Login button */
        .btn {
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 10px;
            font-weight: 600;
            font-size: 15px;
            cursor: pointer;

            background: linear-gradient(135deg, #00ffc6, #00c6ff);
            color: #00353f;
            box-shadow: 0 4px 15px rgba(0,255,255,0.45);
            transition: .3s;
        }

        .btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(0,255,255,0.65);
        }

        /* Error message */
        .error {
            color: #ff6b6b;
            margin-top: 12px;
            text-align: center;
            font-weight: 600;
        }

        /* Fade effect */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(12px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div class="login-container">

            <h2>🔐 Đăng nhập hệ thống</h2>

            <div class="form-group">
                <label for="txtUser">Tài khoản</label>
                <asp:TextBox ID="txtUser" runat="server" />
            </div>

            <div class="form-group">
                <label for="txtPass">Mật khẩu</label>
                <asp:TextBox ID="txtPass" TextMode="Password" runat="server" />
            </div>

            <asp:Button ID="btnLogin" runat="server" Text="Đăng nhập" CssClass="btn"
                OnClick="btnLogin_Click" />

            <asp:Label ID="lblMessage" runat="server" CssClass="error"></asp:Label>

        </div>

    </form>
</body>
</html>

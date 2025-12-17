<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs"
    Inherits="TravelTourDuLichCK.Auth.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Đăng nhập - TravelTourDuLichCK</title>
    <meta charset="utf-8" />

    <style>
        @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap');

        /* ================= BACKGROUND ================= */
        body {
            margin: 0;
            height: 100vh;
            font-family: 'Poppins', sans-serif;

            background: linear-gradient(135deg, #6EC6FF, #E3F2FD);

            display: flex;
            justify-content: center;
            align-items: center;
        }


        /* ================= LOGIN BOX ================= */
        .login-container {
            width: 420px;
            background: #ffffff;
            border-radius: 20px;

            padding: 42px 38px;

            box-shadow: 0 18px 45px rgba(0,0,0,0.35);
            animation: fadeIn .6s ease;
        }

        /* ================= TITLE ================= */
        h2 {
            text-align: center;
            margin: 0;
            font-size: 26px;
            font-weight: 700;
            color: #1d3557;
        }

        .subtitle {
            text-align: center;
            margin-top: 6px;
            margin-bottom: 30px;
            font-size: 13px;
            color: #6c757d;
        }

        /* ================= FORM ================= */
        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 6px;
            font-size: 14px;
            font-weight: 600;
            color: #1d3557;
        }

        .form-group input {
            width: 100%;
            padding: 12px 14px;
            font-size: 14px;

            border-radius: 10px;
            border: 1px solid #ced4da;
            background: #f8f9fa;
            color: #212529;

            transition: 0.25s;
        }

        .form-group input:focus {
            outline: none;
            background: #ffffff;
            border-color: #4facfe;
            box-shadow: 0 0 0 3px rgba(79,172,254,0.25);
        }

        /* ================= BUTTON ================= */
        .btn {
            width: 100%;
            margin-top: 10px;
            padding: 13px;

            font-size: 15px;
            font-weight: 600;

            border: none;
            border-radius: 12px;

            cursor: pointer;

            background: linear-gradient(135deg, #00c6ff, #0072ff);
            color: #ffffff;

            box-shadow: 0 8px 20px rgba(0,114,255,0.45);
            transition: 0.3s;
        }

        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 12px 28px rgba(0,114,255,0.6);
        }

        /* ================= ERROR ================= */
        .error {
            margin-top: 16px;
            text-align: center;
            font-weight: 600;
            color: #e63946;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(15px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div class="login-container">

            <h2>Đăng nhập hệ thống</h2>
            <div class="subtitle">TravelTourDuLichCK</div>

            <div class="form-group">
                <label for="txtUser">Tài khoản</label>
                <asp:TextBox ID="txtUser" runat="server"
                    placeholder="Nhập tài khoản" />
            </div>

            <div class="form-group">
                <label for="txtPass">Mật khẩu</label>
                <asp:TextBox ID="txtPass" runat="server"
                    TextMode="Password"
                    placeholder="Nhập mật khẩu" />
            </div>

            <asp:Button ID="btnLogin" runat="server"
                Text="Đăng nhập"
                CssClass="btn"
                OnClick="btnLogin_Click" />

            <asp:Label ID="lblMessage" runat="server"
                CssClass="error" />

        </div>

    </form>
</body>
</html>

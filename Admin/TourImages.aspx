<%@ Page Language="C#" AutoEventWireup="true"
    MasterPageFile="~/Site.master"
    CodeBehind="TourImages.aspx.cs"
    Inherits="TravelTourDuLichCK.Admin.TourImages" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">

    <style>
        .img-box {
            float: left;
            margin: 10px;
            border: 1px solid #ccc;
            padding: 10px;
            width: 220px;
            background: #fff;
            border-radius: 6px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.15);
            text-align: center;
        }

        .img-box img {
            width: 200px;
            height: 130px;
            object-fit: cover;
            border-radius: 4px;
        }

        .clear { clear: both; }

        .upload-box {
            background: #fff;
            padding: 20px;
            margin-top: 15px;
            width: 450px;
            border-radius: 8px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.15);
        }

        .upload-box label {
            display: block;
            font-weight: bold;
            margin-top: 10px;
        }

        .btn {
            padding: 8px 16px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            margin-top: 10px;
        }

        .btn-upload { background: #3498db; color: white; }
        .btn-upload:hover { background: #2980b9; }

        .btn-back { background: #7f8c8d; color: white; }
        .btn-back:hover { background: #626e70; }
    </style>

</asp:Content>


<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <h2>🖼️ Ảnh Tour</h2>

    <asp:HiddenField ID="hdfTourId" runat="server" />

    <!-- Upload ảnh -->
    <div class="upload-box">
        <h3>➕ Thêm ảnh mới cho Tour</h3>

        <label>File ảnh:</label>
        <asp:FileUpload ID="fileAnh" runat="server" />

        <label>Chú thích:</label>
        <asp:TextBox ID="txtChuThich" runat="server" Width="300"></asp:TextBox>

        <br />
        <asp:Button ID="btnUpload" CssClass="btn btn-upload"
            Text="Upload ảnh" runat="server"
            OnClick="btnUpload_Click" />
    </div>

    <hr />

    <!-- Danh sách ảnh -->
    <h3>📷 Danh sách ảnh hiện có</h3>

    <asp:Repeater ID="rpAnhTour" runat="server" OnItemCommand="rpAnhTour_ItemCommand">
        <ItemTemplate>
            <div class="img-box">
                <img src="<%# Eval("DuongDanAnh") %>" />
                <p><%# Eval("ChuThich") %></p>

                <asp:LinkButton ID="btnDelete" runat="server"
                    Text="🗑️ Xóa ảnh"
                    CommandName="deleteImg"
                    CommandArgument='<%# Eval("MaAnh") %>' />
            </div>
        </ItemTemplate>
    </asp:Repeater>

    <div class="clear"></div>

    <br />

    <asp:Button ID="btnBack" CssClass="btn btn-back"
        Text="⬅ Quay lại danh sách Tour"
        runat="server" OnClick="btnBack_Click" />

</asp:Content>

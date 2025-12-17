namespace TravelTourDuLichCK.Models
{
    /// <summary>
    /// Ánh xạ với bảng BangNguoiDung + TenVaiTro từ BangVaiTro
    /// </summary>
    public class User
    {
        public int MaNguoiDung { get; set; }
        public int MaVaiTro { get; set; }
        public string TenVaiTro { get; set; }
        public string TenDangNhap { get; set; }
        public string HoTen { get; set; }
        public string Email { get; set; }
        public string DienThoai { get; set; }
        public bool KhoaTaiKhoan { get; set; }
    }
}

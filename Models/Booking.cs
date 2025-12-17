namespace TravelTourDuLichCK.Models
{
    public class Booking
    {
        public int MaDatTour { get; set; }
        public int MaLich { get; set; }
        public int MaKhachHang { get; set; }
        public int SoNguoi { get; set; }
        public decimal TongTien { get; set; }
        public string TrangThai { get; set; }
        public string TenTour { get; set; }
        public string NgayKhoiHanh { get; set; }
    }
}

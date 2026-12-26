# ConfigTool (iOS - TrollStore)

Dự án **ConfigTool** — Ứng dụng iOS tham khảo giao diện và tính năng ConfigTool từ DoLynk-Care (bỏ đăng nhập tài khoản, quảng cáo, video hướng dẫn và địa điểm), sẵn sàng cài trực tiếp qua **TrollStore** và sẵn sàng ghép vào các dự án iOS lớn hơn.

Xem hướng dẫn ghép module chi tiết tại [CONFIGTOOL_INTEGRATION.md](CONFIGTOOL_INTEGRATION.md).

## Tính năng chính
- **Quét LAN Dahua & Imou (UDP 37810 - DHIP)**: Quét 2 đợt giãn cách chống rớt gói Wi-Fi, giải mã chính xác bitmask `Init`, chống trùng lặp SerialNo theo khóa `IP_SerialNo`, phát hiện xung đột IP.
- **Quét dải IP thông minh**: Có nút **Ẩn IP offline**, nhận diện & hiển thị icon riêng cho **Dahua**, **Imou**, **Router**; nhấp vào thiết bị Dahua/Imou tự động lấy Tên, SN, MAC.
- **Công cụ nhanh & Xử lý hàng loạt**:
  - Kích hoạt thiết bị mới (`DHDiscover.initDevAccount`)
  - Sửa IP tĩnh / DHCP đơn lẻ & hàng loạt, tự kiểm tra và lặp lại tối đa 5 lần để chắc chắn đổi thành công
  - Đổi mật khẩu (`userManager.modifyPassword`)
  - Đồng bộ thời gian: tự động bật NTP, mặc định múi giờ UTC+07:00
  - Cấu hình mã hóa Video (H.265/H.264, FPS, Bitrate), OSD, Ban đêm
  - Ping mạng, Đo tốc độ LAN, Thêm thủ công, Quản lý mật khẩu cài sẵn
  - Chi tiết thiết bị: Xem trước Snapshot LAN, copy link RTSP, xem dung lượng HDD/thẻ nhớ, Khởi động lại, Khôi phục cài đặt gốc.

## Tải & Cài đặt bằng TrollStore
- Tải file `ConfigManager.ipa` mới nhất tại: `https://github.com/HuyTranst/ConfigManager/releases/download/latest/ConfigManager.ipa`
- Mở bằng **TrollStore** trên iPhone/iPad để cài đặt không cần chữ ký, không cần tài khoản nhà phát triển.

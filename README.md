# ConfigManager (iOS - TrollStore)

Ứng dụng iOS tập trung 100% vào **ConfigTool** (tham khảo giao diện và luồng xử lý từ DoLynk-Care), loại bỏ hoàn toàn phần đăng nhập tài khoản, quảng cáo, video hướng dẫn và quản lý địa điểm.

## Tính năng chính
- **Quét LAN Dahua & Imou (UDP 37810 - DHIP)**: Quét 2 đợt giãn cách chống rớt gói Wi-Fi, giải mã chính xác bitmask `Init`, chống trùng lặp SerialNo theo khóa `IP_SerialNo`, phát hiện xung đột IP.
- **Công cụ nhanh & Xử lý hàng loạt**:
  - Kích hoạt thiết bị mới (`DHDiscover.initDevAccount`)
  - Sửa IP tĩnh / DHCP đơn lẻ & hàng loạt (`DHDiscover.ipModify` + RPC2)
  - Đổi mật khẩu (`userManager.modifyPassword`)
  - Đồng bộ thời gian & NTP (`global.setCurrentTime`, `NTP`)
  - Cấu hình mã hóa Video (H.265/H.264, FPS, Bitrate)
  - Cấu hình OSD (Tên kênh, hiển thị ngày giờ)
  - Cấu hình chế độ ban đêm (IR, Full Color, Smart Dual Light)
  - Quét theo dải IP tùy chỉnh, Thêm thiết bị thủ công, Quản lý mật khẩu cài sẵn
  - Công cụ Ping mạng & Đo tốc độ LAN
  - Chi tiết thiết bị: Xem trước Snapshot LAN, copy link RTSP, xem dung lượng HDD/thẻ nhớ, Khởi động lại, Khôi phục cài đặt gốc.

## Cài đặt bằng TrollStore
1. Mở tab **Actions** hoặc **Releases** trên GitHub để tải `ConfigManager.ipa`.
2. Chia sẻ file `ConfigManager.ipa` sang **TrollStore** trên iPhone/iPad để cài đặt trực tiếp (không cần chữ ký, không cần tài khoản nhà phát triển).

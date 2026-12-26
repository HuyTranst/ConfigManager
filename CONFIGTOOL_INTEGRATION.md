# ConfigTool — Tài liệu tích hợp & đóng gói module

Dự án này được chốt tên chính thức là **ConfigTool** (được lưu trữ tại `D:\11\ConfigManager` và GitHub `https://github.com/HuyTranst/ConfigManager`), sẵn sàng để ghép nguyên khối vào bất kỳ dự án iOS SwiftUI nào khác.

## 1. Cấu trúc toàn bộ mã nguồn ConfigTool
Khi ghép dự án **ConfigTool** vào dự án mới, cần copy toàn bộ các thư mục sau trong `ConfigManager/`:

- **Theme/**
  - `DoLynkTheme.swift` — Hệ thống màu sắc chuẩn DoLynk-Care (`#295BFF`, `#F5F6FA`, card style).
- **Models/**
  - `DeviceModels.swift` — `DiscoveredDevice`, `DeviceBrand`, `DeviceCategory`, `PresetPassword`, `VideoEncodeSettings`, `OSDSettings`, `NightVisionMode`, `StorageDiskInfo`, `PingLogEntry`.
- **Services/**
  - `DHIPScannerService.swift` — Quét UDP `37810` (2-Round Sweep + unicast `probeSingleIP`), giải mã `client.notifyDevInfo`, bitmask `Init`, chống trùng SN (`IP_SerialNo`), `modifyIPViaDHIP`, `activateDeviceViaDHIP`, `verifyDeviceIPChange`.
  - `DahuaRPC2Service.swift` — HTTP JSON-RPC (`/RPC2_Login`, `/RPC2`), đổi IP, đồng bộ giờ & NTP (mặc định bật NTP + UTC+7), đổi mật khẩu, Encode, OSD, Night Vision, Storage, Snapshot preview, Reboot, Factory Reset.
  - `NetworkToolsService.swift` — Lấy Wi-Fi `en0` (tránh `pdp_ip0`), TCP Ping, chuyển đổi IPv4 UInt32.
- **ViewModels/**
  - `ConfigToolStore.swift` — Store trung tâm (`@EnvironmentObject var store: ConfigToolStore`), quản lý danh sách thiết bị, tìm kiếm/lọc/sắp xếp, chế độ chọn nhiều (Batch Mode), tự động xác thực bằng `presetPasswords`.
- **Views/**
  - `Home/ConfigToolHomeView.swift` — Màn hình chính của ConfigTool (điểm vào chính).
  - `DeviceDetail/DeviceDetailView.swift` — Màn hình chi tiết thiết bị & xem trước Snapshot LAN.
  - `Tools/` — Toàn bộ 13 màn hình công cụ:
    - `IPSegmentScanView.swift` (Quét dải IP, nút ẩn IP offline, nhận diện Dahua/Imou/Router, tự lấy Tên/SN/MAC)
    - `BatchActivateView.swift` (Kích hoạt thiết bị)
    - `BatchModifyIPView.swift` (Đổi IP + kiểm tra & lặp lại 5 lần)
    - `ModifyPasswordView.swift` (Đổi mật khẩu)
    - `TimeSyncView.swift` (Đồng bộ thời gian + tự bật NTP + UTC+7)
    - `EncodeConfigView.swift` (Mã hóa Video)
    - `OSDConfigView.swift` (Cấu hình OSD)
    - `NightVisionConfigView.swift` (Chế độ ban đêm)
    - `PingToolView.swift` (Ping mạng)
    - `NetworkSpeedTestView.swift` (Đo tốc độ LAN)
    - `FactoryResetView.swift` (Khôi phục cài đặt gốc)
    - `ManualAddDeviceView.swift` (Thêm thiết bị thủ công)
    - `PresetPasswordsView.swift` (Mật khẩu cài sẵn)

## 2. Cách nhúng ConfigTool vào dự án iOS khác
1. Khởi tạo `@StateObject private var configToolStore = ConfigToolStore()` ở App/Tab gốc của dự án mới.
2. Nhúng `ConfigToolHomeView().environmentObject(configToolStore)` vào một Tab hoặc `NavigationLink` trong dự án mới.
3. Đảm bảo `Info.plist` của dự án mới có đủ:
   - `NSLocalNetworkUsageDescription`
   - `NSBonjourServices` (`_dhip._udp`, `_http._tcp`)
   - `NSAppTransportSecurity` (`NSAllowsArbitraryLoads = true`)
4. Đảm bảo `.entitlements` có `com.apple.developer.networking.multicast = true` (nếu build cho TrollStore).

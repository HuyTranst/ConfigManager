import SwiftUI

struct TimeSyncView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var store: ConfigToolStore

    let targetDevices: [DiscoveredDevice]

    @State private var syncWithPhone: Bool = true
    @State private var enableNTP: Bool = true
    @State private var ntpServer: String = "time.windows.com"
    @State private var ntpPort: Int = 123
    @State private var isProcessing: Bool = false
    @State private var results: [BatchProcessItem] = []

    var body: some View {
        NavigationStack {
            Form {
                Section("Thiết bị đồng bộ (\(targetDevices.count))") {
                    ForEach(targetDevices) { dev in
                        HStack {
                            Text(dev.displayName).font(.system(size: 14, weight: .semibold))
                            Spacer()
                            Text(dev.ip).font(.system(size: 13, design: .monospaced)).foregroundColor(DoLynkTheme.textSecondary)
                        }
                    }
                }

                Section("Tùy chọn thời gian") {
                    Toggle("Đồng bộ theo giờ điện thoại", isOn: $syncWithPhone)
                    Toggle("Bật máy chủ NTP", isOn: $enableNTP)
                    if enableNTP {
                        TextField("NTP Server", text: $ntpServer)
                            .autocorrectionDisabled()
                            .textInputAutocapitalization(.never)
                        Stepper("Cổng NTP: \(ntpPort)", value: $ntpPort, in: 1...65535)
                    }
                }

                if !results.isEmpty {
                    Section("Kết quả") {
                        ForEach(results) { item in
                            BatchResultRow(item: item)
                        }
                    }
                }

                Section {
                    Button {
                        Task { await runTimeSync() }
                    } label: {
                        HStack {
                            Spacer()
                            if isProcessing { ProgressView().tint(.white) }
                            Text(isProcessing ? "Đang đồng bộ..." : "Đồng bộ ngay")
                                .font(.system(size: 15, weight: .bold))
                                .foregroundColor(.white)
                            Spacer()
                        }
                        .padding(.vertical, 6)
                    }
                    .listRowBackground(targetDevices.isEmpty ? Color.gray.opacity(0.4) : DoLynkTheme.primaryBlue)
                    .disabled(targetDevices.isEmpty || isProcessing)
                }
            }
            .navigationTitle("Đồng bộ thời gian")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Đóng") { dismiss() }
                }
            }
        }
    }

    private func runTimeSync() async {
        isProcessing = true
        results = targetDevices.map {
            BatchProcessItem(id: $0.id, device: $0, status: .processing, message: "Đang đồng bộ...")
        }

        for idx in results.indices {
            let dev = results[idx].device
            do {
                let (sid, _, _) = try await store.resolveSession(for: dev)
                if syncWithPhone {
                    try await DahuaRPC2Service.shared.syncTime(ip: dev.ip, port: dev.httpPort, sessionId: sid, date: Date())
                }
                if enableNTP {
                    try await DahuaRPC2Service.shared.setNTPConfig(ip: dev.ip, port: dev.httpPort, sessionId: sid, enabled: true, server: ntpServer, ntpPort: ntpPort)
                }
                results[idx].status = .success
                results[idx].message = "Đã đồng bộ thời gian"
            } catch {
                results[idx].status = .failed
                results[idx].message = error.localizedDescription
            }
        }
        isProcessing = false
    }
}

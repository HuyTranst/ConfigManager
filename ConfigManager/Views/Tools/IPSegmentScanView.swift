import SwiftUI

struct IPSegmentScanView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var store: ConfigToolStore

    @State private var startIP: String = "192.168.1.1"
    @State private var endIP: String = "192.168.1.254"

    var body: some View {
        NavigationStack {
            Form {
                Section("Dải địa chỉ IP cần quét (tối đa 1024 IP)") {
                    TextField("IP bắt đầu", text: $startIP)
                        .keyboardType(.decimalPad)
                    TextField("IP kết thúc", text: $endIP)
                        .keyboardType(.decimalPad)
                }

                Section {
                    Button {
                        store.startScan(customStartIP: startIP, customEndIP: endIP)
                        dismiss()
                    } label: {
                        HStack {
                            Spacer()
                            Text("Bắt đầu quét dải IP")
                                .font(.system(size: 15, weight: .bold))
                                .foregroundColor(.white)
                            Spacer()
                        }
                        .padding(.vertical, 6)
                    }
                    .listRowBackground(DoLynkTheme.primaryBlue)
                }
            }
            .navigationTitle("Quét theo dải IP")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Hủy") { dismiss() }
                }
            }
            .onAppear {
                let prefix = store.networkInfo.subnetPrefix
                startIP = "\(prefix).1"
                endIP = "\(prefix).254"
            }
        }
    }
}

import SwiftUI
import HealthKit
import WatchKit

struct ContentView: View {
    @State private var steps = "--"

    // Enabled before the first render, otherwise the battery reads -1 for a whole minute.
    init() { WKInterfaceDevice.current().isBatteryMonitoringEnabled = true }

    var body: some View {
        TimelineView(.everyMinute) { context in
            let device = WKInterfaceDevice.current()
            VStack(alignment: .leading, spacing: 4) {
                Text("\(Text("Class").foregroundStyle(Color(hex: 0xC0643C))) Watch Code {")
                    .lineLimit(1)
                Group {
                    row("Hour", format(context.date, "HH:mm"), 0x4590CC)
                    row("Day", format(context.date, "EEEE"), 0xC2FF47)
                    row("Date", format(context.date, "MM/dd/yyyy"), 0xFFB040)
                    row("Battery", battery(device.batteryLevel), 0xB5126B)
                    row("Steps", steps, 0xCC0000)
                }
                .padding(.leading, 16)
                Text("}")
            }
            .font(.system(size: 18, weight: .bold))
            .minimumScaleFactor(0.6)
            .task(id: context.date) { await loadSteps() }
        }
    }

    private func row(_ key: String, _ value: String, _ color: UInt) -> some View {
        Text("\(Text("\(key) :").foregroundStyle(Color(hex: 0x7469B6)))  \(Text(value).foregroundStyle(Color(hex: color)))")
            .lineLimit(1)
    }

    private func loadSteps() async {
        let store = HKHealthStore()
        let type = HKQuantityType(.stepCount)
        let now = Date.now
        let today = HKQuery.predicateForSamples(withStart: Calendar.current.startOfDay(for: now), end: now)
        do {
            try await store.requestAuthorization(toShare: [], read: [type])
            let result = try await HKStatisticsQueryDescriptor(
                predicate: .quantitySample(type: type, predicate: today),
                options: .cumulativeSum
            ).result(for: store)
            // HealthKit hides read denial: no data and "denied" look the same, so both show "--".
            steps = result?.sumQuantity().map { String(Int($0.doubleValue(for: .count()))) } ?? "--"
        } catch {
            steps = "--"
        }
    }
}

// The watch face is "code", so the formats are fixed instead of following the user's locale.
private func format(_ date: Date, _ pattern: String) -> String {
    let formatter = DateFormatter()
    formatter.locale = Locale(identifier: "en_US_POSIX")
    formatter.dateFormat = pattern
    return formatter.string(from: date)
}

// batteryLevel is -1 when unknown.
private func battery(_ level: Float) -> String {
    level < 0 ? "--" : "\(Int((level * 100).rounded()))%"
}

private extension Color {
    init(hex: UInt) {
        self.init(red: Double(hex >> 16 & 0xFF) / 255, green: Double(hex >> 8 & 0xFF) / 255, blue: Double(hex & 0xFF) / 255)
    }
}

#Preview {
    let _ = assert(battery(-1) == "--" && battery(0.1) == "10%")
    ContentView()
}

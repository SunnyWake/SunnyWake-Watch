import SwiftUI
import Charts

struct WaterIntakeHistory: View {
    @ObservedObject var waterTracker: WaterTracker
    @State private var timeRange: TimeRange = .week

    enum TimeRange: String, CaseIterable {
        case week = "周"
        case month = "月"
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                // 时间范围选择器
                Picker("时间", selection: $timeRange) {
                    ForEach(TimeRange.allCases, id: \.self) { range in
                        Text(range.rawValue).tag(range)
                    }
                }
                .pickerStyle(.navigationLink)
                .padding(.horizontal, 8)

                // 图表
                Chart {
                    ForEach(getChartData(), id: \.date) { item in
                        BarMark(
                            x: .value("日期", item.label),
                            y: .value("水量", item.amount)
                        )
                        .foregroundStyle(item.amount >= Double(waterTracker.dailyGoal) ? Color.blue : Color.gray.opacity(0.5))
                    }
                }
                .frame(height: 120)
                .padding(.horizontal, 8)

                // 统计信息
                VStack(spacing: 6) {
                    StatRow(title: "平均", value: "\(Int(getAverage()))ml")
                    Divider()
                    StatRow(title: "最高", value: "\(Int(getMax()))ml")
                    Divider()
                    StatRow(title: "达标", value: "\(getCompletedDays())/\(getTotalDays())")
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(Color.gray.opacity(0.1))
                .cornerRadius(8)
                .padding(.horizontal, 8)
            }
            .padding(.vertical, 8)
        }
        .navigationTitle("记录")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func getChartData() -> [(date: Date, label: String, amount: Double)] {
        let history = timeRange == .week ? waterTracker.getWeekHistory() : waterTracker.getMonthHistory()
        return history.map { record in
            let formatter = DateFormatter()
            formatter.dateFormat = timeRange == .week ? "E" : "M/d"
            return (record.date, formatter.string(from: record.date), Double(record.amount))
        }
    }

    private func getAverage() -> Double {
        let data = getChartData()
        guard !data.isEmpty else { return 0 }
        return data.reduce(0) { $0 + $1.amount } / Double(data.count)
    }

    private func getMax() -> Double {
        getChartData().map { $0.amount }.max() ?? 0
    }

    private func getCompletedDays() -> Int {
        getChartData().filter { $0.amount >= Double(waterTracker.dailyGoal) }.count
    }

    private func getTotalDays() -> Int {
        getChartData().count
    }
}

struct StatRow: View {
    let title: String
    let value: String

    var body: some View {
        HStack {
            Text(title)
                .font(.system(size: 12))
                .foregroundColor(.secondary)
            Spacer()
            Text(value)
                .font(.system(size: 12, weight: .semibold))
        }
    }
}

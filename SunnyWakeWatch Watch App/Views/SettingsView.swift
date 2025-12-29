import SwiftUI

struct SettingsView: View {
    @ObservedObject var waterTracker: WaterTracker
    @State private var tempGoal: Double

    init(waterTracker: WaterTracker) {
        self.waterTracker = waterTracker
        _tempGoal = State(initialValue: Double(waterTracker.dailyGoal))
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                // 目标设置
                VStack(spacing: 8) {
                    Text("每日目标")
                        .font(.system(size: 14))
                        .foregroundColor(.secondary)

                    Text("\(Int(tempGoal)) ml")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(.blue)

                    // 滑块
                    VStack(spacing: 4) {
                        Slider(value: $tempGoal, in: 500...4000, step: 100)
                            .tint(.blue)

                        HStack {
                            Text("500ml")
                                .font(.system(size: 10))
                                .foregroundColor(.secondary)
                            Spacer()
                            Text("4000ml")
                                .font(.system(size: 10))
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding(.horizontal, 8)
                }
                .padding(.vertical, 12)

                // 快捷目标选择
                VStack(spacing: 6) {
                    Text("常用目标")
                        .font(.system(size: 12))
                        .foregroundColor(.secondary)

                    HStack(spacing: 8) {
                        GoalButton(goal: 1500, tempGoal: $tempGoal)
                        GoalButton(goal: 2000, tempGoal: $tempGoal)
                        GoalButton(goal: 2500, tempGoal: $tempGoal)
                    }
                }

                // 保存按钮
                Button(action: {
                    waterTracker.dailyGoal = Int(tempGoal)
                }) {
                    Text("保存设置")
                        .font(.system(size: 14, weight: .semibold))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                }
                .buttonStyle(.plain)
                .padding(.horizontal, 8)

                // 统计信息
                VStack(spacing: 8) {
                    Text("总览")
                        .font(.system(size: 12))
                        .foregroundColor(.secondary)

                    VStack(spacing: 6) {
                        InfoRow(title: "今日进度", value: "\(waterTracker.todayIntake)ml")
                        Divider()
                        InfoRow(title: "完成度", value: String(format: "%.0f%%", Double(waterTracker.todayIntake) / Double(waterTracker.dailyGoal) * 100))
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(8)
                }
                .padding(.horizontal, 8)
            }
            .padding(.vertical, 8)
        }
        .navigationTitle("设置")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct GoalButton: View {
    let goal: Int
    @Binding var tempGoal: Double

    var body: some View {
        Button(action: {
            tempGoal = Double(goal)
        }) {
            Text("\(goal)")
                .font(.system(size: 11, weight: .medium))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)
                .background(Int(tempGoal) == goal ? Color.blue : Color.gray.opacity(0.2))
                .foregroundColor(Int(tempGoal) == goal ? .white : .primary)
                .cornerRadius(6)
        }
        .buttonStyle(.plain)
    }
}

struct InfoRow: View {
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

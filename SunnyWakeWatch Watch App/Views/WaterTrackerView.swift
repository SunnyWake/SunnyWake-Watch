import SwiftUI

struct WaterTrackerView: View {
    @StateObject private var waterTracker = WaterTracker()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 12) {
                    // 今日进度环
                    ZStack {
                        Circle()
                            .stroke(Color.gray.opacity(0.3), lineWidth: 10)

                        Circle()
                            .trim(from: 0, to: min(CGFloat(waterTracker.todayIntake) / CGFloat(waterTracker.dailyGoal), 1.0))
                            .stroke(Color.blue, style: StrokeStyle(lineWidth: 10, lineCap: .round))
                            .rotationEffect(.degrees(-90))
                            .animation(.easeInOut, value: waterTracker.todayIntake)

                        VStack(spacing: 2) {
                            Text("\(waterTracker.todayIntake)")
                                .font(.system(size: 28, weight: .bold))
                            Text("/ \(waterTracker.dailyGoal)")
                                .font(.system(size: 10))
                                .foregroundColor(.secondary)
                        }
                    }
                    .frame(width: 120, height: 120)
                    .padding(.top, 8)

                    // 快捷添加按钮
                    HStack(spacing: 8) {
                        WaterButton(amount: 100, waterTracker: waterTracker)
                        WaterButton(amount: 250, waterTracker: waterTracker)
                        WaterButton(amount: 500, waterTracker: waterTracker)
                    }
                    .padding(.horizontal, 4)

                    // 导航按钮组
                    VStack(spacing: 8) {
                        NavigationLink(destination: WaterIntakeHistory(waterTracker: waterTracker)) {
                            Label("历史记录", systemImage: "chart.bar.fill")
                                .font(.system(size: 13))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 8)
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .cornerRadius(8)
                        }
                        .buttonStyle(.plain)

                        NavigationLink(destination: SettingsView(waterTracker: waterTracker)) {
                            Label("设置目标", systemImage: "gear")
                                .font(.system(size: 13))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 8)
                                .background(Color.gray.opacity(0.3))
                                .foregroundColor(.primary)
                                .cornerRadius(8)
                        }
                        .buttonStyle(.plain)
                    }
                    .padding(.horizontal, 8)

                    // 重置按钮
                    Button(action: {
                        waterTracker.resetToday()
                    }) {
                        Text("重置今日")
                            .font(.system(size: 12))
                            .foregroundColor(.red)
                    }
                    .padding(.bottom, 4)
                }
                .padding(.horizontal, 8)
            }
            .navigationTitle("喝水")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct WaterButton: View {
    let amount: Int
    @ObservedObject var waterTracker: WaterTracker

    var body: some View {
        Button(action: {
            waterTracker.addWater(amount: amount)
        }) {
            VStack(spacing: 4) {
                Image(systemName: "drop.fill")
                    .font(.system(size: 16))
                Text("\(amount)")
                    .font(.system(size: 11, weight: .semibold))
            }
            .frame(width: 55, height: 55)
            .background(Color.blue.opacity(0.2))
            .cornerRadius(8)
        }
        .buttonStyle(.plain)
    }
}

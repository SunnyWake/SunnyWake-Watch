import Foundation
import Combine

public class WaterTracker: ObservableObject {
    @Published var todayIntake: Int = 0
    @Published var dailyGoal: Int = 2000 {
        didSet {
            UserDefaults.standard.set(dailyGoal, forKey: goalKey)
        }
    }
    @Published private(set) var records: [WaterRecord] = []

    private let recordsKey = "waterRecords"
    private let goalKey = "dailyGoal"

    init() {
        loadRecords()
        loadGoal()
        updateTodayIntake()
    }

    private func loadGoal() {
        let savedGoal = UserDefaults.standard.integer(forKey: goalKey)
        if savedGoal > 0 {
            dailyGoal = savedGoal
        }
    }

    func addWater(amount: Int) {
        todayIntake += amount
        saveTodayRecord()
    }

    func resetToday() {
        todayIntake = 0
        saveTodayRecord()
    }

    private func saveTodayRecord() {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())

        if let index = records.firstIndex(where: { calendar.isDate($0.date, inSameDayAs: today) }) {
            records[index].amount = todayIntake
        } else {
            records.append(WaterRecord(date: today, amount: todayIntake))
        }

        saveRecords()
    }

    private func updateTodayIntake() {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())

        if let todayRecord = records.first(where: { calendar.isDate($0.date, inSameDayAs: today) }) {
            todayIntake = todayRecord.amount
        }
    }

    func getWeekHistory() -> [WaterRecord] {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        let weekAgo = calendar.date(byAdding: .day, value: -6, to: today)!

        return (0...6).map { dayOffset in
            let date = calendar.date(byAdding: .day, value: dayOffset, to: weekAgo)!
            return records.first(where: { calendar.isDate($0.date, inSameDayAs: date) }) ?? WaterRecord(date: date, amount: 0)
        }
    }

    func getMonthHistory() -> [WaterRecord] {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        let monthAgo = calendar.date(byAdding: .day, value: -29, to: today)!

        return (0...29).map { dayOffset in
            let date = calendar.date(byAdding: .day, value: dayOffset, to: monthAgo)!
            return records.first(where: { calendar.isDate($0.date, inSameDayAs: date) }) ?? WaterRecord(date: date, amount: 0)
        }
    }

    private func saveRecords() {
        if let encoded = try? JSONEncoder().encode(records) {
            UserDefaults.standard.set(encoded, forKey: recordsKey)
        }
    }

    private func loadRecords() {
        if let data = UserDefaults.standard.data(forKey: recordsKey),
        let decoded = try? JSONDecoder().decode([WaterRecord].self, from: data) {
            records = decoded
        }
    }
}
import Foundation

@main
struct WeeklyStatusChecks {
    static func main() {
        // A regular week in Seoul and a week with a DST transition in Los Angeles.
        checkWeek(timeZone: "Asia/Seoul")
        checkWeek(timeZone: "America/Los_Angeles")
        print("Weekly status boundaries passed in both time zones.")
    }

    private static func checkWeek(timeZone: String) {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(identifier: timeZone)!
        func date(_ day: Int, _ hour: Int = 0, _ minute: Int = 0, _ second: Int = 0) -> Date {
            calendar.date(from: DateComponents(year: 2026, month: 3, day: day, hour: hour, minute: minute, second: second))!
        }

        let module = UUID()
        let start = DailyStatus(moduleId: module, date: date(8), statusValue: -2)
        let lastMidnight = DailyStatus(moduleId: module, date: date(14), statusValue: 1)
        let lastNoon = DailyStatus(moduleId: module, date: date(14, 12), statusValue: 1)
        let lastSecond = DailyStatus(moduleId: module, date: date(14, 23, 59, 59), statusValue: 2)
        let nextStart = DailyStatus(moduleId: module, date: date(15), statusValue: -2)
        let previousEnd = DailyStatus(moduleId: module, date: date(7, 23, 59, 59), statusValue: -2)
        let otherModule = DailyStatus(moduleId: UUID(), date: date(14, 12), statusValue: -2)
        let all = [nextStart, lastSecond, otherModule, lastNoon, previousEnd, lastMidnight, start]
        let week = DataStore.weeklyStatuses(in: all, for: module, weekStartDate: date(8), calendar: calendar)
        guard week == [start, lastMidnight, lastNoon, lastSecond] else {
            print("FAIL \(timeZone): expected four records in sorted order including the entire last day; got \(week.count)")
            exit(1)
        }
        let followingWeek = DataStore.weeklyStatuses(in: all, for: module, weekStartDate: date(15), calendar: calendar)
        guard followingWeek == [nextStart] else {
            print("FAIL \(timeZone): the next week's first record must count exactly once")
            exit(1)
        }
    }
}

import Foundation

/// The wall clock in a zone, as the Time list shows and copies it.
public enum ZoneClock {
    /// Current wall clock in a zone, for the catalog's Time group.
    ///
    /// Labelled with the offset rather than an abbreviation: `PST` does not
    /// say how far from UTC it is, and the system only knows such names for a
    /// few zones anyway — it answers `GMT+9` for Tokyo. The offset is read at
    /// the given date, so a zone on daylight saving reads `UTC-7` in summer
    /// and `UTC-8` in winter.
    public static func currentTime(in timeZone: TimeZone, now: Date = Date()) -> String {
        "\(wallClock(now, in: timeZone)) \(utcOffsetLabel(of: timeZone, at: now))"
    }

    /// `UTC`, `UTC-8`, `UTC+5:30`.
    public static func utcOffsetLabel(of timeZone: TimeZone, at date: Date) -> String {
        let seconds = timeZone.secondsFromGMT(for: date)

        guard seconds != 0 else {
            return "UTC"
        }

        let sign = seconds < 0 ? "-" : "+"
        let minutes = abs(seconds) / 60
        let remainder = minutes % 60

        guard remainder != 0 else {
            return "UTC\(sign)\(minutes / 60)"
        }

        return String(format: "UTC%@%d:%02d", sign, minutes / 60, remainder)
    }

    /// Date and time without the offset that `currentTime` appends.
    public static func wallClock(_ date: Date, in timeZone: TimeZone) -> String {
        format(date, in: timeZone, as: "yyyy-MM-dd HH:mm:ss")
    }

    /// The time of day alone, for a row that names the day only when it
    /// differs from the one you are in.
    public static func clockFace(_ date: Date, in timeZone: TimeZone) -> String {
        format(date, in: timeZone, as: "HH:mm:ss")
    }

    /// `Tomorrow` or `Yesterday` when the zone's calendar day differs from
    /// the local one, nil on the same day. Zones up to 26 hours apart can be
    /// two days off, which reads as `+2 days`.
    public static func dayLabel(_ date: Date, in timeZone: TimeZone, localTimeZone: TimeZone) -> String? {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = timeZone
        let there = calendar.dateComponents([.year, .month, .day], from: date)
        calendar.timeZone = localTimeZone
        let here = calendar.dateComponents([.year, .month, .day], from: date)

        guard let thereDay = calendar.date(from: there),
              let hereDay = calendar.date(from: here),
              let shift = calendar.dateComponents([.day], from: hereDay, to: thereDay).day
        else {
            return nil
        }

        switch shift {
        case 0: return nil
        case 1: return "Tomorrow"
        case -1: return "Yesterday"
        default: return shift > 0 ? "+\(shift) days" : "\(shift) days"
        }
    }

    private static func format(_ date: Date, in timeZone: TimeZone, as pattern: String) -> String {
        let formatter = DateFormatter()
        formatter.calendar = Calendar(identifier: .gregorian)
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = timeZone
        formatter.dateFormat = pattern
        return formatter.string(from: date)
    }
}

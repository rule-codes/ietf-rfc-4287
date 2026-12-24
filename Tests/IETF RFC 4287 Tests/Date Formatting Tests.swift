import Binary
import Calendar_Gregorian
import Testing

@testable import IETF_RFC_4287

enum `Date Formatting Tests` {}

extension `Date Formatting Tests` {
    @Suite
    struct `RFC 3339 DateTime Tests` {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
        @Suite struct Integration {}
    }
}

extension `Date Formatting Tests`.`RFC 3339 DateTime Tests`.Unit {
    @Test(.timeLimit(.minutes(1))) func `create date time from components`() async throws {
        let time = try Calendar.Gregorian.Moment(year: 2021, month: 1, day: 1, hour: 0, minute: 0, second: 0)
        let dateTime = try IETF.RFC.`3339`.DateTime(time: time, offset: .utc)

        #expect(dateTime.time.year == 2021)
        #expect(dateTime.time.month == 1)
        #expect(dateTime.time.day == 1)
        #expect(dateTime.offset == IETF.RFC.`3339`.Offset.utc)
    }

    @Test(.timeLimit(.minutes(1))) func `parse RFC 3339 string`() async throws {
        let dateString = "2021-01-01T00:00:00Z"
        let dateTime = try IETF.RFC.`3339`.DateTime(dateString)

        #expect(dateTime.time.year == 2021)
        #expect(dateTime.time.month == 1)
        #expect(dateTime.time.day == 1)
        #expect(dateTime.offset == IETF.RFC.`3339`.Offset.utc)
    }

    @Test(.timeLimit(.minutes(1))) func `format RFC 3339 string`() async throws {
        let time = try Calendar.Gregorian.Moment(year: 2021, month: 1, day: 1, hour: 12, minute: 30, second: 45)
        let dateTime = try IETF.RFC.`3339`.DateTime(time: time, offset: .utc)

        let formatted = String(dateTime)

        #expect(formatted.contains("2021-01-01"))
        #expect(formatted.contains("T"))
        #expect(formatted.contains("12:30:45"))
    }

    @Test(.timeLimit(.minutes(1))) func `round trip date time formatting`() async throws {
        let time = try Calendar.Gregorian.Moment(year: 2021, month: 6, day: 15, hour: 14, minute: 30, second: 0)
        let original = try IETF.RFC.`3339`.DateTime(time: time, offset: .utc)

        let formatted = String(original)
        let parsed = try IETF.RFC.`3339`.DateTime(formatted)

        #expect(parsed.time.year == original.time.year)
        #expect(parsed.time.month == original.time.month)
        #expect(parsed.time.day == original.time.day)
        #expect(parsed.time.hour == original.time.hour)
        #expect(parsed.time.minute == original.time.minute)
    }

    @Test(.timeLimit(.minutes(1))) func `various RFC 3339 formats`() async throws {
        let formats = [
            "2021-01-01T00:00:00Z",
            "2021-01-01T00:00:00.000Z",
            "2021-01-01T12:30:45Z",
            "2021-12-31T23:59:59Z",
        ]

        for format in formats {
            let dateTime = try IETF.RFC.`3339`.DateTime(format)
            #expect(dateTime.time.year > 0)
        }
    }
}

#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Foundation
    import IETF_RFC_4287
    import Testing

    extension Allocations {
        @Test
        func `content kind through Codable`() throws {
            let encoder = JSONEncoder()
            let decoder = JSONDecoder()
            let data = try encoder.encode(IETF.RFC.`4287`.Content.Kind.html)
            Self.record("IETF.RFC.`4287`.Content.Kind.encode(to:)", expected: 3) {
                do { Benchmark.consume(try encoder.encode(IETF.RFC.`4287`.Content.Kind.html)) } catch {}
            }
            Self.record("IETF.RFC.`4287`.Content.Kind.init(from:)", expected: 5) {
                do { Benchmark.consume(try decoder.decode(IETF.RFC.`4287`.Content.Kind.self, from: data)) } catch {}
            }
        }

        @Test
        func `link relation through Codable`() throws {
            let encoder = JSONEncoder()
            let decoder = JSONDecoder()
            let data = try encoder.encode(IETF.RFC.`4287`.Link.Relation.alternate)
            Self.record("IETF.RFC.`4287`.Link.Relation.encode(to:)", expected: 3) {
                do { Benchmark.consume(try encoder.encode(IETF.RFC.`4287`.Link.Relation.alternate)) } catch {}
            }
            Self.record("IETF.RFC.`4287`.Link.Relation.init(from:)", expected: 5) {
                do { Benchmark.consume(try decoder.decode(IETF.RFC.`4287`.Link.Relation.self, from: data)) } catch {}
            }
        }

        @Test
        func `link through Codable`() throws {
            let encoder = JSONEncoder()
            let decoder = JSONDecoder()
            let link = IETF.RFC.`4287`.Link(href: "https://a.example/1", rel: .alternate)
            let data = try encoder.encode(link)
            Self.record("IETF.RFC.`4287`.Link.encode(to:)", expected: 9) {
                do { Benchmark.consume(try encoder.encode(link)) } catch {}
            }
            Self.record("IETF.RFC.`4287`.Link.init(from:)", expected: 15) {
                do { Benchmark.consume(try decoder.decode(IETF.RFC.`4287`.Link.self, from: data)) } catch {}
            }
        }

        @Test
        func `person through Codable`() throws {
            let encoder = JSONEncoder()
            let decoder = JSONDecoder()
            let person: IETF.RFC.`4287`.Person = "A"
            let data = try encoder.encode(person)
            Self.record("IETF.RFC.`4287`.Person.encode(to:)", expected: 7) {
                do { Benchmark.consume(try encoder.encode(person)) } catch {}
            }
            Self.record("IETF.RFC.`4287`.Person.init(from:)", expected: 10) {
                do { Benchmark.consume(try decoder.decode(IETF.RFC.`4287`.Person.self, from: data)) } catch {}
            }
        }
    }
#endif

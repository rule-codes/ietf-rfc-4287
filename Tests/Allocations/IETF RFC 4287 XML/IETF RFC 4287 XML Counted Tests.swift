#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_3339
    import IETF_RFC_3987
    import IETF_RFC_4287
    import IETF_RFC_4287_XML
    import Testing
    import W3C_XML

    extension Allocations {
        static func entry() throws -> IETF.RFC.`4287`.Entry {
            try IETF.RFC.`4287`.Entry(
                id: "https://a.example/1",
                title: "E",
                updated: try IETF.RFC.`3339`.DateTime("2026-11-05T00:00:00Z"),
                authors: ["A"],
                content: IETF.RFC.`4287`.Content(value: "C", type: .text)
            )
        }

        static func feed() throws -> IETF.RFC.`4287`.Feed {
            try IETF.RFC.`4287`.Feed(
                id: "https://a.example/",
                title: "T",
                updated: try IETF.RFC.`3339`.DateTime("2026-11-05T00:00:00Z"),
                authors: ["A"],
                entries: [try Self.entry()]
            )
        }

        @Test
        func `W3C.XML.Document.init(_:)`() throws {
            let feed = try Self.feed()
            Self.record("W3C.XML.Document.init(_:)", expected: 38) {
                do { Benchmark.consume(try W3C.XML.Document(feed)) } catch {}
            }
        }

        @Test
        func `W3C.XML.Element.init(_: IETF.RFC.4287.Feed)`() throws {
            let feed = try Self.feed()
            Self.record("W3C.XML.Element.init(_: IETF.RFC.`4287`.Feed)", expected: 38) {
                do { Benchmark.consume(try W3C.XML.Element(feed)) } catch {}
            }
        }

        @Test
        func `W3C.XML.Element.init(_: IETF.RFC.4287.Entry)`() throws {
            let entry = try Self.entry()
            Self.record("W3C.XML.Element.init(_: IETF.RFC.`4287`.Entry)", expected: 20) {
                do { Benchmark.consume(try W3C.XML.Element(entry)) } catch {}
            }
        }

        @Test
        func `W3C.XML.Element.init(_: IETF.RFC.4287.Source)`() {
            let source = IETF.RFC.`4287`.Source(title: "S")
            Self.record("W3C.XML.Element.init(_: IETF.RFC.`4287`.Source)", expected: 3) {
                do { Benchmark.consume(try W3C.XML.Element(source)) } catch {}
            }
        }

        @Test
        func `W3C.XML.Element.init(atom: String, _: IETF.RFC.4287.Person)`() {
            let person: IETF.RFC.`4287`.Person = "A"
            Self.record("W3C.XML.Element.init(atom: String, _: IETF.RFC.`4287`.Person)", expected: 2) {
                Benchmark.consume(W3C.XML.Element(atom: "author", person))
            }
        }

        @Test
        func `W3C.XML.Element.init(atom: String, _: IETF.RFC.4287.Text)`() {
            let text = IETF.RFC.`4287`.Text("T", type: .text)
            Self.record("W3C.XML.Element.init(atom: String, _: IETF.RFC.`4287`.Text)", expected: 2) {
                do { Benchmark.consume(try W3C.XML.Element(atom: "title", text)) } catch {}
            }
        }

        @Test
        func `W3C.XML.Element.init(_: IETF.RFC.4287.Content)`() {
            let content = IETF.RFC.`4287`.Content(value: "C", type: .text)
            Self.record("W3C.XML.Element.init(_: IETF.RFC.`4287`.Content)", expected: 2) {
                do { Benchmark.consume(try W3C.XML.Element(content)) } catch {}
            }
        }

        @Test
        func `W3C.XML.Element.init(_: IETF.RFC.4287.Link)`() {
            let link = IETF.RFC.`4287`.Link(href: "https://a.example/1", rel: .alternate)
            Self.record("W3C.XML.Element.init(_: IETF.RFC.`4287`.Link)", expected: 2) {
                Benchmark.consume(W3C.XML.Element(link))
            }
        }

        @Test
        func `W3C.XML.Element.init(_: IETF.RFC.4287.Category)`() {
            let category: IETF.RFC.`4287`.Category = "c"
            Self.record("W3C.XML.Element.init(_: IETF.RFC.`4287`.Category)", expected: 1) {
                Benchmark.consume(W3C.XML.Element(category))
            }
        }

        @Test
        func `W3C.XML.Element.init(_: IETF.RFC.4287.Generator)`() {
            let generator = IETF.RFC.`4287`.Generator(value: "G")
            Self.record("W3C.XML.Element.init(_: IETF.RFC.`4287`.Generator)", expected: 1) {
                Benchmark.consume(W3C.XML.Element(generator))
            }
        }
    }
#endif

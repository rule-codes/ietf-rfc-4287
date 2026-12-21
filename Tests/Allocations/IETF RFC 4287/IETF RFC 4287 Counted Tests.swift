#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_3339
    import IETF_RFC_3987
    import IETF_RFC_4287
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        static func updated() throws -> IETF.RFC.`3339`.DateTime {
            try IETF.RFC.`3339`.DateTime("2026-11-05T00:00:00Z")
        }

        struct Address: IETF.RFC.`3987`.IRI.Representable {
            let iri: IETF.RFC.`3987`.IRI
        }

        static func url() -> Address {
            Address(iri: "https://a.example/1")
        }

        @Test
        func `entry from an IRI`() throws {
            let updated = try Self.updated()
            let content = IETF.RFC.`4287`.Content(value: "A", type: .text)
            Self.record(
                "IETF.RFC.`4287`.Entry.init(id: IETF.RFC.`3987`.IRI, title: IETF.RFC.`4287`.Title, updated: IETF.RFC.`3339`.DateTime, authors: [IETF.RFC.`4287`.Author], content: IETF.RFC.`4287`.Content?, links: [IETF.RFC.`4287`.Link], categories: [IETF.RFC.`4287`.Category], contributors: [IETF.RFC.`4287`.Contributor], published: IETF.RFC.`3339`.DateTime?, rights: IETF.RFC.`4287`.Rights?, source: IETF.RFC.`4287`.Source?, summary: IETF.RFC.`4287`.Summary?, base: IETF.RFC.`3987`.IRI?, lang: IETF.RFC.`5646`.Tag?)",
                expected: 0
            ) {
                do { Benchmark.consume(try IETF.RFC.`4287`.Entry(id: "https://a.example/1", title: "T", updated: updated, content: content)) } catch {}
            }
        }

        @Test
        func `entry from an IRI representation`() throws {
            let updated = try Self.updated()
            let url = Self.url()
            let content = IETF.RFC.`4287`.Content(value: "A", type: .text)
            Self.record(
                "IETF.RFC.`4287`.Entry.init(id: some IETF.RFC.`3987`.IRI.Representable, title: IETF.RFC.`4287`.Title, updated: IETF.RFC.`3339`.DateTime, authors: [IETF.RFC.`4287`.Author], content: IETF.RFC.`4287`.Content?, links: [IETF.RFC.`4287`.Link], categories: [IETF.RFC.`4287`.Category], contributors: [IETF.RFC.`4287`.Contributor], published: IETF.RFC.`3339`.DateTime?, rights: IETF.RFC.`4287`.Rights?, source: IETF.RFC.`4287`.Source?, summary: IETF.RFC.`4287`.Summary?, base: IETF.RFC.`3987`.IRI?, lang: IETF.RFC.`5646`.Tag?)",
                expected: 0
            ) {
                do { Benchmark.consume(try IETF.RFC.`4287`.Entry(id: url, title: "T", updated: updated, content: content, base: nil as IETF.RFC.`3987`.IRI?)) } catch {}
            }
        }

        @Test
        func `feed from an IRI`() throws {
            let updated = try Self.updated()
            Self.record(
                "IETF.RFC.`4287`.Feed.init(id: IETF.RFC.`3987`.IRI, title: IETF.RFC.`4287`.Title, updated: IETF.RFC.`3339`.DateTime, authors: [IETF.RFC.`4287`.Author], entries: [IETF.RFC.`4287`.Entry], links: [IETF.RFC.`4287`.Link], categories: [IETF.RFC.`4287`.Category], contributors: [IETF.RFC.`4287`.Contributor], generator: IETF.RFC.`4287`.Generator?, icon: IETF.RFC.`3987`.IRI?, logo: IETF.RFC.`3987`.IRI?, rights: IETF.RFC.`4287`.Rights?, subtitle: IETF.RFC.`4287`.Subtitle?, base: IETF.RFC.`3987`.IRI?, lang: IETF.RFC.`5646`.Tag?)",
                expected: 0
            ) {
                do { Benchmark.consume(try IETF.RFC.`4287`.Feed(id: "https://a.example/", title: "T", updated: updated)) } catch {}
            }
        }

        @Test
        func `feed from an IRI representation`() throws {
            let updated = try Self.updated()
            let url = Self.url()
            Self.record(
                "IETF.RFC.`4287`.Feed.init(id: some IETF.RFC.`3987`.IRI.Representable, title: IETF.RFC.`4287`.Title, updated: IETF.RFC.`3339`.DateTime, authors: [IETF.RFC.`4287`.Author], entries: [IETF.RFC.`4287`.Entry], links: [IETF.RFC.`4287`.Link], categories: [IETF.RFC.`4287`.Category], contributors: [IETF.RFC.`4287`.Contributor], generator: IETF.RFC.`4287`.Generator?, icon: IETF.RFC.`3987`.IRI?, logo: IETF.RFC.`3987`.IRI?, rights: IETF.RFC.`4287`.Rights?, subtitle: IETF.RFC.`4287`.Subtitle?, base: IETF.RFC.`3987`.IRI?, lang: IETF.RFC.`5646`.Tag?)",
                expected: 0
            ) {
                do { Benchmark.consume(try IETF.RFC.`4287`.Feed(id: url, title: "T", updated: updated, base: nil as IETF.RFC.`3987`.IRI?)) } catch {}
            }
        }

        @Test
        func `content from an IRI representation`() throws {
            let url = Self.url()
            Self.record(
                "IETF.RFC.`4287`.Content.init(src: some IETF.RFC.`3987`.IRI.Representable, type: Kind, base: IETF.RFC.`3987`.IRI?, lang: IETF.RFC.`5646`.Tag?)",
                expected: 0
            ) {
                Benchmark.consume(IETF.RFC.`4287`.Content(src: url, type: .text, base: nil as IETF.RFC.`3987`.IRI?))
            }
        }

        @Test
        func `link from an IRI representation`() throws {
            let url = Self.url()
            Self.record(
                "IETF.RFC.`4287`.Link.init(href: some IETF.RFC.`3987`.IRI.Representable, rel: Relation?, type: String?, hreflang: String?, title: String?, length: Cardinal?, base: IETF.RFC.`3987`.IRI?, lang: IETF.RFC.`5646`.Tag?)",
                expected: 0
            ) {
                Benchmark.consume(IETF.RFC.`4287`.Link(href: url, rel: .alternate, base: nil as IETF.RFC.`3987`.IRI?))
            }
        }

        @Test
        func `content from raw bytes`() throws {
            let media = try IETF.RFC.`9110`.MediaType("image/png")
            let bytes: [UInt8] = [1, 2, 3]
            Self.record("IETF.RFC.`4287`.Content.init(rawBytes:mediaType:base:lang:)", expected: 1) {
                Benchmark.consume(IETF.RFC.`4287`.Content(rawBytes: bytes, mediaType: media))
            }
        }
    }
#endif

#if W3CXML
    import Calendar_Gregorian
    import Cardinal
    import Foundation
    import IETF_RFC_2822
    import IETF_RFC_4287
    import IETF_RFC_4287_XML
    import IETF_RFC_5646
    import IETF_RFC_9110
    import Testing
    import Version
    import W3C_XML

    @Suite
    struct `Whole Feed Tests` {
        static func updated() throws -> IETF.RFC.`3339`.DateTime {
            try IETF.RFC.`3339`.DateTime(time: try Calendar.Gregorian.Moment(year: 2026, month: 12, day: 22, hour: 0, minute: 0, second: 0), offset: .utc)
        }

        static func feed() throws -> IETF.RFC.`4287`.Feed {
            let lang = try IETF.RFC.`5646`.Tag("nl")
            let email = try IETF.RFC.`2822`.AddrSpec(ascii: "redactie@rule.law".utf8.map { Byte($0) })
            let author = IETF.RFC.`4287`.Author(name: "Redactie", uri: "https://rule.law/redactie", email: email, base: "https://rule.law/", lang: lang)
            let contributor = IETF.RFC.`4287`.Contributor(name: "Lezer", uri: "https://rule.law/lezer", email: email, base: "https://rule.law/", lang: lang)
            let category = IETF.RFC.`4287`.Category(term: "wet", scheme: "https://rule.law/soorten", label: "Wet", base: "https://rule.law/", lang: lang)
            let link = IETF.RFC.`4287`.Link(
                href: "https://rule.law/stuk.pdf",
                rel: .enclosure,
                type: "application/pdf",
                hreflang: "nl",
                title: "Tekst",
                length: 5,
                base: "https://rule.law/",
                lang: lang
            )
            let generator = IETF.RFC.`4287`.Generator(
                value: "rule.codes",
                uri: "https://rule.codes/",
                version: Version.Opaque("1"),
                base: "https://rule.law/",
                lang: lang
            )
            let rights = IETF.RFC.`4287`.Rights("CC0", base: "https://rule.law/", lang: lang)
            let subtitle = IETF.RFC.`4287`.Subtitle("Nieuws", base: "https://rule.law/", lang: lang)
            let source = IETF.RFC.`4287`.Source(
                authors: [author],
                categories: [category],
                contributors: [contributor],
                generator: generator,
                icon: "https://rule.law/icon.png",
                id: "https://rule.law/bron",
                links: [link],
                logo: "https://rule.law/logo.png",
                rights: rights,
                subtitle: subtitle,
                title: "Bron",
                updated: try updated(),
                base: "https://rule.law/",
                lang: lang
            )
            let entry = try IETF.RFC.`4287`.Entry(
                id: "https://rule.law/stuk",
                title: "Stuk",
                updated: try updated(),
                authors: [author],
                content: IETF.RFC.`4287`.Content(src: "https://rule.law/stuk.pdf", type: .media(try IETF.RFC.`9110`.MediaType("application/pdf"))),
                links: [link],
                categories: [category],
                contributors: [contributor],
                published: try updated(),
                rights: rights,
                source: source,
                summary: IETF.RFC.`4287`.Summary("Kort", base: "https://rule.law/", lang: lang),
                base: "https://rule.law/",
                lang: lang
            )
            return try IETF.RFC.`4287`.Feed(
                id: "https://rule.law/feed",
                title: IETF.RFC.`4287`.Title("Alles", base: "https://rule.law/", lang: lang),
                updated: try updated(),
                authors: [author],
                entries: [entry],
                links: [link],
                categories: [category],
                contributors: [contributor],
                generator: generator,
                icon: "https://rule.law/icon.png",
                logo: "https://rule.law/logo.png",
                rights: rights,
                subtitle: subtitle,
                base: "https://rule.law/",
                lang: lang
            )
        }

        static func child(_ name: String, of element: W3C.XML.Element) throws -> W3C.XML.Element {
            try #require(element.children.first { $0.name.local == name })
        }

        static func attributes(_ element: W3C.XML.Element) -> [String: String] {
            Dictionary(element.attributes.map { ($0.name.local, $0.value) }, uniquingKeysWith: { first, _ in first })
        }

        @Test
        func `every part of a feed, of an entry and of its source is written as its Atom element`() throws {
            let root = try W3C.XML.Document(W3C.XML.Document(Self.feed()).encode()).root
            let entry = try Self.child("entry", of: root)
            let source = try Self.child("source", of: entry)
            let shared: Set<String> = [
                "author", "category", "contributor", "generator", "icon", "id", "link", "logo", "rights", "subtitle", "title", "updated",
            ]
            #expect(Set(root.children.map(\.name.local)) == shared.union(["entry"]))
            #expect(Set(source.children.map(\.name.local)) == shared)
            #expect(
                Set(entry.children.map(\.name.local))
                    == ["author", "category", "content", "contributor", "id", "link", "published", "rights", "source", "summary", "title", "updated"]
            )
            let link = Self.attributes(try Self.child("link", of: root))
            #expect(link["href"] == "https://rule.law/stuk.pdf")
            #expect(link["rel"] == "enclosure")
            #expect(link["type"] == "application/pdf")
            #expect(link["hreflang"] == "nl")
            #expect(link["title"] == "Tekst")
            #expect(link["length"] == "5")
            #expect(link["lang"] == "nl")
            let category = Self.attributes(try Self.child("category", of: root))
            #expect(category["term"] == "wet")
            #expect(category["scheme"] == "https://rule.law/soorten")
            #expect(category["label"] == "Wet")
            let generator = try Self.child("generator", of: root)
            #expect(Self.attributes(generator)["uri"] == "https://rule.codes/")
            #expect(Self.attributes(generator)["version"] == "1")
            #expect(generator.textContent == "rule.codes")
            let author = try Self.child("author", of: root)
            #expect(try Self.child("name", of: author).textContent == "Redactie")
            #expect(try Self.child("uri", of: author).textContent == "https://rule.law/redactie")
            #expect(try Self.child("email", of: author).textContent == "redactie@rule.law")
            let content = Self.attributes(try Self.child("content", of: entry))
            #expect(content["type"] == "application/pdf")
            #expect(content["src"] == "https://rule.law/stuk.pdf")
        }

        @Test
        func `a feed with every part survives being coded and decoded`() throws {
            let feed = try Self.feed()
            let data = try JSONEncoder().encode(feed)
            #expect(try JSONDecoder().decode(IETF.RFC.`4287`.Feed.self, from: data) == feed)
        }

        @Test
        func `authors, contributors and text constructs answer with what their person or text holds`() throws {
            let feed = try Self.feed()
            let author = try #require(feed.authors.first)
            let contributor = try #require(feed.contributors.first)
            #expect(author.name == "Redactie")
            #expect(author.uri == author.person.uri)
            #expect(author.email?.description == "redactie@rule.law")
            #expect(author.base == author.person.base)
            #expect(author.lang?.value == "nl")
            #expect(contributor.name == "Lezer")
            #expect(contributor.uri == contributor.person.uri)
            #expect(contributor.email?.description == "redactie@rule.law")
            #expect(contributor.base == contributor.person.base)
            #expect(contributor.lang?.value == "nl")
            #expect(feed.title.value == "Alles")
            #expect(feed.title.type == .text)
            #expect(feed.title.base == "https://rule.law/")
            #expect(feed.title.lang?.value == "nl")
            #expect(feed.rights?.value == "CC0")
            #expect(feed.rights?.type == .text)
            #expect(feed.rights?.base == "https://rule.law/")
            #expect(feed.rights?.lang?.value == "nl")
            #expect(feed.subtitle?.value == "Nieuws")
            #expect(feed.subtitle?.type == .text)
            #expect(feed.subtitle?.base == "https://rule.law/")
            #expect(feed.subtitle?.lang?.value == "nl")
            let summary = try #require(feed.entries.first?.summary)
            #expect(summary.value == "Kort")
            #expect(summary.type == .text)
            #expect(summary.base == "https://rule.law/")
            #expect(summary.lang?.value == "nl")
        }

        @Test
        func `a string literal is plain text or a name, and a wrapper keeps the construct it is given`() {
            let text: IETF.RFC.`4287`.Text = "a"
            let rights: IETF.RFC.`4287`.Rights = "a"
            let subtitle: IETF.RFC.`4287`.Subtitle = "a"
            let summary: IETF.RFC.`4287`.Summary = "a"
            let author: IETF.RFC.`4287`.Author = "b"
            let contributor: IETF.RFC.`4287`.Contributor = "b"
            #expect(rights == IETF.RFC.`4287`.Rights(text))
            #expect(subtitle == IETF.RFC.`4287`.Subtitle(text))
            #expect(summary == IETF.RFC.`4287`.Summary(text))
            #expect(IETF.RFC.`4287`.Title(text).text == text)
            #expect(text.type == .text)
            #expect(author == IETF.RFC.`4287`.Author(IETF.RFC.`4287`.Person(name: "b")))
            #expect(contributor == IETF.RFC.`4287`.Contributor(IETF.RFC.`4287`.Person(name: "b")))
        }

        @Test
        func `raw bytes are carried as base64 and ask for a summary`() throws {
            let content = IETF.RFC.`4287`.Content(rawBytes: [1, 2, 3], mediaType: try IETF.RFC.`9110`.MediaType("application/pdf"))
            #expect(content.value == "AQID")
            #expect(content.requiresBase64Encoding)
        }

        @Test
        func `content held elsewhere needs a summary, and entries with authors need none on the feed`() throws {
            #expect(throws: (any Swift.Error).self) {
                _ = try IETF.RFC.`4287`.Entry(
                    id: "https://rule.law/stuk",
                    title: "Stuk",
                    updated: try Self.updated(),
                    content: IETF.RFC.`4287`.Content(src: "https://rule.law/stuk.pdf")
                )
            }
            let signed = try IETF.RFC.`4287`.Entry(
                id: "https://rule.law/stuk",
                title: "Stuk",
                updated: try Self.updated(),
                authors: ["a"],
                content: IETF.RFC.`4287`.Content(value: "x")
            )
            let feed = try IETF.RFC.`4287`.Feed(id: "https://rule.law/feed", title: "Feed", updated: try Self.updated(), entries: [signed])
            #expect(feed.authors.isEmpty)
        }

        @Test
        func `only a link without a relation or marked alternate is an alternate`() {
            #expect(IETF.RFC.`4287`.Link(href: "https://rule.law/").isAlternate)
            #expect(IETF.RFC.`4287`.Link(href: "https://rule.law/", rel: .alternate).isAlternate)
            #expect(!IETF.RFC.`4287`.Link(href: "https://rule.law/", rel: .related).isAlternate)
        }

        @Test
        func `an XHTML div that stands alone among white space is not wrapped again`() throws {
            let summary = IETF.RFC.`4287`.Summary("\n  <div><p>x</p></div>\n", type: .xhtml)
            let written = try W3C.XML.Element(atom: "summary", summary.text)
            let division = try #require(written.children.first)
            #expect(division.children.map(\.name.local) == ["p"])
        }
    }
#endif

#if W3CXML
    import IETF_RFC_2822
    import IETF_RFC_4287
    import IETF_RFC_4287_XML
    import IETF_RFC_5646
    import IETF_RFC_9110
    import Testing
    import Version
    import W3C_XML

    @Suite struct `IETF.RFC.4287+W3C.XML.Element Tests` {
        static let brief = """
            <?xml version="1.0" encoding="utf-8"?>
            <feed xmlns="http://www.w3.org/2005/Atom">

              <title>Example Feed</title>
              <link href="http://example.org/"/>
              <updated>2003-12-13T18:30:02Z</updated>
              <author>
                <name>John Doe</name>
              </author>
              <id>urn:uuid:60a76c80-d399-11d9-b93C-0003939e0af6</id>

              <entry>
                <title>Atom-Powered Robots Run Amok</title>
                <link href="http://example.org/2003/12/13/atom03"/>
                <id>urn:uuid:1225c695-cfb8-4ebb-aaaa-80da344efa6a</id>
                <updated>2003-12-13T18:30:02Z</updated>
                <summary>Some text.</summary>
              </entry>

            </feed>
            """

        static let extensive = """
            <?xml version="1.0" encoding="utf-8"?>
            <feed xmlns="http://www.w3.org/2005/Atom">
              <title type="text">dive into mark</title>
              <subtitle type="html">
                A &lt;em&gt;lot&lt;/em&gt; of effort
                went into making this effortless
              </subtitle>
              <updated>2005-07-31T12:29:29Z</updated>
              <id>tag:example.org,2003:3</id>
              <link rel="alternate" type="text/html"
               hreflang="en" href="http://example.org/"/>
              <link rel="self" type="application/atom+xml"
               href="http://example.org/feed.atom"/>
              <rights>Copyright (c) 2003, Mark Pilgrim</rights>
              <generator uri="http://www.example.com/" version="1.0">
                Example Toolkit
              </generator>
              <entry>
                <title>Atom draft-07 snapshot</title>
                <link rel="alternate" type="text/html"
                 href="http://example.org/2005/04/02/atom"/>
                <link rel="enclosure" type="audio/mpeg" length="1337"
                 href="http://example.org/audio/ph34r_my_podcast.mp3"/>
                <id>tag:example.org,2003:3.2397</id>
                <updated>2005-07-31T12:29:29Z</updated>
                <published>2003-12-13T08:29:29-04:00</published>
                <author>
                  <name>Mark Pilgrim</name>
                  <uri>http://example.org/</uri>
                  <email>f8dy@example.com</email>
                </author>
                <contributor>
                  <name>Sam Ruby</name>
                </contributor>
                <contributor>
                  <name>Joe Gregorio</name>
                </contributor>
                <content type="xhtml" xml:lang="en"
                 xml:base="http://diveintomark.org/">
                  <div xmlns="http://www.w3.org/1999/xhtml">
                    <p><i>[Update: The Atom draft is finished.]</i></p>
                  </div>
                </content>
              </entry>
            </feed>
            """

        static func document(_ text: String, base: IETF.RFC.`3987`.IRI? = nil, _ report: inout IETF.RFC.`4287`.Report) throws -> IETF.RFC.`4287`.Document {
            try IETF.RFC.`4287`.Document(W3C.XML.Document(text), base: base, report: &report)
        }

        static func feed(_ text: String, _ report: inout IETF.RFC.`4287`.Report) throws -> IETF.RFC.`4287`.Feed {
            guard case .feed(let feed) = try document(text, &report) else { throw IETF.RFC.`4287`.Error.unexpectedElement("entry") }
            return feed
        }

        static func wrapped(_ parts: String, entry: String = "", attributes: String = "") -> String {
            """
            <feed xmlns="http://www.w3.org/2005/Atom" xmlns:m="urn:m" \(attributes)><id>urn:f</id><title>F</title>\
            <updated>2026-12-23T00:00:00Z</updated><author><name>A</name></author>\(parts)\
            <entry><id>urn:e</id><title>E</title><updated>2026-12-23T00:00:00Z</updated>\
            <link href="http://a.example/e"/>\(entry)</entry></feed>
            """
        }

        static func content(_ text: String) throws -> IETF.RFC.`4287`.Content? {
            var report = IETF.RFC.`4287`.Report()
            let content = try feed(wrapped("", entry: text), &report).entries[0].content
            #expect(report == IETF.RFC.`4287`.Report())
            return content
        }
    }

    extension `IETF.RFC.4287+W3C.XML.Element Tests` {
        @Test
        func `the brief example of section 1.1 is read, and written back the same`() throws {
            var report = IETF.RFC.`4287`.Report()
            let feed = try Self.feed(Self.brief, &report)
            #expect(report == IETF.RFC.`4287`.Report())
            #expect(feed.title == "Example Feed")
            #expect(feed.links == [IETF.RFC.`4287`.Link(href: "http://example.org/")])
            #expect(feed.authors == ["John Doe"])
            #expect(feed.id == "urn:uuid:60a76c80-d399-11d9-b93C-0003939e0af6")
            #expect(feed.updated.description == "2003-12-13T18:30:02Z")
            #expect(feed.entries.map(\.title) == ["Atom-Powered Robots Run Amok"])
            #expect(feed.entries.map(\.summary) == ["Some text."])
            #expect(try IETF.RFC.`4287`.Feed(W3C.XML.Element(feed), report: &report) == feed)
        }

        @Test
        func `the extensive example of section 1.1 is read, and written back the same`() throws {
            var report = IETF.RFC.`4287`.Report()
            let feed = try Self.feed(Self.extensive, &report)
            #expect(report == IETF.RFC.`4287`.Report())
            #expect(feed.subtitle?.type == .html)
            #expect(feed.subtitle?.value.contains("A <em>lot</em> of effort") == true)
            #expect(feed.links.map(\.rel) == [.alternate, .`self`])
            #expect(feed.links[0].hreflang == "en")
            #expect(feed.rights == "Copyright (c) 2003, Mark Pilgrim")
            #expect(feed.generator?.uri == "http://www.example.com/")
            #expect(feed.generator?.version?.value == "1.0")
            #expect(feed.generator?.value.contains("Example Toolkit") == true)
            let entry = try #require(feed.entries.first)
            #expect(entry.links[1].rel == .enclosure)
            #expect(entry.links[1].length == 1337)
            #expect(entry.published?.description == "2003-12-13T08:29:29-04:00")
            #expect(entry.authors[0].uri == "http://example.org/")
            #expect(entry.authors[0].email?.description == "f8dy@example.com")
            #expect(entry.contributors == ["Sam Ruby", "Joe Gregorio"])
            let content = try #require(entry.content)
            #expect(content.type == .xhtml)
            #expect(content.lang?.value == "en")
            #expect(content.base == "http://diveintomark.org/")
            #expect(content.value?.contains("<p><i>[Update: The Atom draft is finished.]</i></p>") == true)
            #expect(try IETF.RFC.`4287`.Feed(W3C.XML.Element(feed), report: &report) == feed)
        }

        @Test
        func `a value of each type is read from the element that is written for it`() throws {
            var report = IETF.RFC.`4287`.Report()
            let feed = try `Whole Feed Tests`.feed()
            let entry = feed.entries[0]
            let source = try #require(entry.source)
            let generator = try #require(feed.generator)
            #expect(try IETF.RFC.`4287`.Feed(W3C.XML.Element(feed), report: &report) == feed)
            #expect(try IETF.RFC.`4287`.Entry(W3C.XML.Element(entry), report: &report) == entry)
            #expect(try IETF.RFC.`4287`.Source(W3C.XML.Element(source), report: &report) == source)
            let person = feed.authors[0].person
            #expect(try IETF.RFC.`4287`.Person(W3C.XML.Element(atom: "author", person), report: &report) == person)
            #expect(try IETF.RFC.`4287`.Category(W3C.XML.Element(feed.categories[0]), report: &report) == feed.categories[0])
            #expect(try IETF.RFC.`4287`.Link(W3C.XML.Element(feed.links[0]), report: &report) == feed.links[0])
            #expect(try IETF.RFC.`4287`.Generator(W3C.XML.Element(generator), report: &report) == generator)
            for text in [IETF.RFC.`4287`.Text(" a < b "), IETF.RFC.`4287`.Text("<p>x &amp; y</p>", type: .html), IETF.RFC.`4287`.Text("a <b>c</b>&amp;", type: .xhtml)] {
                #expect(try IETF.RFC.`4287`.Text(W3C.XML.Element(atom: "title", text), report: &report) == text)
            }
            let contents = [
                IETF.RFC.`4287`.Content(value: "a < b"), IETF.RFC.`4287`.Content(value: "<br>", type: .html),
                IETF.RFC.`4287`.Content(value: "<p>x</p>", type: .xhtml), try #require(entry.content),
                IETF.RFC.`4287`.Content(value: #"<g xmlns="urn:g"><h/></g>"#, type: .media(try .init("image/svg+xml"))),
                IETF.RFC.`4287`.Content(value: "a,b", type: .media(try .init("text/csv"))),
                IETF.RFC.`4287`.Content(rawBytes: [1, 2, 3], mediaType: try .init("image/png")),
            ]
            for content in contents {
                #expect(try IETF.RFC.`4287`.Content(W3C.XML.Element(content), report: &report) == content)
            }
            #expect(report == IETF.RFC.`4287`.Report())
        }

        @Test
        func `a document has a feed or an entry at its root, in the namespace of Atom`() throws {
            var report = IETF.RFC.`4287`.Report()
            let feed = try `Whole Feed Tests`.feed()
            for document in [IETF.RFC.`4287`.Document.feed(feed), .entry(feed.entries[0])] {
                let text = String(decoding: try W3C.XML.Document(document).encode(), as: UTF8.self)
                #expect(try Self.document(text, &report) == document)
            }
            #expect(report == IETF.RFC.`4287`.Report())
            for (text, name) in [("<rss/>", "rss"), ("<feed/>", "feed"), (#"<link xmlns="http://www.w3.org/2005/Atom"/>"#, "link")] {
                #expect(throws: IETF.RFC.`4287`.Error.unexpectedElement(name)) { try Self.document(text, &report) }
            }
            #expect(throws: IETF.RFC.`4287`.Error.unexpectedElement("title")) { try IETF.RFC.`4287`.Link(W3C.XML.Element(name: "title"), report: &report) }
        }

        @Test
        func `Atom elements may have a prefix`() throws {
            var report = IETF.RFC.`4287`.Report()
            let text = """
                <a:entry xmlns:a="http://www.w3.org/2005/Atom" xmlns:h="http://www.w3.org/1999/xhtml"><a:id>urn:e</a:id>\
                <a:title type="xhtml"><h:div>a <h:b>c</h:b></h:div></a:title><a:updated>2026-12-23T00:00:00Z</a:updated>\
                <a:content>x</a:content></a:entry>
                """
            guard case .entry(let entry) = try Self.document(text, &report) else { return #expect(Bool(false)) }
            #expect(entry.title.value == "a <b>c</b>")
            #expect(report == IETF.RFC.`4287`.Report())
        }
    }

    extension `IETF.RFC.4287+W3C.XML.Element Tests` {
        @Test
        func `content is read in each of its forms`() throws {
            #expect(try Self.content("<content>a &lt; b</content>") == IETF.RFC.`4287`.Content(value: "a < b"))
            #expect(try Self.content(#"<content type="html">&lt;br></content>"#) == IETF.RFC.`4287`.Content(value: "<br>", type: .html))
            let xhtml = #"<content type="xhtml"><div xmlns="http://www.w3.org/1999/xhtml"><p>x<br/></p></div></content>"#
            #expect(try Self.content(xhtml) == IETF.RFC.`4287`.Content(value: "<p>x<br/></p>", type: .xhtml))
            let xml = try Self.content(#"<content type="application/m+xml"><m:x a="1"><m:y/></m:x></content>"#)
            #expect(xml?.value == #"<m:x xmlns:m="urn:m" a="1"><m:y/></m:x>"#)
            let binary = "<summary>s</summary><content type=\"image/png\">\nAQID\n</content>"
            #expect(try Self.content(binary)?.value == "\nAQID\n")
            let spaced = "<summary>s</summary><content type=\"image/png\">\n  AQ ID\n\tBAU=\n</content>"
            #expect(try Self.content(spaced)?.value == "\n  AQ ID\n\tBAU=\n")
            let elsewhere = try Self.content(#"<summary>s</summary><content type="image/png" src="http://a.example/p.png"/>"#)
            #expect(elsewhere?.src == "http://a.example/p.png")
            #expect(elsewhere?.value == nil)
        }

        @Test
        func `other markup inside XHTML keeps its namespaces, and a div in a div stays`() throws {
            let vector = """
                <content type="xhtml"><h:div xmlns:h="http://www.w3.org/1999/xhtml"><svg xmlns="urn:svg"><h:p>a</h:p></svg>\
                <m:x/></h:div></content>
                """
            #expect(
                try Self.content(vector)?.value
                    == #"<svg xmlns="urn:svg"><p xmlns="http://www.w3.org/1999/xhtml">a</p></svg><m:x xmlns:m="urn:m"/>"#
            )
            let nested = #"<content type="xhtml"><div xmlns="http://www.w3.org/1999/xhtml"><div><p/></div></div></content>"#
            let content = try #require(try Self.content(nested))
            let division = try #require(try W3C.XML.Element(content).children.first)
            #expect(division.children.map(\.name.local) == ["div"])
        }

        @Test
        func `relative addresses are resolved against the bases around them`() throws {
            var report = IETF.RFC.`4287`.Report()
            let text = Self.wrapped(
                #"<icon>i.png</icon><link rel="self" href="?p=2"/>"#,
                entry: #"<link xml:base="deep/" href="x"/><category term="t" scheme="/s"/>"#,
                attributes: #"xml:base="/blog/" xml:lang="nl""#
            ).replacing("<entry>", with: #"<entry xml:base="2026/" xml:lang="en">"#)
            guard case .feed(let feed) = try Self.document(text, base: "http://a.example/feed", &report) else {
                return #expect(Bool(false))
            }
            #expect(feed.base == "http://a.example/blog/")
            #expect(feed.icon == "http://a.example/blog/i.png")
            #expect(feed.links[0].href == "http://a.example/blog/?p=2")
            #expect(feed.lang?.value == "nl")
            #expect(feed.entries[0].base == "http://a.example/blog/2026/")
            #expect(feed.entries[0].lang?.value == "en")
            #expect(feed.entries[0].links[1].base == "http://a.example/blog/2026/deep/")
            #expect(feed.entries[0].links[1].href == "http://a.example/blog/2026/deep/x")
            #expect(feed.entries[0].categories[0].scheme == "http://a.example/s")
            #expect(feed.entries[0].title.lang == nil)
            #expect(report == IETF.RFC.`4287`.Report())
        }

        @Test
        func `a registered relation is the same by name and by address`() throws {
            var report = IETF.RFC.`4287`.Report()
            let element = W3C.XML.Element(
                name: "link",
                attributes: [
                    .init(name: "href", value: "http://a.example/"),
                    .init(name: "rel", value: "http://www.iana.org/assignments/relation/alternate"),
                ]
            )
            #expect(try IETF.RFC.`4287`.Link(element, report: &report).isAlternate)
        }
    }

    extension `IETF.RFC.4287+W3C.XML.Element Tests` {
        @Test(arguments: ["id", "title", "updated"])
        func `a feed without an id, title or updated time is refused by the name of what is missing`(name: String) {
            var report = IETF.RFC.`4287`.Report()
            let parts = ["id": "<id>urn:f</id>", "title": "<title>F</title>", "updated": "<updated>2026-12-23T00:00:00Z</updated>"]
            let text = parts.filter { $0.key != name }.values.joined()
            #expect(throws: IETF.RFC.`4287`.Error.missingRequiredElement(name)) {
                try Self.document(#"<feed xmlns="http://www.w3.org/2005/Atom">\#(text)</feed>"#, &report)
            }
        }

        @Test
        func `a feed is refused for a required element that cannot be read, or for want of authors`() {
            var report = IETF.RFC.`4287`.Report()
            let text = Self.wrapped("")
            #expect(throws: IETF.RFC.`4287`.Error.invalidElementValue("updated", "today")) {
                try Self.document(text.replacing("2026-12-23T00:00:00Z", with: "today", maxReplacements: 1), &report)
            }
            #expect(throws: IETF.RFC.`4287`.Error.invalidElementValue("id", "f")) {
                try Self.document(text.replacing("urn:f", with: "f"), base: "http://a.example/", &report)
            }
            #expect(throws: IETF.RFC.`4287`.Error.feedRequiresAuthors) {
                try Self.document(text.replacing("<author><name>A</name></author>", with: ""), &report)
            }
        }

        @Test
        func `an entry that breaks the rules is left out and reported, and the others stay`() throws {
            var report = IETF.RFC.`4287`.Report()
            let head = "<id>urn:x</id><title>X</title><updated>2026-12-23T00:00:00Z</updated>"
            let feed = try Self.feed(
                Self.wrapped(
                    "<entry><title>X</title></entry><entry>\(head)</entry><entry>\(head)<content src=\"http://a.example/\"/></entry>"
                ),
                &report
            )
            #expect(feed.entries.map(\.id) == ["urn:e"])
            #expect(
                report.omissions.map(\.reason) == [
                    .missingRequiredElement("id"), .entryRequiresContentOrAlternateLink, .missingRequiredElement("summary"),
                ]
            )
            #expect(report.omissions.map(\.path) == [0, 1, 2].map { [.init("feed"), .init("entry", position: $0)] })
        }

        @Test(
            arguments: [
                ("<link/>", .missingRequiredElement("link/@href")), ("<category/>", .missingRequiredElement("category/@term")),
                ("<contributor/>", .missingRequiredElement("name")), ("<title>T</title>", .repeatedElement("title")),
                ("<content>c</content>", .unexpectedElement("content")), ("<icon>i</icon>", .invalidElementValue("icon", "i")),
                (#"<link href="urn:a" length="x"/>"#, .invalidElementValue("link/@length", "x")),
                (#"<rights type="x">r</rights>"#, .invalidElementValue("rights/@type", "x")),
                (#"<rights type="xhtml">r</rights>"#, .missingRequiredElement("rights/div")),
                ("<contributor><name>n</name><email>x</email></contributor>", .invalidElementValue("email", "x")),
                (#"<rights xml:lang="?">r</rights>"#, .invalidElementValue("xml:lang", "?")),
                (#"<rights xml:base="b">r</rights>"#, .invalidElementValue("xml:base", "b")),
                ("<rights>r<id/></rights>", .unexpectedElement("id")),
            ] as [(String, IETF.RFC.`4287`.Error)]
        )
        func `an optional part that cannot be read is left out and reported`(part: String, reason: IETF.RFC.`4287`.Error) throws {
            var report = IETF.RFC.`4287`.Report()
            #expect(try Self.feed(Self.wrapped(part), &report).entries.count == 1)
            #expect(report.omissions.map(\.reason) == [reason])
        }

        @Test(
            arguments: [
                (#"<content type="nonsense">c</content>"#, .invalidElementValue("content/@type", "nonsense")),
                (#"<content type="image/png">?</content>"#, .invalidElementValue("content", "base64")),
            ] as [(String, IETF.RFC.`4287`.Error)]
        )
        func `content that cannot be read is left out and reported`(content: String, reason: IETF.RFC.`4287`.Error) throws {
            var report = IETF.RFC.`4287`.Report()
            #expect(try Self.feed(Self.wrapped("", entry: content), &report).entries[0].content == nil)
            #expect(report.omissions.map(\.reason) == [reason])
        }

        @Test
        func `elements of other namespaces are handed over with their place and their namespaces`() throws {
            var report = IETF.RFC.`4287`.Report()
            _ = try Self.feed(Self.wrapped("<m:a/>", entry: #"<m:b m:c="1"><id/></m:b><link href="urn:l"><m:d/></link>"#), &report)
            #expect(report.omissions.isEmpty)
            #expect(Set(report.extensions.map(\.element.name.local)) == ["a", "b", "d"])
            let within = try #require(report.extensions.first { $0.element.name.local == "b" })
            #expect(within.parent == [.init("feed"), .init("entry")])
            #expect(within.element.namespaces.map(\.uri?.value) == ["urn:m", "http://www.w3.org/2005/Atom"])
            #expect(report.extensions.first { $0.element.name.local == "d" }?.parent == [.init("feed"), .init("entry"), .init("link", position: 1)])
        }
    }

    extension `IETF.RFC.4287+W3C.XML.Element Tests` {
        @Test
        func `XHTML that is empty, or has text beside its one div, is read and written back the same`() throws {
            var report = IETF.RFC.`4287`.Report()
            for value in ["", "a <div>b</div>", " <div>b</div>"] {
                let text = IETF.RFC.`4287`.Text(value, type: .xhtml)
                let element = try W3C.XML.Element(atom: "title", text)
                let read = try IETF.RFC.`4287`.Text(element, report: &report)
                #expect(try W3C.XML.Element(atom: "title", read) == element)
            }
            #expect(try IETF.RFC.`4287`.Text(W3C.XML.Element(atom: "title", .init("a <div>b</div>", type: .xhtml)), report: &report).value == "a <div>b</div>")
            #expect(report == IETF.RFC.`4287`.Report())
        }

        @Test
        func `white space around an address or a time is not part of it`() throws {
            var report = IETF.RFC.`4287`.Report()
            let text = Self.wrapped("<icon>\n http://a.example/i \n</icon>").replacing("<id>urn:f</id>", with: "<id> urn:f\t\n</id>")
            let feed = try Self.feed(text, &report)
            #expect(feed.icon == "http://a.example/i")
            #expect(feed.id == "urn:f")
            #expect(report == IETF.RFC.`4287`.Report())
        }
    }

    extension `IETF.RFC.4287+W3C.XML.Element Tests` {
        @Test(arguments: [("application/xml", true), ("image/svg+xml", true), ("text/csv", false)])
        func `markup is written as elements for a media type of XML alone`(_ name: String, _ isXML: Bool) throws {
            var report = IETF.RFC.`4287`.Report()
            let markup = #"<a xmlns="urn:a"><b/></a>"#
            let content = IETF.RFC.`4287`.Content(value: markup, type: .media(try .init(name)))
            let element = try W3C.XML.Element(content)
            #expect(element.children.map(\.name.local) == (isXML ? ["a"] : []))
            #expect(element.textContent == (isXML ? "" : markup))
            #expect(try IETF.RFC.`4287`.Content(element, report: &report) == content)

            let plain = IETF.RFC.`4287`.Content(value: "a < b", type: content.type)
            #expect(try W3C.XML.Element(plain).textContent == "a < b")
            #expect(report == IETF.RFC.`4287`.Report())
        }
    }
#endif

#if W3CXML
    import IETF_RFC_2822
    import IETF_RFC_3339
    import IETF_RFC_3987
    public import IETF_RFC_4287
    import IETF_RFC_5646
    import IETF_RFC_9110
    import Version
    public import W3C_XML

    extension W3C.XML.Document {
        public init(_ feed: IETF.RFC.`4287`.Feed) throws(W3C.XML.Parse.Error) {
            self.init(declaration: W3C.XML.Declaration(version: .v1_0, encoding: "UTF-8"), root: try W3C.XML.Element(feed))
        }
    }

    extension W3C.XML.Document {
        public init(_ document: IETF.RFC.`4287`.Document) throws(W3C.XML.Parse.Error) {
            switch document {
            case .feed(let feed): try self.init(feed)

            case .entry(let entry):
                var root = try W3C.XML.Element(entry)
                root.namespaces = [W3C.XML.Namespace(uri: "http://www.w3.org/2005/Atom")]
                self.init(declaration: W3C.XML.Declaration(version: .v1_0, encoding: "UTF-8"), root: root)
            }
        }
    }

    extension W3C.XML.Element {
        public init(_ feed: IETF.RFC.`4287`.Feed) throws(W3C.XML.Parse.Error) {
            var content: [W3C.XML.Content] = []
            content.reserveCapacity(feed.authors.count + feed.categories.count + feed.contributors.count + feed.links.count + feed.entries.count + 8)
            for author in feed.authors { content.append(.element(W3C.XML.Element(atom: "author", author.person))) }
            for category in feed.categories { content.append(.element(W3C.XML.Element(category))) }
            for contributor in feed.contributors { content.append(.element(W3C.XML.Element(atom: "contributor", contributor.person))) }
            if let generator = feed.generator { content.append(.element(W3C.XML.Element(generator))) }
            if let icon = feed.icon { content.append(.element(W3C.XML.Element(atom: "icon", icon.description))) }
            content.append(.element(W3C.XML.Element(atom: "id", feed.id.description)))
            for link in feed.links { content.append(.element(W3C.XML.Element(link))) }
            if let logo = feed.logo { content.append(.element(W3C.XML.Element(atom: "logo", logo.description))) }
            if let rights = feed.rights { content.append(.element(try W3C.XML.Element(atom: "rights", rights.text))) }
            if let subtitle = feed.subtitle { content.append(.element(try W3C.XML.Element(atom: "subtitle", subtitle.text))) }
            content.append(.element(try W3C.XML.Element(atom: "title", feed.title.text)))
            content.append(.element(W3C.XML.Element(atom: "updated", feed.updated.description)))
            for entry in feed.entries { content.append(.element(try W3C.XML.Element(entry))) }
            var attributes: [W3C.XML.Attribute] = []
            W3C.XML.Attribute.common(base: feed.base, lang: feed.lang, into: &attributes)
            self.init(
                name: "feed",
                attributes: attributes,
                content: content,
                namespaces: [W3C.XML.Namespace(uri: "http://www.w3.org/2005/Atom")]
            )
        }

        public init(_ entry: IETF.RFC.`4287`.Entry) throws(W3C.XML.Parse.Error) {
            var content: [W3C.XML.Content] = []
            content.reserveCapacity(entry.authors.count + entry.categories.count + entry.contributors.count + entry.links.count + 8)
            for author in entry.authors { content.append(.element(W3C.XML.Element(atom: "author", author.person))) }
            for category in entry.categories { content.append(.element(W3C.XML.Element(category))) }
            if let body = entry.content { content.append(.element(try W3C.XML.Element(body))) }
            for contributor in entry.contributors { content.append(.element(W3C.XML.Element(atom: "contributor", contributor.person))) }
            content.append(.element(W3C.XML.Element(atom: "id", entry.id.description)))
            for link in entry.links { content.append(.element(W3C.XML.Element(link))) }
            if let published = entry.published { content.append(.element(W3C.XML.Element(atom: "published", published.description))) }
            if let rights = entry.rights { content.append(.element(try W3C.XML.Element(atom: "rights", rights.text))) }
            if let source = entry.source { content.append(.element(try W3C.XML.Element(source))) }
            if let summary = entry.summary { content.append(.element(try W3C.XML.Element(atom: "summary", summary.text))) }
            content.append(.element(try W3C.XML.Element(atom: "title", entry.title.text)))
            content.append(.element(W3C.XML.Element(atom: "updated", entry.updated.description)))
            var attributes: [W3C.XML.Attribute] = []
            W3C.XML.Attribute.common(base: entry.base, lang: entry.lang, into: &attributes)
            self.init(name: "entry", attributes: attributes, content: content)
        }

        public init(_ source: IETF.RFC.`4287`.Source) throws(W3C.XML.Parse.Error) {
            var content: [W3C.XML.Content] = []
            content.reserveCapacity(source.authors.count + source.categories.count + source.contributors.count + source.links.count + 8)
            for author in source.authors { content.append(.element(W3C.XML.Element(atom: "author", author.person))) }
            for category in source.categories { content.append(.element(W3C.XML.Element(category))) }
            for contributor in source.contributors { content.append(.element(W3C.XML.Element(atom: "contributor", contributor.person))) }
            if let generator = source.generator { content.append(.element(W3C.XML.Element(generator))) }
            if let icon = source.icon { content.append(.element(W3C.XML.Element(atom: "icon", icon.description))) }
            if let id = source.id { content.append(.element(W3C.XML.Element(atom: "id", id.description))) }
            for link in source.links { content.append(.element(W3C.XML.Element(link))) }
            if let logo = source.logo { content.append(.element(W3C.XML.Element(atom: "logo", logo.description))) }
            if let rights = source.rights { content.append(.element(try W3C.XML.Element(atom: "rights", rights.text))) }
            if let subtitle = source.subtitle { content.append(.element(try W3C.XML.Element(atom: "subtitle", subtitle.text))) }
            if let title = source.title { content.append(.element(try W3C.XML.Element(atom: "title", title.text))) }
            if let updated = source.updated { content.append(.element(W3C.XML.Element(atom: "updated", updated.description))) }
            var attributes: [W3C.XML.Attribute] = []
            W3C.XML.Attribute.common(base: source.base, lang: source.lang, into: &attributes)
            self.init(name: "source", attributes: attributes, content: content)
        }

        public init(atom name: String, _ person: IETF.RFC.`4287`.Person) {
            var content: [W3C.XML.Content] = [.element(W3C.XML.Element(atom: "name", person.name))]
            if let uri = person.uri { content.append(.element(W3C.XML.Element(atom: "uri", uri.description))) }
            if let email = person.email { content.append(.element(W3C.XML.Element(atom: "email", email.description))) }
            var attributes: [W3C.XML.Attribute] = []
            W3C.XML.Attribute.common(base: person.base, lang: person.lang, into: &attributes)
            self.init(name: name, attributes: attributes, content: content)
        }

        public init(atom name: String, _ text: IETF.RFC.`4287`.Text) throws(W3C.XML.Parse.Error) {
            var attributes = [W3C.XML.Attribute(name: "type", value: text.type.rawValue)]
            W3C.XML.Attribute.common(base: text.base, lang: text.lang, into: &attributes)
            self.init(
                name: name,
                attributes: attributes,
                content: text.type == .xhtml ? [.element(try W3C.XML.Element(xhtml: text.value))] : [.text(text.value)]
            )
        }

        public init(_ content: IETF.RFC.`4287`.Content) throws(W3C.XML.Parse.Error) {
            let type: String =
                switch content.type {
                case .text: "text"
                case .html: "html"
                case .xhtml: "xhtml"
                case .media(let media): media.description
                }
            var attributes = [W3C.XML.Attribute(name: "type", value: type)]
            if let src = content.src { attributes.append(W3C.XML.Attribute(name: "src", value: src.description)) }
            W3C.XML.Attribute.common(base: content.base, lang: content.lang, into: &attributes)
            let body: [W3C.XML.Content] =
                switch (content.type, content.value) {
                case (_, nil): []
                case (.xhtml, let value?): [.element(try W3C.XML.Element(xhtml: value))]

                case (.media(let media), let value?) where media.isXML && value.trimmed.hasPrefix("<"):
                    try W3C.XML.Document("<a>\(value)</a>").root.content

                case (_, let value?): [.text(value)]
                }
            self.init(name: "content", attributes: attributes, content: body)
        }

        public init(_ link: IETF.RFC.`4287`.Link) {
            var attributes = [W3C.XML.Attribute(name: "href", value: link.href.description)]
            if let rel = link.rel { attributes.append(W3C.XML.Attribute(name: "rel", value: rel.value)) }
            if let type = link.type { attributes.append(W3C.XML.Attribute(name: "type", value: type)) }
            if let hreflang = link.hreflang { attributes.append(W3C.XML.Attribute(name: "hreflang", value: hreflang)) }
            if let title = link.title { attributes.append(W3C.XML.Attribute(name: "title", value: title)) }
            if let length = link.length { attributes.append(W3C.XML.Attribute(name: "length", value: "\(length)")) }
            W3C.XML.Attribute.common(base: link.base, lang: link.lang, into: &attributes)
            self.init(name: "link", attributes: attributes)
        }

        public init(_ category: IETF.RFC.`4287`.Category) {
            var attributes = [W3C.XML.Attribute(name: "term", value: category.term)]
            if let scheme = category.scheme { attributes.append(W3C.XML.Attribute(name: "scheme", value: scheme.description)) }
            if let label = category.label { attributes.append(W3C.XML.Attribute(name: "label", value: label)) }
            W3C.XML.Attribute.common(base: category.base, lang: category.lang, into: &attributes)
            self.init(name: "category", attributes: attributes)
        }

        public init(_ generator: IETF.RFC.`4287`.Generator) {
            var attributes: [W3C.XML.Attribute] = []
            if let uri = generator.uri { attributes.append(W3C.XML.Attribute(name: "uri", value: uri.description)) }
            if let version = generator.version { attributes.append(W3C.XML.Attribute(name: "version", value: version.value)) }
            W3C.XML.Attribute.common(base: generator.base, lang: generator.lang, into: &attributes)
            self.init(name: "generator", attributes: attributes, content: [.text(generator.value)])
        }

        init(atom name: String, _ text: String) {
            self.init(name: name, content: [.text(text)])
        }

        init(xhtml markup: String) throws(W3C.XML.Parse.Error) {
            var division = try W3C.XML.Document("<div>\(markup)</div>").root
            if let only = division.onlyDivision { division = only }
            division.namespaces = [W3C.XML.Namespace(uri: "http://www.w3.org/1999/xhtml")]
            self = division
        }
    }

    extension W3C.XML.Attribute {
        static func common(base: IETF.RFC.`3987`.IRI?, lang: IETF.RFC.`5646`.Tag?, into attributes: inout [Self]) {
            if let base { attributes.append(W3C.XML.Attribute(name: W3C.XML.Name(local: "base", prefix: "xml"), value: base.description)) }
            if let lang { attributes.append(W3C.XML.Attribute(name: W3C.XML.Name(local: "lang", prefix: "xml"), value: lang.description)) }
        }
    }
#endif

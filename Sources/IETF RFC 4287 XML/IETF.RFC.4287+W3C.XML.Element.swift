#if W3CXML
    import Cardinal
    public import IETF_RFC_3987
    public import IETF_RFC_4287
    import IETF_RFC_9110
    import Version
    public import W3C_XML

    extension IETF.RFC.`4287`.Document {
        public init(
            _ document: W3C.XML.Document,
            base: IETF.RFC.`3987`.IRI? = nil,
            report: inout IETF.RFC.`4287`.Report
        ) throws(IETF.RFC.`4287`.Error) {
            let node = try IETF.RFC.`4287`.Node(root: document.root, scope: IETF.RFC.`4287`.Node.emptyScope, base: base, report: &report)
            switch node.name {
            case "feed": self = .feed(try .init(node, &report))
            case "entry": self = .entry(try .init(node, &report))
            default: throw .unexpectedElement(node.name)
            }
        }
    }

    extension IETF.RFC.`4287`.Feed: IETF.RFC.`4287`.Node.Readable {
        public init(
            _ element: W3C.XML.Element,
            base: IETF.RFC.`3987`.IRI? = nil,
            report: inout IETF.RFC.`4287`.Report
        ) throws(IETF.RFC.`4287`.Error) {
            try self.init(.init(root: element, named: "feed", base: base, report: &report), &report)
        }

        init(_ node: IETF.RFC.`4287`.Node, _ report: inout IETF.RFC.`4287`.Report) throws(IETF.RFC.`4287`.Error) {
            let parts = node.parts(
                once: ["generator", "icon", "id", "logo", "rights", "subtitle", "title", "updated"],
                many: ["author", "category", "contributor", "entry", "link"],
                &report
            )
            let id = try parts.required("id", &report, IETF.RFC.`4287`.Node.id)
            let title = IETF.RFC.`4287`.Title(try parts.required("title", &report, IETF.RFC.`4287`.Node.value))
            let updated = try parts.required("updated", &report, IETF.RFC.`4287`.Node.date)
            do throws(Error) {
                try self.init(
                    id: id,
                    title: title,
                    updated: updated,
                    authors: parts.all("author", &report, IETF.RFC.`4287`.Node.value).map { IETF.RFC.`4287`.Author($0) },
                    entries: parts.all("entry", &report, IETF.RFC.`4287`.Node.value),
                    links: parts.all("link", &report, IETF.RFC.`4287`.Node.value),
                    categories: parts.all("category", &report, IETF.RFC.`4287`.Node.value),
                    contributors: parts.all("contributor", &report, IETF.RFC.`4287`.Node.value).map { IETF.RFC.`4287`.Contributor($0) },
                    generator: parts.optional("generator", &report, IETF.RFC.`4287`.Node.value),
                    icon: parts.optional("icon", &report, IETF.RFC.`4287`.Node.iri),
                    logo: parts.optional("logo", &report, IETF.RFC.`4287`.Node.iri),
                    rights: parts.optional("rights", &report, IETF.RFC.`4287`.Node.value).map { IETF.RFC.`4287`.Rights($0) },
                    subtitle: parts.optional("subtitle", &report, IETF.RFC.`4287`.Node.value).map { IETF.RFC.`4287`.Subtitle($0) },
                    base: node.base,
                    lang: node.lang
                )
            } catch {
                throw .feedRequiresAuthors
            }
        }
    }

    extension IETF.RFC.`4287`.Entry: IETF.RFC.`4287`.Node.Readable {
        public init(
            _ element: W3C.XML.Element,
            base: IETF.RFC.`3987`.IRI? = nil,
            report: inout IETF.RFC.`4287`.Report
        ) throws(IETF.RFC.`4287`.Error) {
            try self.init(.init(root: element, named: "entry", base: base, report: &report), &report)
        }

        init(_ node: IETF.RFC.`4287`.Node, _ report: inout IETF.RFC.`4287`.Report) throws(IETF.RFC.`4287`.Error) {
            let parts = node.parts(
                once: ["content", "id", "published", "rights", "source", "summary", "title", "updated"],
                many: ["author", "category", "contributor", "link"],
                &report
            )
            let id = try parts.required("id", &report, IETF.RFC.`4287`.Node.id)
            let title = IETF.RFC.`4287`.Title(try parts.required("title", &report, IETF.RFC.`4287`.Node.value))
            let updated = try parts.required("updated", &report, IETF.RFC.`4287`.Node.date)
            let content: IETF.RFC.`4287`.Content? = parts.optional("content", &report, IETF.RFC.`4287`.Node.value)
            do throws(Error) {
                try self.init(
                    id: id,
                    title: title,
                    updated: updated,
                    authors: parts.all("author", &report, IETF.RFC.`4287`.Node.value).map { IETF.RFC.`4287`.Author($0) },
                    content: content,
                    links: parts.all("link", &report, IETF.RFC.`4287`.Node.value),
                    categories: parts.all("category", &report, IETF.RFC.`4287`.Node.value),
                    contributors: parts.all("contributor", &report, IETF.RFC.`4287`.Node.value).map { IETF.RFC.`4287`.Contributor($0) },
                    published: parts.optional("published", &report, IETF.RFC.`4287`.Node.date),
                    rights: parts.optional("rights", &report, IETF.RFC.`4287`.Node.value).map { IETF.RFC.`4287`.Rights($0) },
                    source: parts.optional("source", &report, IETF.RFC.`4287`.Node.value),
                    summary: parts.optional("summary", &report, IETF.RFC.`4287`.Node.value).map { IETF.RFC.`4287`.Summary($0) },
                    base: node.base,
                    lang: node.lang
                )
            } catch {
                throw content == nil ? .entryRequiresContentOrAlternateLink : .missingRequiredElement("summary")
            }
        }
    }

    extension IETF.RFC.`4287`.Source: IETF.RFC.`4287`.Node.Readable {
        public init(
            _ element: W3C.XML.Element,
            base: IETF.RFC.`3987`.IRI? = nil,
            report: inout IETF.RFC.`4287`.Report
        ) throws(IETF.RFC.`4287`.Error) {
            try self.init(.init(root: element, named: "source", base: base, report: &report), &report)
        }

        init(_ node: IETF.RFC.`4287`.Node, _ report: inout IETF.RFC.`4287`.Report) throws(IETF.RFC.`4287`.Error) {
            let parts = node.parts(
                once: ["generator", "icon", "id", "logo", "rights", "subtitle", "title", "updated"],
                many: ["author", "category", "contributor", "link"],
                &report
            )
            self.init(
                authors: parts.all("author", &report, IETF.RFC.`4287`.Node.value).map { IETF.RFC.`4287`.Author($0) },
                categories: parts.all("category", &report, IETF.RFC.`4287`.Node.value),
                contributors: parts.all("contributor", &report, IETF.RFC.`4287`.Node.value).map { IETF.RFC.`4287`.Contributor($0) },
                generator: parts.optional("generator", &report, IETF.RFC.`4287`.Node.value),
                icon: parts.optional("icon", &report, IETF.RFC.`4287`.Node.iri),
                id: parts.optional("id", &report, IETF.RFC.`4287`.Node.id),
                links: parts.all("link", &report, IETF.RFC.`4287`.Node.value),
                logo: parts.optional("logo", &report, IETF.RFC.`4287`.Node.iri),
                rights: parts.optional("rights", &report, IETF.RFC.`4287`.Node.value).map { IETF.RFC.`4287`.Rights($0) },
                subtitle: parts.optional("subtitle", &report, IETF.RFC.`4287`.Node.value).map { IETF.RFC.`4287`.Subtitle($0) },
                title: parts.optional("title", &report, IETF.RFC.`4287`.Node.value).map { IETF.RFC.`4287`.Title($0) },
                updated: parts.optional("updated", &report, IETF.RFC.`4287`.Node.date),
                base: node.base,
                lang: node.lang
            )
        }
    }

    extension IETF.RFC.`4287`.Person: IETF.RFC.`4287`.Node.Readable {
        public init(
            _ element: W3C.XML.Element,
            base: IETF.RFC.`3987`.IRI? = nil,
            report: inout IETF.RFC.`4287`.Report
        ) throws(IETF.RFC.`4287`.Error) {
            try self.init(.init(root: element, base: base, report: &report), &report)
        }

        init(_ node: IETF.RFC.`4287`.Node, _ report: inout IETF.RFC.`4287`.Report) throws(IETF.RFC.`4287`.Error) {
            let parts = node.parts(once: IETF.RFC.`4287`.Node.personElements, &report)
            self.init(
                name: try parts.required("name", &report, IETF.RFC.`4287`.Node.text),
                uri: parts.optional("uri", &report, IETF.RFC.`4287`.Node.iri),
                email: parts.optional("email", &report, IETF.RFC.`4287`.Node.email),
                base: node.base,
                lang: node.lang
            )
        }
    }

    extension IETF.RFC.`4287`.Category: IETF.RFC.`4287`.Node.Readable {
        public init(
            _ element: W3C.XML.Element,
            base: IETF.RFC.`3987`.IRI? = nil,
            report: inout IETF.RFC.`4287`.Report
        ) throws(IETF.RFC.`4287`.Error) {
            try self.init(.init(root: element, named: "category", base: base, report: &report), &report)
        }

        init(_ node: IETF.RFC.`4287`.Node, _ report: inout IETF.RFC.`4287`.Report) throws(IETF.RFC.`4287`.Error) {
            _ = node.parts(&report)
            guard let term = node.element.attribute("term") else { throw .missingRequiredElement("category/@term") }
            self.init(
                term: term,
                scheme: node.optional(&report) { () throws(IETF.RFC.`4287`.Error) in
                    try node.attribute(iri: "scheme")
                },
                label: node.element.attribute("label"),
                base: node.base,
                lang: node.lang
            )
        }
    }

    extension IETF.RFC.`4287`.Generator: IETF.RFC.`4287`.Node.Readable {
        public init(
            _ element: W3C.XML.Element,
            base: IETF.RFC.`3987`.IRI? = nil,
            report: inout IETF.RFC.`4287`.Report
        ) throws(IETF.RFC.`4287`.Error) {
            try self.init(.init(root: element, named: "generator", base: base, report: &report), &report)
        }

        init(_ node: IETF.RFC.`4287`.Node, _ report: inout IETF.RFC.`4287`.Report) throws(IETF.RFC.`4287`.Error) {
            self.init(
                value: node.text(&report),
                uri: node.optional(&report) { () throws(IETF.RFC.`4287`.Error) in
                    try node.attribute(iri: "uri")
                },
                version: node.element.attribute("version").map { Version.Opaque($0) },
                base: node.base,
                lang: node.lang
            )
        }
    }

    extension IETF.RFC.`4287`.Link: IETF.RFC.`4287`.Node.Readable {
        public init(
            _ element: W3C.XML.Element,
            base: IETF.RFC.`3987`.IRI? = nil,
            report: inout IETF.RFC.`4287`.Report
        ) throws(IETF.RFC.`4287`.Error) {
            try self.init(.init(root: element, named: "link", base: base, report: &report), &report)
        }

        init(_ node: IETF.RFC.`4287`.Node, _ report: inout IETF.RFC.`4287`.Report) throws(IETF.RFC.`4287`.Error) {
            _ = node.parts(&report)
            guard let href = try node.attribute(iri: "href") else { throw .missingRequiredElement("link/@href") }
            let length = node.optional(&report) { () throws(IETF.RFC.`4287`.Error) -> Cardinal? in
                guard let text = node.element.attribute("length") else { return nil }
                guard let length = UInt(text) else { throw .invalidElementValue("link/@length", text) }
                return Cardinal(length)
            }
            self.init(
                href: href,
                rel: node.element.attribute("rel").map { Relation(registered: $0) },
                type: node.element.attribute("type"),
                hreflang: node.element.attribute("hreflang"),
                title: node.element.attribute("title"),
                length: length,
                base: node.base,
                lang: node.lang
            )
        }
    }

    extension IETF.RFC.`4287`.Text: IETF.RFC.`4287`.Node.Readable {
        public init(
            _ element: W3C.XML.Element,
            base: IETF.RFC.`3987`.IRI? = nil,
            report: inout IETF.RFC.`4287`.Report
        ) throws(IETF.RFC.`4287`.Error) {
            try self.init(.init(root: element, base: base, report: &report), &report)
        }

        init(_ node: IETF.RFC.`4287`.Node, _ report: inout IETF.RFC.`4287`.Report) throws(IETF.RFC.`4287`.Error) {
            let name = node.element.attribute("type") ?? "text"
            guard let type = ContentType(rawValue: name) else { throw .invalidElementValue("\(node.name)/@type", name) }
            self.init(
                type == .xhtml ? try node.division(&report) : node.text(&report),
                type: type,
                base: node.base,
                lang: node.lang
            )
        }
    }

    extension IETF.RFC.`4287`.Content: IETF.RFC.`4287`.Node.Readable {
        public init(
            _ element: W3C.XML.Element,
            base: IETF.RFC.`3987`.IRI? = nil,
            report: inout IETF.RFC.`4287`.Report
        ) throws(IETF.RFC.`4287`.Error) {
            try self.init(.init(root: element, named: "content", base: base, report: &report), &report)
        }

        init(_ node: IETF.RFC.`4287`.Node, _ report: inout IETF.RFC.`4287`.Report) throws(IETF.RFC.`4287`.Error) {
            let name = node.element.attribute("type") ?? "text"
            let type = Kind(stringValue: name)
            guard type != .text || name == "text" else { throw .invalidElementValue("content/@type", name) }
            if let src = try node.attribute(iri: "src") {
                _ = node.parts(&report)
                self.init(src: src, type: type, base: node.base, lang: node.lang)
                return
            }
            let value: String =
                switch type {
                case .xhtml: try node.division(&report)
                case .media(let media) where media.isXML && !node.element.children.isEmpty: try node.markup
                case .text, .html, .media: node.text(&report)
                }
            self.init(value: value, type: type, base: node.base, lang: node.lang)
            guard requiresBase64Encoding, [Byte](base64Encoded: value, strictness: .lenient) == nil else { return }
            throw .invalidElementValue("content", "base64")
        }
    }
#endif

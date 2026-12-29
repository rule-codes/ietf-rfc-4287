#if W3CXML
    import IETF_RFC_3987
    import IETF_RFC_4287
    import IETF_RFC_9110
    import W3C_XML

    extension IETF.RFC.`4287`.Node {
        static let xhtml = "http://www.w3.org/1999/xhtml"

        var markup: String {
            get throws(IETF.RFC.`4287`.Error) {
                try String(markup: element.content.map { $0.mapped { $0.detached(from: scope) } })
            }
        }

        func division(_ report: inout IETF.RFC.`4287`.Report) throws(IETF.RFC.`4287`.Error) -> String {
            let divisions = element.children.filter { child in
                child.name.local == "div"
                    && scope.entering(child).namespace(prefix: child.name.prefix)?.value == Self.xhtml
            }
            guard let division = divisions.first, element.children.count == 1 else { throw .missingRequiredElement("\(name)/div") }
            let inner = scope.entering(division)
            let prefixes = inner.entering(.init(name: "a", namespaces: [.init(uri: nil)]))
            let content = try division.content.map { item throws(IETF.RFC.`4287`.Error) in
                try item.mapped { element throws(IETF.RFC.`4287`.Error) in
                    try element.unprefixed(in: inner, within: Self.xhtml).detached(from: prefixes)
                }
            }
            let isWrapped = W3C.XML.Element(name: "div", content: content).onlyDivision != nil
            let markup = try String(markup: content)
            return isWrapped ? "<div>\(markup)</div>" : markup
        }
    }

    extension W3C.XML.Element {
        var onlyDivision: Self? {
            guard children.count == 1, let only = children.first, only.name == "div" else { return nil }
            return content.allSatisfy { $0.element != nil || $0.text?.allSatisfy(\.isWhitespace) == true } ? only : nil
        }

        fileprivate func unprefixed(
            in scope: W3C.XML.Namespace.Scope,
            within outer: String?
        ) throws(IETF.RFC.`4287`.Error) -> Self {
            let inner = scope.entering(self)
            let uri = inner.namespace(prefix: name.prefix)
            var element = self
            var current = outer
            if uri?.value == IETF.RFC.`4287`.Node.xhtml, element.name.prefix != nil {
                do throws(W3C.XML.Name.Error) {
                    element.name = try W3C.XML.Name(element.name.local)
                } catch {
                    throw .invalidXML(error.description)
                }
            }
            element.namespaces.removeAll { $0.prefix == nil }
            if element.name.prefix == nil, uri?.value != outer {
                element.namespaces.append(W3C.XML.Namespace(uri: uri))
                current = uri?.value
            }
            element.content = try content.map { item throws(IETF.RFC.`4287`.Error) in
                try item.mapped { child throws(IETF.RFC.`4287`.Error) in try child.unprefixed(in: inner, within: current) }
            }
            return element
        }
    }

    extension W3C.XML.Content {
        fileprivate func mapped<Failure: Swift::Error>(
            _ transform: (W3C.XML.Element) throws(Failure) -> W3C.XML.Element
        ) throws(Failure) -> Self {
            if case .element(let element) = self { .element(try transform(element)) } else { self }
        }
    }

    extension String {
        fileprivate init(markup content: [W3C.XML.Content]) throws(IETF.RFC.`4287`.Error) {
            let whole: String
            do throws(W3C.XML.Encode.Error) {
                whole = String(decoding: try W3C.XML.Element(name: "a", content: content).encode(), as: UTF8.self)
            } catch {
                throw .invalidXML(error.description)
            }
            self = content.isEmpty ? "" : String(whole.dropFirst("<a>".count).dropLast("</a>".count))
        }
    }

    extension IETF.RFC.`9110`.MediaType {
        var isXML: Bool { subtype.description == "xml" || suffix?.description == "xml" }
    }
#endif

#if W3CXML
    import Cardinal
    import IETF_RFC_2822
    import IETF_RFC_3339
    import IETF_RFC_3987
    import IETF_RFC_4287
    import IETF_RFC_5646
    import Ordinal
    import W3C_XML

    extension IETF.RFC.`4287` {
        struct Node {
            let element: W3C.XML.Element
            let scope: W3C.XML.Namespace.Scope
            let path: [Report.Step]
            let context: IETF.RFC.`3987`.IRI?
            let base: IETF.RFC.`3987`.IRI?
            let lang: IETF.RFC.`5646`.Tag?

            init(
                _ element: W3C.XML.Element,
                scope outer: W3C.XML.Namespace.Scope,
                context: IETF.RFC.`3987`.IRI?,
                path: [Report.Step],
                report: inout Report
            ) {
                self.element = element
                self.scope = outer.entering(element)
                self.path = path
                var base: IETF.RFC.`3987`.IRI?
                var lang: IETF.RFC.`5646`.Tag?
                if let value = element.attribute("xml:base") {
                    do throws(Error) { base = try Self.iri(value, in: "xml:base", against: context) } catch { report.omit(path, error) }
                }
                if let value = element.attribute("xml:lang"), !value.isEmpty {
                    do throws(IETF.RFC.`5646`.Error) {
                        lang = try IETF.RFC.`5646`.Tag(value)
                    } catch {
                        report.omit(path, .invalidElementValue("xml:lang", value))
                    }
                }
                self.base = base
                self.lang = lang
                self.context = base ?? context
            }
        }
    }

    extension IETF.RFC.`4287`.Node {
        static let namespace = "http://www.w3.org/2005/Atom"
        static let atomScope = W3C.XML.Namespace.Scope([.init(uri: "http://www.w3.org/2005/Atom")])
        static let emptyScope = W3C.XML.Namespace.Scope()
        static let personElements: Set<String> = ["email", "name", "uri"]

        init(
            root element: W3C.XML.Element,
            named name: String? = nil,
            scope: W3C.XML.Namespace.Scope = Self.atomScope,
            base: IETF.RFC.`3987`.IRI?,
            report: inout IETF.RFC.`4287`.Report
        ) throws(IETF.RFC.`4287`.Error) {
            self.init(element, scope: scope, context: base, path: [.init(element.name.local)], report: &report)
            guard isAtom, name == nil || name == element.name.local else { throw .unexpectedElement(element.name.qualified) }
        }

        var name: String { element.name.local }
        var isAtom: Bool { scope.namespace(prefix: element.name.prefix)?.value == Self.namespace }

        static func iri(
            _ text: String,
            in name: String,
            against base: IETF.RFC.`3987`.IRI?
        ) throws(IETF.RFC.`4287`.Error) -> IETF.RFC.`3987`.IRI {
            let text = text.trimmed
            if IETF.RFC.`3987`.isValidIRI(text, mode: .strict) { return IETF.RFC.`3987`.IRI(stringLiteral: text) }
            do throws(IETF.RFC.`3987`.IRI.Error) {
                if let base, IETF.RFC.`3987`.isValidIRIReference(text) { return base.resolve(try .init(text)) }
                return try IETF.RFC.`3987`.IRI(text)
            } catch {
                throw .invalidElementValue(name, text)
            }
        }

        func attribute(
            iri name: String
        ) throws(IETF.RFC.`4287`.Error) -> IETF.RFC.`3987`.IRI? {
            guard let value = element.attribute(name) else { return nil }
            return try Self.iri(value, in: "\(self.name)/@\(name)", against: context)
        }

        func optional<Value>(
            _ report: inout IETF.RFC.`4287`.Report,
            _ read: () throws(IETF.RFC.`4287`.Error) -> Value?
        ) -> Value? {
            do throws(IETF.RFC.`4287`.Error) {
                return try read()
            } catch {
                report.omit(path, error)
                return nil
            }
        }
    }

    extension IETF.RFC.`4287`.Node {
        func parts(
            once: Set<String> = [],
            many: Set<String> = [],
            _ report: inout IETF.RFC.`4287`.Report
        ) -> Parts {
            var counts: [String: Ordinal] = [:]
            var nodes: [String: [Self]] = [:]
            for child in element.children {
                let position = counts[child.name.local, default: 0]
                let step = IETF.RFC.`4287`.Report.Step(child.name.local, position: position)
                let namespace = scope.entering(child).namespace(prefix: child.name.prefix)?.value
                guard namespace == Self.namespace else {
                    report.extensions.append(.init(parent: path, element: child.detached(from: scope)))
                    continue
                }
                counts[child.name.local] = position.successor.saturating()
                guard once.contains(child.name.local) || many.contains(child.name.local) else {
                    report.omit(path + [step], .unexpectedElement(child.name.local))
                    continue
                }
                guard many.contains(child.name.local) || nodes[child.name.local] == nil else {
                    report.omit(path + [step], .repeatedElement(child.name.local))
                    continue
                }
                nodes[child.name.local, default: []].append(
                    Self(child, scope: scope, context: context, path: path + [step], report: &report)
                )
            }
            return Parts(nodes: nodes)
        }

        func text(_ report: inout IETF.RFC.`4287`.Report) -> String {
            _ = parts(&report)
            return element.textContent
        }

        func iri(_ report: inout IETF.RFC.`4287`.Report) throws(IETF.RFC.`4287`.Error) -> IETF.RFC.`3987`.IRI {
            try Self.iri(text(&report), in: name, against: context)
        }

        func id(_ report: inout IETF.RFC.`4287`.Report) throws(IETF.RFC.`4287`.Error) -> IETF.RFC.`3987`.IRI {
            try Self.iri(text(&report), in: name, against: nil)
        }

        func date(_ report: inout IETF.RFC.`4287`.Report) throws(IETF.RFC.`4287`.Error) -> IETF.RFC.`3339`.DateTime {
            let text = text(&report).trimmed
            do throws(IETF.RFC.`3339`.DateTime.Error) {
                return try IETF.RFC.`3339`.DateTime(text)
            } catch {
                throw .invalidElementValue(name, text)
            }
        }

        func email(_ report: inout IETF.RFC.`4287`.Report) throws(IETF.RFC.`4287`.Error) -> IETF.RFC.`2822`.AddrSpec {
            let text = text(&report).trimmed
            guard let email = IETF.RFC.`2822`.AddrSpec(rawValue: text) else { throw .invalidElementValue(name, text) }
            return email
        }
    }

    extension String {
        var trimmed: String {
            var rest = drop(while: \.isWhitespace)
            while rest.last?.isWhitespace == true { rest = rest.dropLast() }
            return String(rest)
        }
    }
#endif

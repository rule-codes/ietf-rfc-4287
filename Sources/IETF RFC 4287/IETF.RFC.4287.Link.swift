public import Cardinal
import IETF_RFC_3987
public import IETF_RFC_5646

extension IETF.RFC.`4287` {

    @frozen public struct Link: Hashable, Sendable {

        public let href: IETF.RFC.`3987`.IRI

        public let rel: Relation?

        public let type: String?

        public let hreflang: String?

        public let title: String?

        public let length: Cardinal?

        public let base: IETF.RFC.`3987`.IRI?

        public let lang: IETF.RFC.`5646`.Tag?

        public init(
            href: IETF.RFC.`3987`.IRI,
            rel: Relation? = nil,
            type: String? = nil,
            hreflang: String? = nil,
            title: String? = nil,
            length: Cardinal? = nil,
            base: IETF.RFC.`3987`.IRI? = nil,
            lang: IETF.RFC.`5646`.Tag? = nil
        ) {
            self.href = href
            self.rel = rel
            self.type = type
            self.hreflang = hreflang
            self.title = title
            self.length = length
            self.base = base
            self.lang = lang
        }

        public init(
            href: some IETF.RFC.`3987`.IRI.Representable,
            rel: Relation? = nil,
            type: String? = nil,
            hreflang: String? = nil,
            title: String? = nil,
            length: Cardinal? = nil,
            base: IETF.RFC.`3987`.IRI? = nil,
            lang: IETF.RFC.`5646`.Tag? = nil
        ) {
            self.init(
                href: href.iri,
                rel: rel,
                type: type,
                hreflang: hreflang,
                title: title,
                length: length,
                base: base,
                lang: lang
            )
        }
    }
}

extension IETF.RFC.`4287`.Link {

    @available(*, deprecated, message: "pass an IETF.RFC.`3987`.IRI; write .iri after any other IRI.Representable")
    public init(
        href: some IETF.RFC.`3987`.IRI.Representable,
        rel: Relation? = nil,
        type: String? = nil,
        hreflang: String? = nil,
        title: String? = nil,
        length: Cardinal? = nil,
        base: (any IETF.RFC.`3987`.IRI.Representable)? = nil,
        lang: IETF.RFC.`5646`.Tag? = nil
    ) {
        self.init(
            href: href.iri,
            rel: rel,
            type: type,
            hreflang: hreflang,
            title: title,
            length: length,
            base: base?.iri,
            lang: lang
        )
    }
}

extension IETF.RFC.`4287`.Link {

    public var isAlternate: Bool {
        rel == .alternate || rel == nil
    }
}

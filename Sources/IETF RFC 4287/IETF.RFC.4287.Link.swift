public import Cardinal
import RFC_3987
public import RFC_5646

extension IETF.RFC.`4287` {

    public struct Link: Hashable, Sendable {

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

    @_disfavoredOverload
    @available(*, deprecated, message: "pass length as a Cardinal")
    public init(
        href: IETF.RFC.`3987`.IRI,
        rel: Relation? = nil,
        type: String? = nil,
        hreflang: String? = nil,
        title: String? = nil,
        length: Int,
        base: IETF.RFC.`3987`.IRI? = nil,
        lang: IETF.RFC.`5646`.Tag? = nil
    ) {
        self.init(
            href: href,
            rel: rel,
            type: type,
            hreflang: hreflang,
            title: title,
            length: Self.cardinal(length),
            base: base,
            lang: lang
        )
    }

    @_disfavoredOverload
    @available(*, deprecated, message: "pass length as a Cardinal and an IETF.RFC.`3987`.IRI; write .iri after any other IRI.Representable")
    public init(
        href: some IETF.RFC.`3987`.IRI.Representable,
        rel: Relation? = nil,
        type: String? = nil,
        hreflang: String? = nil,
        title: String? = nil,
        length: Int,
        base: (any IETF.RFC.`3987`.IRI.Representable)? = nil,
        lang: IETF.RFC.`5646`.Tag? = nil
    ) {
        self.init(
            href: href.iri,
            rel: rel,
            type: type,
            hreflang: hreflang,
            title: title,
            length: Self.cardinal(length),
            base: base?.iri,
            lang: lang
        )
    }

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

    /// A negative length, which the deprecated `Int` forms could be given, is not written.
    fileprivate static func cardinal(_ length: Int) -> Cardinal? {
        do throws(Cardinal.Error) {
            return try Cardinal(length)
        } catch {
            return nil
        }
    }
}

extension IETF.RFC.`4287`.Link {

    public var isAlternate: Bool {
        rel == .alternate || rel == nil
    }
}

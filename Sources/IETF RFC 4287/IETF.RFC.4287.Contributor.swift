public import IETF_RFC_2822
public import IETF_RFC_3987
public import IETF_RFC_5646

extension IETF.RFC.`4287` {

    @frozen public struct Contributor: Hashable, Sendable, Codable {

        public let person: Person

        public init(_ person: Person) {
            self.person = person
        }
    }
}

extension IETF.RFC.`4287`.Contributor {

    public init(
        name: String,

        uri: IETF.RFC.`3987`.IRI? = nil,
        email: IETF.RFC.`2822`.AddrSpec? = nil,

        base: IETF.RFC.`3987`.IRI? = nil,
        lang: IETF.RFC.`5646`.Tag? = nil
    ) {
        self.person = .init(
            name: name,
            uri: uri,
            email: email,
            base: base,
            lang: lang
        )
    }

    @available(*, deprecated, message: "pass an IETF.RFC.`3987`.IRI; write .iri after any other IRI.Representable")
    public init(
        name: String,

        uri: (any IETF.RFC.`3987`.IRI.Representable)? = nil,
        email: IETF.RFC.`2822`.AddrSpec? = nil,

        base: (any IETF.RFC.`3987`.IRI.Representable)? = nil,
        lang: IETF.RFC.`5646`.Tag? = nil
    ) {
        self.person = .init(
            name: name,
            uri: uri?.iri,
            email: email,
            base: base?.iri,
            lang: lang
        )
    }
}

extension IETF.RFC.`4287`.Contributor {

    public var name: String { person.name }

    public var uri: IETF.RFC.`3987`.IRI? { person.uri }

    public var email: IETF.RFC.`2822`.AddrSpec? { person.email }

    public var base: IETF.RFC.`3987`.IRI? { person.base }

    public var lang: IETF.RFC.`5646`.Tag? { person.lang }
}

extension IETF.RFC.`4287`.Contributor: ExpressibleByStringLiteral {

    public init(stringLiteral value: String) {
        self.init(name: value)
    }
}

import IETF_RFC_3987
public import IETF_RFC_5646
public import Version

extension IETF.RFC.`4287` {

    @frozen public struct Generator: Hashable, Sendable, Codable {

        public let value: String

        public let uri: IETF.RFC.`3987`.IRI?

        public let version: Version.Opaque?

        public let base: IETF.RFC.`3987`.IRI?

        public let lang: IETF.RFC.`5646`.Tag?

        public init(
            value: String,
            uri: IETF.RFC.`3987`.IRI? = nil,
            version: Version.Opaque? = nil,
            base: IETF.RFC.`3987`.IRI? = nil,
            lang: IETF.RFC.`5646`.Tag? = nil
        ) {
            self.value = value
            self.uri = uri
            self.version = version
            self.base = base
            self.lang = lang
        }

        @available(*, deprecated, message: "pass an IETF.RFC.`3987`.IRI; write .iri after any other IRI.Representable")
        public init(
            value: String,

            uri: (any IETF.RFC.`3987`.IRI.Representable)?,
            version: Version.Opaque? = nil,

            base: (any IETF.RFC.`3987`.IRI.Representable)? = nil,
            lang: IETF.RFC.`5646`.Tag? = nil
        ) {
            self.init(value: value, uri: uri?.iri, version: version, base: base?.iri, lang: lang)
        }
    }
}

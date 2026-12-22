public import IETF_RFC_2822
import IETF_RFC_3987
public import IETF_RFC_5646

extension IETF.RFC.`4287` {
    @frozen public struct Person: Hashable {
        public let name: String

        public let uri: IETF.RFC.`3987`.IRI?

        public let email: IETF.RFC.`2822`.AddrSpec?

        public let base: IETF.RFC.`3987`.IRI?

        public let lang: IETF.RFC.`5646`.Tag?

        public init(
            name: String,
            uri: IETF.RFC.`3987`.IRI? = nil,
            email: IETF.RFC.`2822`.AddrSpec? = nil,
            base: IETF.RFC.`3987`.IRI? = nil,
            lang: IETF.RFC.`5646`.Tag? = nil
        ) {
            self.name = name
            self.uri = uri
            self.email = email
            self.base = base
            self.lang = lang
        }
    }
}

extension IETF.RFC.`4287`.Person: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(name: value, uri: nil, email: nil)
    }
}

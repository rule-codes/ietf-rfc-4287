import IETF_RFC_3987
public import IETF_RFC_5646

extension IETF.RFC.`4287` {
    @frozen public struct Text: Hashable, Codable {
        public let type: IETF.RFC.`4287`.Text.ContentType

        public let value: String

        public let base: IETF.RFC.`3987`.IRI?

        public let lang: IETF.RFC.`5646`.Tag?

        public init(
            _ value: String,
            type: IETF.RFC.`4287`.Text.ContentType = .text,

            base: IETF.RFC.`3987`.IRI? = nil,
            lang: IETF.RFC.`5646`.Tag? = nil
        ) {
            self.value = value
            self.type = type
            self.base = base
            self.lang = lang
        }
    }
}

extension IETF.RFC.`4287`.Text: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(value, type: .text)
    }
}

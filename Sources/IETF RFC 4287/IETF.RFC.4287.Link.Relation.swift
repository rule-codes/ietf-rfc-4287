import IETF_RFC_3987

extension IETF.RFC.`4287`.Link {

    @frozen public struct Relation: Hashable, ExpressibleByStringLiteral {

        public let value: String

        public init(_ value: String) {
            self.value = value
        }

        public init(registered value: String) {
            let registry = "http://www.iana.org/assignments/relation/"
            self.value = value.hasPrefix(registry) ? String(value.dropFirst(registry.count)) : value
        }
    }
}

extension IETF.RFC.`4287`.Link.Relation {

    public static let alternate = Self("alternate")

    public static let related = Self("related")

    public static let `self` = Self("self")

    public static let enclosure = Self("enclosure")

    public static let via = Self("via")

    public static let replies = Self("replies")
}

extension IETF.RFC.`4287`.Link.Relation {

    public init(stringLiteral value: String) {
        self.init(value)
    }
}

extension IETF.RFC.`4287`.Link.Relation: Codable {
    public init(from decoder: any Decoder) throws(DecodingError) {
        self = try DecodingError.typed(at: decoder.codingPath) {
            Self(try decoder.singleValueContainer().decode(String.self))
        }
    }

    public func encode(to encoder: any Encoder) throws(EncodingError) {
        try EncodingError.typed(self, at: encoder.codingPath) {
            var container = encoder.singleValueContainer()
            try container.encode(value)
        }
    }
}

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

        do {
            let container = try decoder.singleValueContainer()
            let string = try container.decode(String.self)
            self.init(string)
        } catch let error as DecodingError {
            throw error
        } catch {
            throw DecodingError.dataCorrupted(
                DecodingError.Context(
                    codingPath: decoder.codingPath,
                    debugDescription: "\(error)",
                    underlyingError: error
                )
            )
        }
    }

    public func encode(to encoder: any Encoder) throws(EncodingError) {

        do {
            var container = encoder.singleValueContainer()
            try container.encode(value)
        } catch let error as EncodingError {
            throw error
        } catch {
            throw EncodingError.invalidValue(
                self,
                EncodingError.Context(
                    codingPath: encoder.codingPath,
                    debugDescription: "\(error)",
                    underlyingError: error
                )
            )
        }
    }
}

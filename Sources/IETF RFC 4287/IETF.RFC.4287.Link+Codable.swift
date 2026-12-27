import Cardinal
import IETF_RFC_3987
import IETF_RFC_5646

extension IETF.RFC.`4287`.Link: Codable {
    enum CodingKeys: String, CodingKey {
        case href
        case rel
        case type
        case hreflang
        case title
        case length
        case base
        case lang
    }

    public init(from decoder: any Decoder) throws(DecodingError) {
        self = try DecodingError.typed(at: decoder.codingPath) { try Self(untyped: decoder) }
    }

    private init(untyped decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.init(
            href: try container.decode(IETF.RFC.`3987`.IRI.self, forKey: .href),
            rel: try container.optional(.rel),
            type: try container.optional(.type),
            hreflang: try container.optional(.hreflang),
            title: try container.optional(.title),
            length: try container.optional(.length).map { (length: UInt) in Cardinal(length) },
            base: try container.optional(.base),
            lang: try container.decodeIfPresent(IETF.RFC.`5646`.Tag.self, forKey: .lang)
        )
    }

    public func encode(to encoder: any Encoder) throws(EncodingError) {
        try EncodingError.typed(self, at: encoder.codingPath) {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(href, forKey: .href)
            try container.encode(optional: rel, forKey: .rel)
            try container.encode(optional: type, forKey: .type)
            try container.encode(optional: hreflang, forKey: .hreflang)
            try container.encode(optional: title, forKey: .title)
            try container.encode(optional: length.map { UInt($0) }, forKey: .length)
            try container.encode(optional: base, forKey: .base)
            try container.encode(optional: lang, forKey: .lang)
        }
    }
}

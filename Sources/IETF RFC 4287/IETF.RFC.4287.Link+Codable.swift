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

        do {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.init(
                href: try container.decode(IETF.RFC.`3987`.IRI.self, forKey: .href),
                rel: try container.decodeIfPresent(Relation.self, forKey: .rel),
                type: try container.decodeIfPresent(String.self, forKey: .type),
                hreflang: try container.decodeIfPresent(String.self, forKey: .hreflang),
                title: try container.decodeIfPresent(String.self, forKey: .title),
                length: try container.decodeIfPresent(UInt.self, forKey: .length).map(Cardinal.init),
                base: try container.decodeIfPresent(IETF.RFC.`3987`.IRI.self, forKey: .base),
                lang: try container.decodeIfPresent(IETF.RFC.`5646`.Tag.self, forKey: .lang)
            )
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
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(href, forKey: .href)
            try container.encodeIfPresent(rel, forKey: .rel)
            try container.encodeIfPresent(type, forKey: .type)
            try container.encodeIfPresent(hreflang, forKey: .hreflang)
            try container.encodeIfPresent(title, forKey: .title)
            try container.encodeIfPresent(length.map { Int(clamping: $0) }, forKey: .length)
            try container.encodeIfPresent(base, forKey: .base)
            try container.encodeIfPresent(lang, forKey: .lang)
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

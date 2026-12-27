import IETF_RFC_2822
import IETF_RFC_3987
import IETF_RFC_5646

extension IETF.RFC.`4287`.Person: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case uri
        case email
        case base
        case lang
    }

    public init(from decoder: any Decoder) throws(DecodingError) {
        self = try DecodingError.typed(at: decoder.codingPath) { try Self(untyped: decoder) }
    }

    private init(untyped decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        uri =
            if let uriString: String = try container.optional(.uri) {
                try IETF.RFC.`3987`.IRI(uriString)
            } else {
                nil
            }

        if let emailString: String = try container.optional(.email) {
            do throws(IETF.RFC.`2822`.AddrSpec.Error) {
                email = try IETF.RFC.`2822`.AddrSpec(ascii: emailString.utf8.map { Byte($0) })
            } catch {
                throw DecodingError.dataCorruptedError(
                    forKey: .email,
                    in: container,
                    debugDescription: "Invalid email format: \(emailString)"
                )
            }
        } else {
            email = nil
        }

        base =
            if let baseString: String = try container.optional(.base) {
                try IETF.RFC.`3987`.IRI(baseString)
            } else {
                nil
            }
        lang = try container.decodeIfPresent(IETF.RFC.`5646`.Tag.self, forKey: .lang)
    }

    public func encode(to encoder: any Encoder) throws(EncodingError) {
        try EncodingError.typed(self, at: encoder.codingPath) {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(name, forKey: .name)
            try container.encode(optional: uri?.value, forKey: .uri)

            if let email {
                try container.encode(email.description, forKey: .email)
            }
            try container.encode(optional: base?.value, forKey: .base)
            try container.encode(optional: lang, forKey: .lang)
        }
    }
}

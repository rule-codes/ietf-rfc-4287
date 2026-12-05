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

        do {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            name = try container.decode(String.self, forKey: .name)
            uri =
                if let uriString = try container.decodeIfPresent(String.self, forKey: .uri) {
                    try IETF.RFC.`3987`.IRI(uriString)
                } else {
                    nil
                }

            if let emailString = try container.decodeIfPresent(String.self, forKey: .email) {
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
                if let baseString = try container.decodeIfPresent(String.self, forKey: .base) {
                    try IETF.RFC.`3987`.IRI(baseString)
                } else {
                    nil
                }
            lang = try container.decodeIfPresent(IETF.RFC.`5646`.Tag.self, forKey: .lang)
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
            try container.encode(name, forKey: .name)
            try container.encodeIfPresent(uri?.value, forKey: .uri)

            if let email {
                try container.encode(email.description, forKey: .email)
            }
            try container.encodeIfPresent(base?.value, forKey: .base)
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

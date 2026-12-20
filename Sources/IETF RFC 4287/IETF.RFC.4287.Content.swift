import IETF_RFC_3987
public import IETF_RFC_5646
public import IETF_RFC_9110

extension IETF.RFC.`4287` {
    @frozen public struct Content: Hashable, Sendable, Codable {
        public let type: Kind

        public let value: String?

        public let src: IETF.RFC.`3987`.IRI?

        public let base: IETF.RFC.`3987`.IRI?

        public let lang: IETF.RFC.`5646`.Tag?

        public init(
            value: String,
            type: Kind = .text,

            base: IETF.RFC.`3987`.IRI? = nil,
            lang: IETF.RFC.`5646`.Tag? = nil
        ) {
            self.value = value
            self.type = type
            self.src = nil
            self.base = base
            self.lang = lang
        }

        @available(*, deprecated, message: "pass an IETF.RFC.`3987`.IRI; write .iri after any other IRI.Representable")
        public init(
            value: String,
            type: Kind = .text,

            base: (any IETF.RFC.`3987`.IRI.Representable)? = nil,
            lang: IETF.RFC.`5646`.Tag? = nil
        ) {
            self.value = value
            self.type = type
            self.src = nil
            self.base = base?.iri
            self.lang = lang
        }

        public init(
            rawBytes: [UInt8],
            mediaType: IETF.RFC.`9110`.MediaType,

            base: IETF.RFC.`3987`.IRI? = nil,
            lang: IETF.RFC.`5646`.Tag? = nil
        ) {
            self.value = rawBytes.map { Byte($0) }.base64()
            self.type = .media(mediaType)
            self.src = nil
            self.base = base
            self.lang = lang
        }

        @available(*, deprecated, message: "pass an IETF.RFC.`3987`.IRI; write .iri after any other IRI.Representable")
        public init(
            rawBytes: [UInt8],
            mediaType: IETF.RFC.`9110`.MediaType,

            base: (any IETF.RFC.`3987`.IRI.Representable)? = nil,
            lang: IETF.RFC.`5646`.Tag? = nil
        ) {
            self.value = rawBytes.map { Byte($0) }.base64()
            self.type = .media(mediaType)
            self.src = nil
            self.base = base?.iri
            self.lang = lang
        }

        public init(
            src: IETF.RFC.`3987`.IRI,
            type: Kind = .text,
            base: IETF.RFC.`3987`.IRI? = nil,
            lang: IETF.RFC.`5646`.Tag? = nil
        ) {
            self.value = nil
            self.type = type
            self.src = src
            self.base = base
            self.lang = lang
        }

        public init(
            src: some IETF.RFC.`3987`.IRI.Representable,
            type: Kind = .text,

            base: IETF.RFC.`3987`.IRI? = nil,
            lang: IETF.RFC.`5646`.Tag? = nil
        ) {
            self.init(src: src.iri, type: type, base: base, lang: lang)
        }

        @available(*, deprecated, message: "pass an IETF.RFC.`3987`.IRI; write .iri after any other IRI.Representable")
        public init(
            src: some IETF.RFC.`3987`.IRI.Representable,
            type: Kind = .text,

            base: (any IETF.RFC.`3987`.IRI.Representable)? = nil,
            lang: IETF.RFC.`5646`.Tag? = nil
        ) {
            self.init(src: src.iri, type: type, base: base?.iri, lang: lang)
        }
    }
}

extension IETF.RFC.`4287`.Content.Kind {
    public init(stringValue: String) {
        switch stringValue {
        case "text": self = .text
        case "html": self = .html
        case "xhtml": self = .xhtml

        default:
            guard stringValue.utf8.contains(0x2F) else {
                self = .text
                return
            }
            do {
                self = .media(try IETF.RFC.`9110`.MediaType(stringValue))
            } catch {
                self = .text
            }
        }
    }

    public init(from decoder: any Decoder) throws(DecodingError) {
        do {
            let container = try decoder.singleValueContainer()
            let string = try container.decode(String.self)
            self.init(stringValue: string)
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
}

extension IETF.RFC.`4287`.Content.Kind {
    public var stringValue: String {
        switch self {
        case .text: return "text"
        case .html: return "html"
        case .xhtml: return "xhtml"
        case .media(let type): return type.description
        }
    }

    public func encode(to encoder: any Encoder) throws(EncodingError) {
        do {
            var container = encoder.singleValueContainer()
            try container.encode(stringValue)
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

extension IETF.RFC.`4287`.Content {
    public var requiresBase64Encoding: Bool {
        guard case .media(let mediaType) = type else {
            return false
        }

        if mediaType.subtype.description == "xml" || mediaType.suffix?.description == "xml" {
            return false
        }

        if mediaType.type == .text {
            return false
        }

        return true
    }
}

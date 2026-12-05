import RFC_3987
import RFC_5646
public import RFC_9110

extension IETF.RFC.`4287`.Content {
    public enum Kind: Hashable, Sendable, Codable {
        case text
        case html
        case xhtml
        case media(IETF.RFC.`9110`.MediaType)
    }
}

extension IETF.RFC.`4287`.Content {
    @available(*, deprecated, renamed: "Kind")
    public typealias ContentType = Kind
}

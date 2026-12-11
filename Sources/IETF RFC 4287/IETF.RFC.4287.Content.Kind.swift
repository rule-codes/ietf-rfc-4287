import IETF_RFC_3987
import IETF_RFC_5646
public import IETF_RFC_9110

extension IETF.RFC.`4287`.Content {
    @frozen public enum Kind: Hashable, Sendable, Codable {
        case text
        case html
        case xhtml
        case media(IETF.RFC.`9110`.MediaType)
    }
}

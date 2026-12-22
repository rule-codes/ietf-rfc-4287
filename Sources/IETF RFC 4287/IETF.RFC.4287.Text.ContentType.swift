extension IETF.RFC.`4287`.Text {

    @frozen public enum ContentType: String, Hashable, Codable {
        case text
        case html
        case xhtml
    }
}

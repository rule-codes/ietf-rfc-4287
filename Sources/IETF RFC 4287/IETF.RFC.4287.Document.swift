extension IETF.RFC.`4287` {
    @frozen public enum Document: Hashable, Codable {
        case feed(Feed)
        case entry(Entry)
    }
}

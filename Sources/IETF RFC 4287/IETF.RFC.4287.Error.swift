extension IETF.RFC.`4287` {

    @frozen public enum Error: Swift::Error, Hashable {
        case feedRequiresAuthors
        case entryRequiresContentOrAlternateLink
        case invalidDateFormat(String)
        case invalidXML(String)
        case missingRequiredElement(String)
        case invalidElementValue(String, String)
    }
}

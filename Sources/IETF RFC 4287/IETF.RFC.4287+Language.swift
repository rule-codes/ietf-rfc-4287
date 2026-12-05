import IETF_RFC_5646

extension KeyedDecodingContainer {

    /// Atom documents are third-party data, so a malformed optional `xml:lang` reads as absent rather than rejecting the document.
    ///
    /// Overload resolution sends every `lang` in this module here, the synthesized `Decodable`s included.
    func decodeIfPresent(_ type: IETF.RFC.`5646`.Tag.Type, forKey key: Key) throws(DecodingError) -> IETF.RFC.`5646`.Tag? {
        let text: String?
        do {
            text = try decodeIfPresent(String.self, forKey: key)
        } catch let error as DecodingError {
            throw error
        } catch {
            throw DecodingError.dataCorrupted(
                DecodingError.Context(
                    codingPath: codingPath + [key],
                    debugDescription: "\(error)",
                    underlyingError: error
                )
            )
        }
        guard let text else { return nil }
        do throws(IETF.RFC.`5646`.Error) {
            return try IETF.RFC.`5646`.Tag(text)
        } catch {
            return nil
        }
    }
}

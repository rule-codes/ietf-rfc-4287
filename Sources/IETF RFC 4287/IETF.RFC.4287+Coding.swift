extension DecodingError {

    static func typed<Value>(
        at path: @autoclosure () -> [any CodingKey],
        _ read: () throws -> Value
    ) throws(DecodingError) -> Value {
        do {
            return try read()
        } catch {
            throw error as? DecodingError
                ?? .dataCorrupted(Context(codingPath: path(), debugDescription: "\(error)", underlyingError: error))
        }
    }
}

extension EncodingError {

    static func typed(
        _ value: some Any,
        at path: @autoclosure () -> [any CodingKey],
        _ write: () throws -> Void
    ) throws(EncodingError) {
        do {
            try write()
        } catch {
            throw error as? EncodingError
                ?? .invalidValue(value, Context(codingPath: path(), debugDescription: "\(error)", underlyingError: error))
        }
    }
}

extension KeyedDecodingContainer {

    func optional<Value: Decodable>(_ key: Key) throws -> Value? {
        try decodeIfPresent(Value.self, forKey: key)
    }
}

extension KeyedEncodingContainer {

    mutating func encode(optional value: (some Encodable)?, forKey key: Key) throws {
        guard let value else { return }
        try encode(value, forKey: key)
    }
}

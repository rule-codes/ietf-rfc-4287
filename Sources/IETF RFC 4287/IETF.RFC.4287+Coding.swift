extension DecodingError {

    static func typed<Value, Failure: Swift.Error>(
        at decoder: some Decoder,
        read: () throws(Failure) -> Value
    ) throws(DecodingError) -> Value {
        do throws(Failure) {
            return try read()
        } catch {
            throw error as? DecodingError
                ?? .dataCorrupted(Context(codingPath: decoder.codingPath, debugDescription: "\(error)", underlyingError: error))
        }
    }

    static func typed<Value, Key: CodingKey, Failure: Swift.Error>(
        in container: KeyedDecodingContainer<Key>,
        forKey key: Key,
        read: () throws(Failure) -> Value
    ) throws(DecodingError) -> Value {
        do throws(Failure) {
            return try read()
        } catch {
            throw error as? DecodingError
                ?? .dataCorruptedError(forKey: key, in: container, debugDescription: "\(error)")
        }
    }
}

extension EncodingError {

    static func typed<Failure: Swift.Error>(
        _ value: some Any,
        at encoder: some Encoder,
        write: () throws(Failure) -> Void
    ) throws(EncodingError) {
        do throws(Failure) {
            try write()
        } catch {
            throw error as? EncodingError
                ?? .invalidValue(value, Context(codingPath: encoder.codingPath, debugDescription: "\(error)", underlyingError: error))
        }
    }
}

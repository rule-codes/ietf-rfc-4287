extension DecodingError {

    static func typed<Value, Failure: Swift.Error>(
        at path: @autoclosure () -> [any CodingKey],
        read: () throws(Failure) -> Value
    ) throws(DecodingError) -> Value {
        do throws(Failure) {
            return try read()
        } catch {
            throw error as? DecodingError
                ?? .dataCorrupted(Context(codingPath: path(), debugDescription: "\(error)", underlyingError: error))
        }
    }
}

extension EncodingError {

    static func typed<Failure: Swift.Error>(
        _ value: some Any,
        at path: @autoclosure () -> [any CodingKey],
        write: () throws(Failure) -> Void
    ) throws(EncodingError) {
        do throws(Failure) {
            try write()
        } catch {
            throw error as? EncodingError
                ?? .invalidValue(value, Context(codingPath: path(), debugDescription: "\(error)", underlyingError: error))
        }
    }
}

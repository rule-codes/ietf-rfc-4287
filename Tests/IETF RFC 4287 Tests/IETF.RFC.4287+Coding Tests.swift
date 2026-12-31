import Foundation
import IETF_RFC_9110
import Testing

@testable import IETF_RFC_4287

@Suite
struct `IETF.RFC.4287+Coding Tests` {
    private struct Failure: Swift.Error {}

    private static func decode<Value: Decodable>(_ text: String, as type: Value.Type = Value.self) throws -> Value {
        try JSONDecoder().decode(type, from: Data(text.utf8))
    }

    private static func encode(_ value: some Encodable) throws -> String {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.sortedKeys, .withoutEscapingSlashes]
        return String(decoding: try encoder.encode(value), as: UTF8.self)
    }

    private struct Unread: Decodable {
        init(from decoder: any Decoder) {
            let decoding = #expect(throws: DecodingError.self) {
                try DecodingError.typed(at: decoder) { throw Failure() }
            }
            guard case .dataCorrupted(let context) = decoding else {
                Issue.record("Another error: \(String(describing: decoding))")
                return
            }
            #expect(context.codingPath.map(\.stringValue) == ["href"])
            #expect(context.underlyingError is Failure)
        }
    }

    private struct Missing: Decodable {
        init(from decoder: any Decoder) {
            let context = DecodingError.Context(codingPath: [], debugDescription: "gone")
            let decoding = #expect(throws: DecodingError.self) {
                try DecodingError.typed(at: decoder) { throw DecodingError.valueNotFound(Int.self, context) }
            }
            guard case .valueNotFound = decoding else {
                Issue.record("Another error: \(String(describing: decoding))")
                return
            }
        }
    }

    private struct Visit: Encodable {
        let body: (any Encoder) -> Void

        func encode(to encoder: any Encoder) {
            body(encoder)
        }
    }

    @Test
    func `an error of another kind becomes a coding error that holds it and its place`() throws {
        _ = try Self.decode(#"{"href":1}"#, as: [String: Unread].self)
        _ = try Self.encode([
            "href": Visit { encoder in
                let encoding = #expect(throws: EncodingError.self) {
                    try EncodingError.typed(7, at: encoder) { throw Failure() }
                }
                guard case .invalidValue(let value, let context) = encoding else {
                    Issue.record("Another error: \(String(describing: encoding))")
                    return
                }
                #expect(value as? Int == 7)
                #expect(context.codingPath.map(\.stringValue) == ["href"])
                #expect(context.underlyingError is Failure)
            }
        ])
    }

    @Test
    func `a coding error stays as it is`() throws {
        _ = try Self.decode("[1]", as: [Missing].self)
        _ = try Self.encode([
            Visit { encoder in
                let encoding = #expect(throws: EncodingError.self) {
                    try EncodingError.typed(1, at: encoder) {
                        throw EncodingError.invalidValue(2, .init(codingPath: [], debugDescription: "two"))
                    }
                }
                guard case .invalidValue(let value, _) = encoding else {
                    Issue.record("Another error: \(String(describing: encoding))")
                    return
                }
                #expect(value as? Int == 2)
            }
        ])
    }

    @Test(
        arguments: [
            #"{"href":"http://a.example/","length":18446744073709551615}"#,
            #"{"base":"http://a.example/b","href":"http://a.example/","hreflang":"en","lang":"nl","length":7,"rel":"self","title":"T","type":"text/html"}"#,
        ]
    )
    func `a link is written as it was read, with every length an unsigned word holds`(_ text: String) throws {
        let link = try Self.decode(text, as: IETF.RFC.`4287`.Link.self)
        #expect(try Self.encode(link) == text)
    }

    @Test
    func `a person is written as it was read, and an address that is none is refused`() throws {
        let text = #"{"base":"http://a.example/b","email":"a@b.example","lang":"nl","name":"A","uri":"http://a.example/"}"#
        #expect(try Self.encode(Self.decode(text, as: IETF.RFC.`4287`.Person.self)) == text)
        #expect(try Self.encode(IETF.RFC.`4287`.Person(name: "A")) == #"{"name":"A"}"#)
        for text in [#"{"name":"A","uri":""}"#, #"{"name":"A","base":""}"#, #"{"name":"A","email":""}"#] {
            #expect(throws: DecodingError.self) { try Self.decode(text, as: IETF.RFC.`4287`.Person.self) }
        }
    }

    @Test
    func `a value of the wrong type is refused`() {
        #expect(throws: DecodingError.self) { try Self.decode(#"{"href":1}"#, as: IETF.RFC.`4287`.Link.self) }
        #expect(throws: DecodingError.self) { try Self.decode("[1]", as: [IETF.RFC.`4287`.Link.Relation].self) }
        #expect(throws: DecodingError.self) { try Self.decode("[1]", as: [IETF.RFC.`4287`.Content.Kind].self) }
        #expect(throws: DecodingError.self) { try Self.decode(#"{"term":"t","lang":1}"#, as: IETF.RFC.`4287`.Category.self) }
    }

    @Test
    func `each kind of content is written by its name, and a media type that is none is text`() throws {
        let kinds: [IETF.RFC.`4287`.Content.Kind] = [.text, .html, .xhtml, .media(try .init("image/png"))]
        let text = #"["text","html","xhtml","image/png"]"#
        #expect(try Self.encode(kinds) == text)
        #expect(try Self.decode(text, as: [IETF.RFC.`4287`.Content.Kind].self) == kinds)
        #expect(IETF.RFC.`4287`.Content.Kind(stringValue: "/") == .text)
        #expect(IETF.RFC.`4287`.Content.Kind(stringValue: "png") == .text)
    }
}

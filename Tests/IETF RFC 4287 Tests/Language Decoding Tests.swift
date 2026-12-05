import Foundation
import IETF_RFC_5646
import Testing

@testable import IETF_RFC_4287

enum `Language Decoding Tests` {}

extension `Language Decoding Tests` {
    @Suite
    struct `Language decoding` {
        @Test
        func `a well-formed lang decodes in canonical form`() throws {
            let json = Data(#"{"type":"text","value":"x","lang":"en-us"}"#.utf8)
            #expect(try JSONDecoder().decode(IETF.RFC.`4287`.Text.self, from: json).lang?.value == "en-US")
        }

        @Test
        func `a malformed lang reads as absent in a synthesized Decodable`() throws {
            let json = Data(#"{"type":"text","value":"x","lang":"not a tag!"}"#.utf8)
            #expect(try JSONDecoder().decode(IETF.RFC.`4287`.Text.self, from: json).lang == nil)
        }

        @Test
        func `a malformed lang reads as absent in a hand-written Decodable`() throws {
            let json = Data(#"{"name":"x","lang":"not a tag!"}"#.utf8)
            #expect(try JSONDecoder().decode(IETF.RFC.`4287`.Person.self, from: json).lang == nil)
        }
    }
}

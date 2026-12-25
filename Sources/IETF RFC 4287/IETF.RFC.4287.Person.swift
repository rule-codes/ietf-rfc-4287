public import IETF_RFC_2822
import IETF_RFC_3987
public import IETF_RFC_5646
import Product_Macro

extension IETF.RFC.`4287` {
    @Memberwise
    @frozen public struct Person: Hashable {
        public let name: String

        @Default(nil) public let uri: IETF.RFC.`3987`.IRI?

        @Default(nil) public let email: IETF.RFC.`2822`.AddrSpec?

        @Default(nil) public let base: IETF.RFC.`3987`.IRI?

        @Default(nil) public let lang: IETF.RFC.`5646`.Tag?
    }
}

extension IETF.RFC.`4287`.Person: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(name: value, uri: nil, email: nil)
    }
}

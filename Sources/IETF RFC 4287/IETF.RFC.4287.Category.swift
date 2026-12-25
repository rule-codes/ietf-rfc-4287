import IETF_RFC_3987
public import IETF_RFC_5646
import Product_Macro

extension IETF.RFC.`4287` {
    @Memberwise
    @frozen public struct Category: Hashable, Codable {
        public let term: String

        @Default(nil) public let scheme: IETF.RFC.`3987`.IRI?

        @Default(nil) public let label: String?

        @Default(nil) public let base: IETF.RFC.`3987`.IRI?

        @Default(nil) public let lang: IETF.RFC.`5646`.Tag?

    }
}

extension IETF.RFC.`4287`.Category: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(term: value, scheme: nil, label: nil)
    }
}

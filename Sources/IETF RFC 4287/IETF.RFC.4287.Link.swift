public import Cardinal
import IETF_RFC_3987
public import IETF_RFC_5646
import Product_Macro

extension IETF.RFC.`4287` {
    @Memberwise
    @frozen public struct Link: Hashable {
        public let href: IETF.RFC.`3987`.IRI

        @Default(nil) public let rel: Relation?

        @Default(nil) public let type: String?

        @Default(nil) public let hreflang: String?

        @Default(nil) public let title: String?

        @Default(nil) public let length: Cardinal?

        @Default(nil) public let base: IETF.RFC.`3987`.IRI?

        @Default(nil) public let lang: IETF.RFC.`5646`.Tag?
    }
}

extension IETF.RFC.`4287`.Link {
    public var isAlternate: Bool {
        rel == .alternate || rel == nil
    }
}

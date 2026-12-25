import IETF_RFC_3987
public import IETF_RFC_5646
import Product_Macro
public import Version

extension IETF.RFC.`4287` {
    @Memberwise
    @frozen public struct Generator: Hashable, Codable {
        public let value: String

        @Default(nil) public let uri: IETF.RFC.`3987`.IRI?

        @Default(nil) public let version: Version.Opaque?

        @Default(nil) public let base: IETF.RFC.`3987`.IRI?

        @Default(nil) public let lang: IETF.RFC.`5646`.Tag?
    }
}

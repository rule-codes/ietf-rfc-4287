import IETF_RFC_3339_Standard_Library_Integration
import IETF_RFC_3987
public import IETF_RFC_5646
import Product_Macro

extension IETF.RFC.`4287` {
    @Memberwise
    @frozen public struct Source: Hashable, Codable {
        @Default([]) public let authors: [Author]

        @Default([]) public let categories: [Category]

        @Default([]) public let contributors: [Contributor]

        @Default(nil) public let generator: Generator?

        @Default(nil) public let icon: IETF.RFC.`3987`.IRI?

        @Default(nil) public let id: IETF.RFC.`3987`.IRI?

        @Default([]) public let links: [Link]

        @Default(nil) public let logo: IETF.RFC.`3987`.IRI?

        @Default(nil) public let rights: Rights?

        @Default(nil) public let subtitle: Subtitle?

        @Default(nil) public let title: Title?

        @Default(nil) public let updated: IETF.RFC.`3339`.DateTime?

        @Default(nil) public let base: IETF.RFC.`3987`.IRI?

        @Default(nil) public let lang: IETF.RFC.`5646`.Tag?
    }
}

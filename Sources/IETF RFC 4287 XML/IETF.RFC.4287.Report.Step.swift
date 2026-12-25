#if W3CXML
    public import IETF_RFC_4287
    public import Ordinal

    extension IETF.RFC.`4287`.Report {
        public struct Step: Hashable, Sendable {
            public var element: String
            public var position: Ordinal

            public init(_ element: String, position: Ordinal = 0) {
                self.element = element
                self.position = position
            }
        }
    }
#endif

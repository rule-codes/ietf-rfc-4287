#if W3CXML
    public import IETF_RFC_4287
    public import W3C_XML

    extension IETF.RFC.`4287`.Report {
        public struct Extension: Hashable, Sendable {
            public let parent: [Step]
            public let element: W3C.XML.Element
        }
    }
#endif

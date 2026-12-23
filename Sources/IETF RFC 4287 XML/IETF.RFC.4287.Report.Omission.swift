#if W3CXML
    public import IETF_RFC_4287

    extension IETF.RFC.`4287`.Report {
        public struct Omission: Hashable {
            public let path: [Step]
            public let reason: IETF.RFC.`4287`.Error
        }
    }
#endif

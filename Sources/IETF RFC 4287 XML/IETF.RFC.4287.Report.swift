#if W3CXML
    public import IETF_RFC_4287

    extension IETF.RFC.`4287` {
        public struct Report: Hashable, Sendable {
            public internal(set) var omissions: [Omission] = []
            public internal(set) var extensions: [Extension] = []

            public init() {}
        }
    }

    extension IETF.RFC.`4287`.Report {
        mutating func omit(_ path: [Step], _ reason: IETF.RFC.`4287`.Error) {
            omissions.append(Omission(path: path, reason: reason))
        }
    }
#endif

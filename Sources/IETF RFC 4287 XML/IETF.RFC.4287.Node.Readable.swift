#if W3CXML
    import IETF_RFC_4287

    extension IETF.RFC.`4287`.Node {
        protocol Readable {
            init(_ node: IETF.RFC.`4287`.Node, _ report: inout IETF.RFC.`4287`.Report) throws(IETF.RFC.`4287`.Error)
        }

        func value<Value: Readable>(_ report: inout IETF.RFC.`4287`.Report) throws(IETF.RFC.`4287`.Error) -> Value {
            try Value(self, &report)
        }
    }
#endif

#if W3CXML
    import IETF_RFC_4287

    extension IETF.RFC.`4287`.Node {
        struct Parts {
            let nodes: [String: [IETF.RFC.`4287`.Node]]
        }
    }

    extension IETF.RFC.`4287`.Node.Parts {
        typealias Read<Value> =
            (IETF.RFC.`4287`.Node) -> (inout IETF.RFC.`4287`.Report) throws(IETF.RFC.`4287`.Error) -> Value

        func required<Value>(
            _ name: String,
            _ report: inout IETF.RFC.`4287`.Report,
            _ read: Read<Value>
        ) throws(IETF.RFC.`4287`.Error) -> Value {
            guard let node = nodes[name]?.first else { throw .missingRequiredElement(name) }
            return try read(node)(&report)
        }

        func optional<Value>(
            _ name: String,
            _ report: inout IETF.RFC.`4287`.Report,
            _ read: Read<Value>
        ) -> Value? {
            all(name, &report, read).first
        }

        func all<Value>(
            _ name: String,
            _ report: inout IETF.RFC.`4287`.Report,
            _ read: Read<Value>
        ) -> [Value] {
            var values: [Value] = []
            let found = nodes[name] ?? []
            values.reserveCapacity(found.count)
            for node in found {
                do throws(IETF.RFC.`4287`.Error) {
                    values.append(try read(node)(&report))
                } catch {
                    report.omit(node.path, error)
                }
            }
            return values
        }
    }
#endif

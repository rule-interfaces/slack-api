#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import JSON
    import Slack_Types
    import Testing

    private func value(of alternatives: Slack.Alternatives<Bool>, in bytes: [Byte]) throws(JSON.Error) -> Bool {
        let span = bytes.span
        var stream = JSON.Span.Stream(span)
        return try alternatives.parse(&stream)
    }

    extension Allocations {
        @Test
        func `A value read from one of its forms`() {
            let alternatives = Slack.Alternatives<Bool>(
                read: { (json: JSON) throws(JSON.Error) in json == .bool(true) },
                write: { (value: Bool) throws(JSON.Error) in .bool(value) }
            )
            let bytes = "true".utf8.map(Byte.init(bitPattern:))
            Self.record("Slack.Alternatives.parse(_:)", expected: 0) {
                do throws(JSON.Error) {
                    Benchmark.consume(try value(of: alternatives, in: bytes))
                } catch {}
            }
        }
    }
#endif

#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_9110
    import Slack
    import Slack_HTTP_Client
    import Testing

    extension Allocations {
        @Test
        func `Client with the token`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let token: Slack.Token = "token"
            Self.record("Slack.client(token:over:)", expected: 12) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Slack.client(token: token, over: network))
                } catch {}
            }
        }
    }
#endif

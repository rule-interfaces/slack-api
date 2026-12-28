import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Slack.Failure {
    @frozen public struct Refusal: Sendable {
        public let withinSuccess: Bool

        public init(withinSuccess: Bool = false) {
            self.withinSuccess = withinSuccess
        }
    }
}

extension Slack.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Slack.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Slack.Failure {
        let isError = input.status.isClientError || input.status.isServerError
        guard isError || (withinSuccess && input.status.isSuccessful) else { throw .mismatch }
        var explanation: Slack.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try Slack.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        guard isError || explanation?.ok == false else { throw .mismatch }
        input.content = nil
        return .refused(input.status, code: explanation?.error)
    }

    public func serialize(_ output: Slack.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let code) = output else { throw .unprintable }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Slack.Failure.Explanation.coder.serialize(Slack.Failure.Explanation(ok: false, error: code), into: &text)
        } catch {
            throw .unprintable
        }
        buffer.status = status
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension Slack.Failure.Refusal: Swift.Equatable {}
extension Slack.Failure.Refusal: Swift.Hashable {}
